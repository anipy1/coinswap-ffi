import 'dart:async';
import 'dart:isolate';

import '../coinswap.dart';

/// An asynchronous facade over the generated [Taker].
///
/// Every method of the generated [Taker] blocks the calling isolate — a swap
/// ([startCoinswap]) can block for **minutes** of Tor round trips and block
/// confirmations. [AsyncTaker] owns a `Taker` on a dedicated long-lived worker
/// isolate and exposes the same operations as `Future`s, keeping the calling
/// isolate (e.g. a Flutter UI) responsive.
///
/// The `Taker` object itself wraps a native pointer and can never cross an
/// isolate boundary; only plain data (records, lists, strings, exceptions)
/// travels between the caller and the worker.
///
/// Commands are processed **serially** in submission order: the underlying
/// Rust `Taker` is behind a mutex, so a call issued while a swap is running
/// (e.g. [getBalances]) completes only after the swap finishes.
class AsyncTaker {
  AsyncTaker._(this._isolate, this._commands, this._responses) {
    _responses.listen(_onResponse);
  }

  final Isolate _isolate;
  final SendPort _commands;
  final ReceivePort _responses;
  final Map<int, Completer<Object?>> _pending = {};
  int _nextId = 0;
  bool _disposed = false;

  /// Spawns the worker isolate and constructs the [Taker] on it.
  ///
  /// Parameters mirror [Taker.init]. Throws the same [TakerException]s.
  static Future<AsyncTaker> init({
    required String? dataDir,
    required String? walletFileName,
    required RpcConfig? rpcConfig,
    required int? controlPort,
    required String? torAuthPassword,
    required String zmqAddr,
    required String? password,
  }) async {
    final handshake = ReceivePort();
    final isolate = await Isolate.spawn(
      _workerMain,
      _InitMessage(
        replyTo: handshake.sendPort,
        dataDir: dataDir,
        walletFileName: walletFileName,
        rpcConfig: rpcConfig,
        controlPort: controlPort,
        torAuthPassword: torAuthPassword,
        zmqAddr: zmqAddr,
        password: password,
      ),
      debugName: 'coinswap-taker-worker',
    );
    final first = await handshake.first;
    handshake.close();
    if (first is _InitFailure) {
      throw first.error;
    }
    final commands = first as SendPort;
    final responses = ReceivePort();
    final taker = AsyncTaker._(isolate, commands, responses);
    return taker;
  }

  Future<T> _invoke<T>(String method, [Map<String, Object?> args = const {}]) {
    if (_disposed) {
      throw StateError('AsyncTaker has been disposed');
    }
    final id = _nextId++;
    final completer = Completer<Object?>();
    _pending[id] = completer;
    _commands.send(_Invocation(id, method, args, _responses.sendPort));
    return completer.future.then((value) => value as T);
  }

  void _onResponse(Object? message) {
    final response = message as _Response;
    final completer = _pending.remove(response.id);
    if (completer == null) return;
    if (response.error != null) {
      completer.completeError(response.error!);
    } else {
      completer.complete(response.result);
    }
  }

  /// Shuts down the worker isolate.
  ///
  /// Graceful by default: the shutdown command queues behind any in-flight
  /// call (including a running swap). Pass `force: true` to kill the isolate
  /// immediately — safe for the parent process, but an in-flight swap keeps
  /// no in-memory state (recovery uses [recoverActiveSwap] on next init).
  Future<void> dispose({bool force = false}) async {
    if (_disposed) return;
    _disposed = true;
    if (force) {
      _isolate.kill(priority: Isolate.immediate);
    } else {
      _commands.send(const _Shutdown());
    }
    for (final completer in _pending.values) {
      completer.completeError(StateError('AsyncTaker was disposed'));
    }
    _pending.clear();
    _responses.close();
  }

  // ---- Wallet & info -------------------------------------------------------

  Future<void> setupLogging({String? dataDir, String logLevel = 'info'}) =>
      _invoke('setupLogging', {'dataDir': dataDir, 'logLevel': logLevel});

  Future<String> getWalletName() => _invoke('getWalletName');

  Future<Balances> getBalances() => _invoke('getBalances');

  Future<void> syncAndSave() => _invoke('syncAndSave');

  Future<Address> getNextExternalAddress({required AddressType addressType}) =>
      _invoke('getNextExternalAddress', {'addressType': addressType});

  Future<List<Address>> getNextInternalAddresses({
    required int count,
    required AddressType addressType,
  }) async {
    final result = await _invoke<List<Object?>>('getNextInternalAddresses', {
      'count': count,
      'addressType': addressType,
    });
    return result.cast<Address>();
  }

  Future<List<ListTransactionResult>> getTransactions({
    int? count,
    int? skip,
  }) async {
    final result = await _invoke<List<Object?>>('getTransactions', {
      'count': count,
      'skip': skip,
    });
    return result.cast<ListTransactionResult>();
  }

  Future<List<TotalUtxoInfo>> listAllUtxoSpendInfo() async {
    final result = await _invoke<List<Object?>>('listAllUtxoSpendInfo');
    return result.cast<TotalUtxoInfo>();
  }

  Future<void> lockUnspendableUtxos() => _invoke('lockUnspendableUtxos');

  Future<Txid> sendToAddress({
    required String address,
    required int amount,
    double? feeRate,
    List<OutPoint>? manuallySelectedOutpoints,
  }) => _invoke('sendToAddress', {
    'address': address,
    'amount': amount,
    'feeRate': feeRate,
    'manuallySelectedOutpoints': manuallySelectedOutpoints,
  });

  Future<void> backup({required String destinationPath, String? password}) =>
      _invoke('backup', {
        'destinationPath': destinationPath,
        'password': password,
      });

  // ---- Offers --------------------------------------------------------------

  Future<void> syncOfferbookAndWait() => _invoke('syncOfferbookAndWait');

  Future<OfferBook> fetchOffers() => _invoke('fetchOffers');

  Future<List<String>> fetchAllMakers() async {
    final result = await _invoke<List<Object?>>('fetchAllMakers');
    return result.cast<String>();
  }

  Future<String> displayOffer({required Offer makerOffer}) =>
      _invoke('displayOffer', {'makerOffer': makerOffer});

  // ---- Swaps ---------------------------------------------------------------

  /// Plans and funds a swap; returns the swap id for [startCoinswap].
  Future<String> prepareCoinswap({required SwapParams swapParams}) =>
      _invoke('prepareCoinswap', {'swapParams': swapParams});

  /// Executes the swap. This can take many minutes; the returned future
  /// completes with the final [SwapReport].
  Future<SwapReport> startCoinswap({required String swapId}) =>
      _invoke('startCoinswap', {'swapId': swapId});

  Future<void> recoverActiveSwap() => _invoke('recoverActiveSwap');

  Future<bool> verifyDeniability({required String swapId}) =>
      _invoke('verifyDeniability', {'swapId': swapId});
}

// ---- Worker-side implementation ---------------------------------------------

class _InitMessage {
  const _InitMessage({
    required this.replyTo,
    required this.dataDir,
    required this.walletFileName,
    required this.rpcConfig,
    required this.controlPort,
    required this.torAuthPassword,
    required this.zmqAddr,
    required this.password,
  });

  final SendPort replyTo;
  final String? dataDir;
  final String? walletFileName;
  final RpcConfig? rpcConfig;
  final int? controlPort;
  final String? torAuthPassword;
  final String zmqAddr;
  final String? password;
}

class _InitFailure {
  const _InitFailure(this.error);
  final Object error;
}

class _Invocation {
  const _Invocation(this.id, this.method, this.args, this.replyTo);
  final int id;
  final String method;
  final Map<String, Object?> args;
  final SendPort replyTo;
}

class _Response {
  const _Response(this.id, this.result) : error = null;
  const _Response.failure(this.id, Object this.error) : result = null;
  final int id;
  final Object? result;
  final Object? error;
}

class _Shutdown {
  const _Shutdown();
}

Future<void> _workerMain(_InitMessage init) async {
  final Taker taker;
  try {
    taker = Taker.init(
      dataDir: init.dataDir,
      walletFileName: init.walletFileName,
      rpcConfig: init.rpcConfig,
      controlPort: init.controlPort,
      torAuthPassword: init.torAuthPassword,
      zmqAddr: init.zmqAddr,
      password: init.password,
    );
  } catch (e) {
    init.replyTo.send(_InitFailure(_sendableError(e)));
    return;
  }

  final commands = ReceivePort();
  init.replyTo.send(commands.sendPort);

  await for (final message in commands) {
    if (message is _Shutdown) {
      commands.close();
      break;
    }
    final invocation = message as _Invocation;
    try {
      final result = _dispatch(taker, invocation.method, invocation.args);
      invocation.replyTo.send(_Response(invocation.id, result));
    } catch (e) {
      invocation.replyTo.send(
        _Response.failure(invocation.id, _sendableError(e)),
      );
    }
  }
}

Object? _dispatch(Taker taker, String method, Map<String, Object?> args) {
  switch (method) {
    case 'setupLogging':
      taker.setupLogging(
        dataDir: args['dataDir'] as String?,
        logLevel: args['logLevel'] as String,
      );
      return null;
    case 'getWalletName':
      return taker.getWalletName();
    case 'getBalances':
      return taker.getBalances();
    case 'syncAndSave':
      taker.syncAndSave();
      return null;
    case 'getNextExternalAddress':
      return taker.getNextExternalAddress(
        addressType: args['addressType'] as AddressType,
      );
    case 'getNextInternalAddresses':
      return taker.getNextInternalAddresses(
        count: args['count'] as int,
        addressType: args['addressType'] as AddressType,
      );
    case 'getTransactions':
      return taker.getTransactions(
        count: args['count'] as int?,
        skip: args['skip'] as int?,
      );
    case 'listAllUtxoSpendInfo':
      return taker.listAllUtxoSpendInfo();
    case 'lockUnspendableUtxos':
      taker.lockUnspendableUtxos();
      return null;
    case 'sendToAddress':
      return taker.sendToAddress(
        address: args['address'] as String,
        amount: args['amount'] as int,
        feeRate: args['feeRate'] as double?,
        manuallySelectedOutpoints:
            (args['manuallySelectedOutpoints'] as List<Object?>?)
                ?.cast<OutPoint>(),
      );
    case 'backup':
      taker.backup(
        destinationPath: args['destinationPath'] as String,
        password: args['password'] as String?,
      );
      return null;
    case 'syncOfferbookAndWait':
      taker.syncOfferbookAndWait();
      return null;
    case 'fetchOffers':
      return taker.fetchOffers();
    case 'fetchAllMakers':
      return taker.fetchAllMakers();
    case 'displayOffer':
      return taker.displayOffer(makerOffer: args['makerOffer'] as Offer);
    case 'prepareCoinswap':
      return taker.prepareCoinswap(
        swapParams: args['swapParams'] as SwapParams,
      );
    case 'startCoinswap':
      return taker.startCoinswap(swapId: args['swapId'] as String);
    case 'recoverActiveSwap':
      taker.recoverActiveSwap();
      return null;
    case 'verifyDeniability':
      return taker.verifyDeniability(swapId: args['swapId'] as String);
    default:
      throw ArgumentError.value(method, 'method', 'Unknown AsyncTaker method');
  }
}

/// Exceptions cross the isolate boundary by deep copy; anything that cannot be
/// sent (e.g. carrying native resources) is flattened to a [GeneralTakerException].
Object _sendableError(Object error) {
  if (error is TakerException) return error;
  return GeneralTakerException(error.toString());
}
