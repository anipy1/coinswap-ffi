library coinswap_dart;

import "dart:async";
import "dart:convert";
import "dart:ffi";
import "dart:io" show Platform, File, Directory;
import "dart:isolate";
import "dart:typed_data";
import "package:ffi/ffi.dart";

class Address {
  final String address;
  Address({required this.address});
}

class FfiConverterAddress {
  static Address lift(RustBuffer buf) {
    return FfiConverterAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Address> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final address_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    return LiftRetVal(
      Address(address: address),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(Address value) {
    final total_length = FfiConverterString.allocationSize(value.address) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(Address value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(Address value) {
    return FfiConverterString.allocationSize(value.address) + 0;
  }
}

class AddressType {
  final String addrType;
  AddressType({required this.addrType});
}

class FfiConverterAddressType {
  static AddressType lift(RustBuffer buf) {
    return FfiConverterAddressType.read(buf.asUint8List()).value;
  }

  static LiftRetVal<AddressType> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final addrType_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final addrType = addrType_lifted.value;
    new_offset += addrType_lifted.bytesRead;
    return LiftRetVal(
      AddressType(addrType: addrType),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(AddressType value) {
    final total_length = FfiConverterString.allocationSize(value.addrType) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(AddressType value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.addrType,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(AddressType value) {
    return FfiConverterString.allocationSize(value.addrType) + 0;
  }
}

class Amount {
  final int sats;
  Amount({required this.sats});
}

class FfiConverterAmount {
  static Amount lift(RustBuffer buf) {
    return FfiConverterAmount.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Amount> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final sats_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final sats = sats_lifted.value;
    new_offset += sats_lifted.bytesRead;
    return LiftRetVal(Amount(sats: sats), new_offset - buf.offsetInBytes);
  }

  static RustBuffer lower(Amount value) {
    final total_length = FfiConverterInt64.allocationSize(value.sats) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(Amount value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt64.write(
      value.sats,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(Amount value) {
    return FfiConverterInt64.allocationSize(value.sats) + 0;
  }
}

class Balances {
  final int regular;
  final int swap;
  final int contract;
  final int fidelity;
  final int spendable;
  Balances({
    required this.regular,
    required this.swap,
    required this.contract,
    required this.fidelity,
    required this.spendable,
  });
}

class FfiConverterBalances {
  static Balances lift(RustBuffer buf) {
    return FfiConverterBalances.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Balances> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final regular_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final regular = regular_lifted.value;
    new_offset += regular_lifted.bytesRead;
    final swap_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final swap = swap_lifted.value;
    new_offset += swap_lifted.bytesRead;
    final contract_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final contract = contract_lifted.value;
    new_offset += contract_lifted.bytesRead;
    final fidelity_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final fidelity = fidelity_lifted.value;
    new_offset += fidelity_lifted.bytesRead;
    final spendable_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final spendable = spendable_lifted.value;
    new_offset += spendable_lifted.bytesRead;
    return LiftRetVal(
      Balances(
        regular: regular,
        swap: swap,
        contract: contract,
        fidelity: fidelity,
        spendable: spendable,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(Balances value) {
    final total_length =
        FfiConverterInt64.allocationSize(value.regular) +
        FfiConverterInt64.allocationSize(value.swap) +
        FfiConverterInt64.allocationSize(value.contract) +
        FfiConverterInt64.allocationSize(value.fidelity) +
        FfiConverterInt64.allocationSize(value.spendable) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(Balances value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt64.write(
      value.regular,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.swap,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.contract,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.fidelity,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.spendable,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(Balances value) {
    return FfiConverterInt64.allocationSize(value.regular) +
        FfiConverterInt64.allocationSize(value.swap) +
        FfiConverterInt64.allocationSize(value.contract) +
        FfiConverterInt64.allocationSize(value.fidelity) +
        FfiConverterInt64.allocationSize(value.spendable) +
        0;
  }
}

class FeeRates {
  final double fastest;
  final double standard;
  final double economy;
  FeeRates({
    required this.fastest,
    required this.standard,
    required this.economy,
  });
}

class FfiConverterFeeRates {
  static FeeRates lift(RustBuffer buf) {
    return FfiConverterFeeRates.read(buf.asUint8List()).value;
  }

  static LiftRetVal<FeeRates> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final fastest_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final fastest = fastest_lifted.value;
    new_offset += fastest_lifted.bytesRead;
    final standard_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final standard = standard_lifted.value;
    new_offset += standard_lifted.bytesRead;
    final economy_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final economy = economy_lifted.value;
    new_offset += economy_lifted.bytesRead;
    return LiftRetVal(
      FeeRates(fastest: fastest, standard: standard, economy: economy),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(FeeRates value) {
    final total_length =
        FfiConverterDouble64.allocationSize(value.fastest) +
        FfiConverterDouble64.allocationSize(value.standard) +
        FfiConverterDouble64.allocationSize(value.economy) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(FeeRates value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterDouble64.write(
      value.fastest,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.standard,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.economy,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(FeeRates value) {
    return FfiConverterDouble64.allocationSize(value.fastest) +
        FfiConverterDouble64.allocationSize(value.standard) +
        FfiConverterDouble64.allocationSize(value.economy) +
        0;
  }
}

class FidelityBond {
  final OutPoint outpoint;
  final Amount amount;
  final LockTime lockTime;
  final PublicKey pubkey;
  final int? confHeight;
  final int? certExpiry;
  final bool isSpent;
  FidelityBond({
    required this.outpoint,
    required this.amount,
    required this.lockTime,
    required this.pubkey,
    this.confHeight,
    this.certExpiry,
    required this.isSpent,
  });
}

class FfiConverterFidelityBond {
  static FidelityBond lift(RustBuffer buf) {
    return FfiConverterFidelityBond.read(buf.asUint8List()).value;
  }

  static LiftRetVal<FidelityBond> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final outpoint_lifted = FfiConverterOutPoint.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outpoint = outpoint_lifted.value;
    new_offset += outpoint_lifted.bytesRead;
    final amount_lifted = FfiConverterAmount.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amount = amount_lifted.value;
    new_offset += amount_lifted.bytesRead;
    final lockTime_lifted = FfiConverterLockTime.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final lockTime = lockTime_lifted.value;
    new_offset += lockTime_lifted.bytesRead;
    final pubkey_lifted = FfiConverterPublicKey.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final pubkey = pubkey_lifted.value;
    new_offset += pubkey_lifted.bytesRead;
    final confHeight_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final confHeight = confHeight_lifted.value;
    new_offset += confHeight_lifted.bytesRead;
    final certExpiry_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final certExpiry = certExpiry_lifted.value;
    new_offset += certExpiry_lifted.bytesRead;
    final isSpent_lifted = FfiConverterBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final isSpent = isSpent_lifted.value;
    new_offset += isSpent_lifted.bytesRead;
    return LiftRetVal(
      FidelityBond(
        outpoint: outpoint,
        amount: amount,
        lockTime: lockTime,
        pubkey: pubkey,
        confHeight: confHeight,
        certExpiry: certExpiry,
        isSpent: isSpent,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(FidelityBond value) {
    final total_length =
        FfiConverterOutPoint.allocationSize(value.outpoint) +
        FfiConverterAmount.allocationSize(value.amount) +
        FfiConverterLockTime.allocationSize(value.lockTime) +
        FfiConverterPublicKey.allocationSize(value.pubkey) +
        FfiConverterOptionalUInt32.allocationSize(value.confHeight) +
        FfiConverterOptionalUInt32.allocationSize(value.certExpiry) +
        FfiConverterBool.allocationSize(value.isSpent) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(FidelityBond value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterOutPoint.write(
      value.outpoint,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterAmount.write(
      value.amount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterLockTime.write(
      value.lockTime,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterPublicKey.write(
      value.pubkey,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.confHeight,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.certExpiry,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterBool.write(
      value.isSpent,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(FidelityBond value) {
    return FfiConverterOutPoint.allocationSize(value.outpoint) +
        FfiConverterAmount.allocationSize(value.amount) +
        FfiConverterLockTime.allocationSize(value.lockTime) +
        FfiConverterPublicKey.allocationSize(value.pubkey) +
        FfiConverterOptionalUInt32.allocationSize(value.confHeight) +
        FfiConverterOptionalUInt32.allocationSize(value.certExpiry) +
        FfiConverterBool.allocationSize(value.isSpent) +
        0;
  }
}

class FidelityProof {
  final FidelityBond bond;
  final Uint8List certHash;
  final Uint8List certSig;
  FidelityProof({
    required this.bond,
    required this.certHash,
    required this.certSig,
  });
}

class FfiConverterFidelityProof {
  static FidelityProof lift(RustBuffer buf) {
    return FfiConverterFidelityProof.read(buf.asUint8List()).value;
  }

  static LiftRetVal<FidelityProof> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final bond_lifted = FfiConverterFidelityBond.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final bond = bond_lifted.value;
    new_offset += bond_lifted.bytesRead;
    final certHash_lifted = FfiConverterUint8List.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final certHash = certHash_lifted.value;
    new_offset += certHash_lifted.bytesRead;
    final certSig_lifted = FfiConverterUint8List.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final certSig = certSig_lifted.value;
    new_offset += certSig_lifted.bytesRead;
    return LiftRetVal(
      FidelityProof(bond: bond, certHash: certHash, certSig: certSig),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(FidelityProof value) {
    final total_length =
        FfiConverterFidelityBond.allocationSize(value.bond) +
        FfiConverterUint8List.allocationSize(value.certHash) +
        FfiConverterUint8List.allocationSize(value.certSig) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(FidelityProof value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterFidelityBond.write(
      value.bond,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUint8List.write(
      value.certHash,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUint8List.write(
      value.certSig,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(FidelityProof value) {
    return FfiConverterFidelityBond.allocationSize(value.bond) +
        FfiConverterUint8List.allocationSize(value.certHash) +
        FfiConverterUint8List.allocationSize(value.certSig) +
        0;
  }
}

class GetTransactionResultDetail {
  final Address? address;
  final String category;
  final SignedAmountSats amount;
  final String? label;
  final int vout;
  final SignedAmountSats? fee;
  final bool? abandoned;
  GetTransactionResultDetail({
    this.address,
    required this.category,
    required this.amount,
    this.label,
    required this.vout,
    this.fee,
    this.abandoned,
  });
}

class FfiConverterGetTransactionResultDetail {
  static GetTransactionResultDetail lift(RustBuffer buf) {
    return FfiConverterGetTransactionResultDetail.read(buf.asUint8List()).value;
  }

  static LiftRetVal<GetTransactionResultDetail> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final address_lifted = FfiConverterOptionalAddress.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    final category_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final category = category_lifted.value;
    new_offset += category_lifted.bytesRead;
    final amount_lifted = FfiConverterSignedAmountSats.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amount = amount_lifted.value;
    new_offset += amount_lifted.bytesRead;
    final label_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final label = label_lifted.value;
    new_offset += label_lifted.bytesRead;
    final vout_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final vout = vout_lifted.value;
    new_offset += vout_lifted.bytesRead;
    final fee_lifted = FfiConverterOptionalSignedAmountSats.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final fee = fee_lifted.value;
    new_offset += fee_lifted.bytesRead;
    final abandoned_lifted = FfiConverterOptionalBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final abandoned = abandoned_lifted.value;
    new_offset += abandoned_lifted.bytesRead;
    return LiftRetVal(
      GetTransactionResultDetail(
        address: address,
        category: category,
        amount: amount,
        label: label,
        vout: vout,
        fee: fee,
        abandoned: abandoned,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(GetTransactionResultDetail value) {
    final total_length =
        FfiConverterOptionalAddress.allocationSize(value.address) +
        FfiConverterString.allocationSize(value.category) +
        FfiConverterSignedAmountSats.allocationSize(value.amount) +
        FfiConverterOptionalString.allocationSize(value.label) +
        FfiConverterUInt32.allocationSize(value.vout) +
        FfiConverterOptionalSignedAmountSats.allocationSize(value.fee) +
        FfiConverterOptionalBool.allocationSize(value.abandoned) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(GetTransactionResultDetail value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterOptionalAddress.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.category,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSignedAmountSats.write(
      value.amount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.label,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.vout,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalSignedAmountSats.write(
      value.fee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalBool.write(
      value.abandoned,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(GetTransactionResultDetail value) {
    return FfiConverterOptionalAddress.allocationSize(value.address) +
        FfiConverterString.allocationSize(value.category) +
        FfiConverterSignedAmountSats.allocationSize(value.amount) +
        FfiConverterOptionalString.allocationSize(value.label) +
        FfiConverterUInt32.allocationSize(value.vout) +
        FfiConverterOptionalSignedAmountSats.allocationSize(value.fee) +
        FfiConverterOptionalBool.allocationSize(value.abandoned) +
        0;
  }
}

class ListTransactionResult {
  final WalletTxInfo info;
  final GetTransactionResultDetail detail;
  final bool? trusted;
  final String? comment;
  ListTransactionResult({
    required this.info,
    required this.detail,
    this.trusted,
    this.comment,
  });
}

class FfiConverterListTransactionResult {
  static ListTransactionResult lift(RustBuffer buf) {
    return FfiConverterListTransactionResult.read(buf.asUint8List()).value;
  }

  static LiftRetVal<ListTransactionResult> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final info_lifted = FfiConverterWalletTxInfo.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final info = info_lifted.value;
    new_offset += info_lifted.bytesRead;
    final detail_lifted = FfiConverterGetTransactionResultDetail.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final detail = detail_lifted.value;
    new_offset += detail_lifted.bytesRead;
    final trusted_lifted = FfiConverterOptionalBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final trusted = trusted_lifted.value;
    new_offset += trusted_lifted.bytesRead;
    final comment_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final comment = comment_lifted.value;
    new_offset += comment_lifted.bytesRead;
    return LiftRetVal(
      ListTransactionResult(
        info: info,
        detail: detail,
        trusted: trusted,
        comment: comment,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(ListTransactionResult value) {
    final total_length =
        FfiConverterWalletTxInfo.allocationSize(value.info) +
        FfiConverterGetTransactionResultDetail.allocationSize(value.detail) +
        FfiConverterOptionalBool.allocationSize(value.trusted) +
        FfiConverterOptionalString.allocationSize(value.comment) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(ListTransactionResult value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterWalletTxInfo.write(
      value.info,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterGetTransactionResultDetail.write(
      value.detail,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalBool.write(
      value.trusted,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.comment,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(ListTransactionResult value) {
    return FfiConverterWalletTxInfo.allocationSize(value.info) +
        FfiConverterGetTransactionResultDetail.allocationSize(value.detail) +
        FfiConverterOptionalBool.allocationSize(value.trusted) +
        FfiConverterOptionalString.allocationSize(value.comment) +
        0;
  }
}

class ListUnspentResultEntry {
  final Txid txid;
  final int vout;
  final String? address;
  final String? label;
  final ScriptBuf scriptPubKey;
  final Amount amount;
  final int confirmations;
  final ScriptBuf? redeemScript;
  final ScriptBuf? witnessScript;
  final bool spendable;
  final bool solvable;
  final String? desc;
  final bool safe;
  ListUnspentResultEntry({
    required this.txid,
    required this.vout,
    this.address,
    this.label,
    required this.scriptPubKey,
    required this.amount,
    required this.confirmations,
    this.redeemScript,
    this.witnessScript,
    required this.spendable,
    required this.solvable,
    this.desc,
    required this.safe,
  });
}

class FfiConverterListUnspentResultEntry {
  static ListUnspentResultEntry lift(RustBuffer buf) {
    return FfiConverterListUnspentResultEntry.read(buf.asUint8List()).value;
  }

  static LiftRetVal<ListUnspentResultEntry> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final txid_lifted = FfiConverterTxid.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final txid = txid_lifted.value;
    new_offset += txid_lifted.bytesRead;
    final vout_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final vout = vout_lifted.value;
    new_offset += vout_lifted.bytesRead;
    final address_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    final label_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final label = label_lifted.value;
    new_offset += label_lifted.bytesRead;
    final scriptPubKey_lifted = FfiConverterScriptBuf.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final scriptPubKey = scriptPubKey_lifted.value;
    new_offset += scriptPubKey_lifted.bytesRead;
    final amount_lifted = FfiConverterAmount.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amount = amount_lifted.value;
    new_offset += amount_lifted.bytesRead;
    final confirmations_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final confirmations = confirmations_lifted.value;
    new_offset += confirmations_lifted.bytesRead;
    final redeemScript_lifted = FfiConverterOptionalScriptBuf.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final redeemScript = redeemScript_lifted.value;
    new_offset += redeemScript_lifted.bytesRead;
    final witnessScript_lifted = FfiConverterOptionalScriptBuf.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final witnessScript = witnessScript_lifted.value;
    new_offset += witnessScript_lifted.bytesRead;
    final spendable_lifted = FfiConverterBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final spendable = spendable_lifted.value;
    new_offset += spendable_lifted.bytesRead;
    final solvable_lifted = FfiConverterBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final solvable = solvable_lifted.value;
    new_offset += solvable_lifted.bytesRead;
    final desc_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final desc = desc_lifted.value;
    new_offset += desc_lifted.bytesRead;
    final safe_lifted = FfiConverterBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final safe = safe_lifted.value;
    new_offset += safe_lifted.bytesRead;
    return LiftRetVal(
      ListUnspentResultEntry(
        txid: txid,
        vout: vout,
        address: address,
        label: label,
        scriptPubKey: scriptPubKey,
        amount: amount,
        confirmations: confirmations,
        redeemScript: redeemScript,
        witnessScript: witnessScript,
        spendable: spendable,
        solvable: solvable,
        desc: desc,
        safe: safe,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(ListUnspentResultEntry value) {
    final total_length =
        FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterUInt32.allocationSize(value.vout) +
        FfiConverterOptionalString.allocationSize(value.address) +
        FfiConverterOptionalString.allocationSize(value.label) +
        FfiConverterScriptBuf.allocationSize(value.scriptPubKey) +
        FfiConverterAmount.allocationSize(value.amount) +
        FfiConverterUInt32.allocationSize(value.confirmations) +
        FfiConverterOptionalScriptBuf.allocationSize(value.redeemScript) +
        FfiConverterOptionalScriptBuf.allocationSize(value.witnessScript) +
        FfiConverterBool.allocationSize(value.spendable) +
        FfiConverterBool.allocationSize(value.solvable) +
        FfiConverterOptionalString.allocationSize(value.desc) +
        FfiConverterBool.allocationSize(value.safe) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(ListUnspentResultEntry value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterTxid.write(
      value.txid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.vout,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.label,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterScriptBuf.write(
      value.scriptPubKey,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterAmount.write(
      value.amount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.confirmations,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalScriptBuf.write(
      value.redeemScript,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalScriptBuf.write(
      value.witnessScript,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterBool.write(
      value.spendable,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterBool.write(
      value.solvable,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.desc,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterBool.write(
      value.safe,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(ListUnspentResultEntry value) {
    return FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterUInt32.allocationSize(value.vout) +
        FfiConverterOptionalString.allocationSize(value.address) +
        FfiConverterOptionalString.allocationSize(value.label) +
        FfiConverterScriptBuf.allocationSize(value.scriptPubKey) +
        FfiConverterAmount.allocationSize(value.amount) +
        FfiConverterUInt32.allocationSize(value.confirmations) +
        FfiConverterOptionalScriptBuf.allocationSize(value.redeemScript) +
        FfiConverterOptionalScriptBuf.allocationSize(value.witnessScript) +
        FfiConverterBool.allocationSize(value.spendable) +
        FfiConverterBool.allocationSize(value.solvable) +
        FfiConverterOptionalString.allocationSize(value.desc) +
        FfiConverterBool.allocationSize(value.safe) +
        0;
  }
}

class LockTime {
  final String lockType;
  final int value;
  LockTime({required this.lockType, required this.value});
}

class FfiConverterLockTime {
  static LockTime lift(RustBuffer buf) {
    return FfiConverterLockTime.read(buf.asUint8List()).value;
  }

  static LiftRetVal<LockTime> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final lockType_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final lockType = lockType_lifted.value;
    new_offset += lockType_lifted.bytesRead;
    final value_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final value = value_lifted.value;
    new_offset += value_lifted.bytesRead;
    return LiftRetVal(
      LockTime(lockType: lockType, value: value),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(LockTime value) {
    final total_length =
        FfiConverterString.allocationSize(value.lockType) +
        FfiConverterUInt32.allocationSize(value.value) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(LockTime value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.lockType,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.value,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(LockTime value) {
    return FfiConverterString.allocationSize(value.lockType) +
        FfiConverterUInt32.allocationSize(value.value) +
        0;
  }
}

class MakerAddress {
  final String address;
  MakerAddress({required this.address});
}

class FfiConverterMakerAddress {
  static MakerAddress lift(RustBuffer buf) {
    return FfiConverterMakerAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerAddress> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final address_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    return LiftRetVal(
      MakerAddress(address: address),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(MakerAddress value) {
    final total_length = FfiConverterString.allocationSize(value.address) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(MakerAddress value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(MakerAddress value) {
    return FfiConverterString.allocationSize(value.address) + 0;
  }
}

class MakerFeeInfo {
  final int makerIndex;
  final String makerAddress;
  final double baseFee;
  final double amountRelativeFee;
  final double timeRelativeFee;
  final double totalFee;
  MakerFeeInfo({
    required this.makerIndex,
    required this.makerAddress,
    required this.baseFee,
    required this.amountRelativeFee,
    required this.timeRelativeFee,
    required this.totalFee,
  });
}

class FfiConverterMakerFeeInfo {
  static MakerFeeInfo lift(RustBuffer buf) {
    return FfiConverterMakerFeeInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerFeeInfo> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final makerIndex_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makerIndex = makerIndex_lifted.value;
    new_offset += makerIndex_lifted.bytesRead;
    final makerAddress_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makerAddress = makerAddress_lifted.value;
    new_offset += makerAddress_lifted.bytesRead;
    final baseFee_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final baseFee = baseFee_lifted.value;
    new_offset += baseFee_lifted.bytesRead;
    final amountRelativeFee_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amountRelativeFee = amountRelativeFee_lifted.value;
    new_offset += amountRelativeFee_lifted.bytesRead;
    final timeRelativeFee_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final timeRelativeFee = timeRelativeFee_lifted.value;
    new_offset += timeRelativeFee_lifted.bytesRead;
    final totalFee_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final totalFee = totalFee_lifted.value;
    new_offset += totalFee_lifted.bytesRead;
    return LiftRetVal(
      MakerFeeInfo(
        makerIndex: makerIndex,
        makerAddress: makerAddress,
        baseFee: baseFee,
        amountRelativeFee: amountRelativeFee,
        timeRelativeFee: timeRelativeFee,
        totalFee: totalFee,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(MakerFeeInfo value) {
    final total_length =
        FfiConverterUInt32.allocationSize(value.makerIndex) +
        FfiConverterString.allocationSize(value.makerAddress) +
        FfiConverterDouble64.allocationSize(value.baseFee) +
        FfiConverterDouble64.allocationSize(value.amountRelativeFee) +
        FfiConverterDouble64.allocationSize(value.timeRelativeFee) +
        FfiConverterDouble64.allocationSize(value.totalFee) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(MakerFeeInfo value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterUInt32.write(
      value.makerIndex,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.makerAddress,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.baseFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.amountRelativeFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.timeRelativeFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.totalFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(MakerFeeInfo value) {
    return FfiConverterUInt32.allocationSize(value.makerIndex) +
        FfiConverterString.allocationSize(value.makerAddress) +
        FfiConverterDouble64.allocationSize(value.baseFee) +
        FfiConverterDouble64.allocationSize(value.amountRelativeFee) +
        FfiConverterDouble64.allocationSize(value.timeRelativeFee) +
        FfiConverterDouble64.allocationSize(value.totalFee) +
        0;
  }
}

class MakerOfferCandidate {
  final MakerAddress address;
  final Offer? offer;
  final MakerState state;
  final MakerProtocol? protocol;
  MakerOfferCandidate({
    required this.address,
    this.offer,
    required this.state,
    this.protocol,
  });
}

class FfiConverterMakerOfferCandidate {
  static MakerOfferCandidate lift(RustBuffer buf) {
    return FfiConverterMakerOfferCandidate.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerOfferCandidate> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final address_lifted = FfiConverterMakerAddress.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    final offer_lifted = FfiConverterOptionalOffer.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final offer = offer_lifted.value;
    new_offset += offer_lifted.bytesRead;
    final state_lifted = FfiConverterMakerState.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final state = state_lifted.value;
    new_offset += state_lifted.bytesRead;
    final protocol_lifted = FfiConverterOptionalMakerProtocol.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final protocol = protocol_lifted.value;
    new_offset += protocol_lifted.bytesRead;
    return LiftRetVal(
      MakerOfferCandidate(
        address: address,
        offer: offer,
        state: state,
        protocol: protocol,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(MakerOfferCandidate value) {
    final total_length =
        FfiConverterMakerAddress.allocationSize(value.address) +
        FfiConverterOptionalOffer.allocationSize(value.offer) +
        FfiConverterMakerState.allocationSize(value.state) +
        FfiConverterOptionalMakerProtocol.allocationSize(value.protocol) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(MakerOfferCandidate value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterMakerAddress.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalOffer.write(
      value.offer,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterMakerState.write(
      value.state,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalMakerProtocol.write(
      value.protocol,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(MakerOfferCandidate value) {
    return FfiConverterMakerAddress.allocationSize(value.address) +
        FfiConverterOptionalOffer.allocationSize(value.offer) +
        FfiConverterMakerState.allocationSize(value.state) +
        FfiConverterOptionalMakerProtocol.allocationSize(value.protocol) +
        0;
  }
}

class MakerProtocol {
  final String protocolType;
  MakerProtocol({required this.protocolType});
}

class FfiConverterMakerProtocol {
  static MakerProtocol lift(RustBuffer buf) {
    return FfiConverterMakerProtocol.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerProtocol> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final protocolType_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final protocolType = protocolType_lifted.value;
    new_offset += protocolType_lifted.bytesRead;
    return LiftRetVal(
      MakerProtocol(protocolType: protocolType),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(MakerProtocol value) {
    final total_length =
        FfiConverterString.allocationSize(value.protocolType) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(MakerProtocol value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.protocolType,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(MakerProtocol value) {
    return FfiConverterString.allocationSize(value.protocolType) + 0;
  }
}

class MakerState {
  final String stateType;
  final int? retries;
  MakerState({required this.stateType, this.retries});
}

class FfiConverterMakerState {
  static MakerState lift(RustBuffer buf) {
    return FfiConverterMakerState.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerState> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final stateType_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final stateType = stateType_lifted.value;
    new_offset += stateType_lifted.bytesRead;
    final retries_lifted = FfiConverterOptionalUInt8.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final retries = retries_lifted.value;
    new_offset += retries_lifted.bytesRead;
    return LiftRetVal(
      MakerState(stateType: stateType, retries: retries),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(MakerState value) {
    final total_length =
        FfiConverterString.allocationSize(value.stateType) +
        FfiConverterOptionalUInt8.allocationSize(value.retries) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(MakerState value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.stateType,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt8.write(
      value.retries,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(MakerState value) {
    return FfiConverterString.allocationSize(value.stateType) +
        FfiConverterOptionalUInt8.allocationSize(value.retries) +
        0;
  }
}

class Offer {
  final int baseFee;
  final double amountRelativeFeePct;
  final double timeRelativeFeePct;
  final int requiredConfirms;
  final int minimumLocktime;
  final int maxSize;
  final int minSize;
  final PublicKey tweakablePoint;
  final FidelityProof fidelity;
  Offer({
    required this.baseFee,
    required this.amountRelativeFeePct,
    required this.timeRelativeFeePct,
    required this.requiredConfirms,
    required this.minimumLocktime,
    required this.maxSize,
    required this.minSize,
    required this.tweakablePoint,
    required this.fidelity,
  });
}

class FfiConverterOffer {
  static Offer lift(RustBuffer buf) {
    return FfiConverterOffer.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Offer> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final baseFee_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final baseFee = baseFee_lifted.value;
    new_offset += baseFee_lifted.bytesRead;
    final amountRelativeFeePct_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amountRelativeFeePct = amountRelativeFeePct_lifted.value;
    new_offset += amountRelativeFeePct_lifted.bytesRead;
    final timeRelativeFeePct_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final timeRelativeFeePct = timeRelativeFeePct_lifted.value;
    new_offset += timeRelativeFeePct_lifted.bytesRead;
    final requiredConfirms_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final requiredConfirms = requiredConfirms_lifted.value;
    new_offset += requiredConfirms_lifted.bytesRead;
    final minimumLocktime_lifted = FfiConverterUInt16.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final minimumLocktime = minimumLocktime_lifted.value;
    new_offset += minimumLocktime_lifted.bytesRead;
    final maxSize_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final maxSize = maxSize_lifted.value;
    new_offset += maxSize_lifted.bytesRead;
    final minSize_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final minSize = minSize_lifted.value;
    new_offset += minSize_lifted.bytesRead;
    final tweakablePoint_lifted = FfiConverterPublicKey.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final tweakablePoint = tweakablePoint_lifted.value;
    new_offset += tweakablePoint_lifted.bytesRead;
    final fidelity_lifted = FfiConverterFidelityProof.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final fidelity = fidelity_lifted.value;
    new_offset += fidelity_lifted.bytesRead;
    return LiftRetVal(
      Offer(
        baseFee: baseFee,
        amountRelativeFeePct: amountRelativeFeePct,
        timeRelativeFeePct: timeRelativeFeePct,
        requiredConfirms: requiredConfirms,
        minimumLocktime: minimumLocktime,
        maxSize: maxSize,
        minSize: minSize,
        tweakablePoint: tweakablePoint,
        fidelity: fidelity,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(Offer value) {
    final total_length =
        FfiConverterInt64.allocationSize(value.baseFee) +
        FfiConverterDouble64.allocationSize(value.amountRelativeFeePct) +
        FfiConverterDouble64.allocationSize(value.timeRelativeFeePct) +
        FfiConverterUInt32.allocationSize(value.requiredConfirms) +
        FfiConverterUInt16.allocationSize(value.minimumLocktime) +
        FfiConverterInt64.allocationSize(value.maxSize) +
        FfiConverterInt64.allocationSize(value.minSize) +
        FfiConverterPublicKey.allocationSize(value.tweakablePoint) +
        FfiConverterFidelityProof.allocationSize(value.fidelity) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(Offer value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt64.write(
      value.baseFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.amountRelativeFeePct,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.timeRelativeFeePct,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.requiredConfirms,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt16.write(
      value.minimumLocktime,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.maxSize,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.minSize,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterPublicKey.write(
      value.tweakablePoint,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterFidelityProof.write(
      value.fidelity,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(Offer value) {
    return FfiConverterInt64.allocationSize(value.baseFee) +
        FfiConverterDouble64.allocationSize(value.amountRelativeFeePct) +
        FfiConverterDouble64.allocationSize(value.timeRelativeFeePct) +
        FfiConverterUInt32.allocationSize(value.requiredConfirms) +
        FfiConverterUInt16.allocationSize(value.minimumLocktime) +
        FfiConverterInt64.allocationSize(value.maxSize) +
        FfiConverterInt64.allocationSize(value.minSize) +
        FfiConverterPublicKey.allocationSize(value.tweakablePoint) +
        FfiConverterFidelityProof.allocationSize(value.fidelity) +
        0;
  }
}

class OfferBook {
  final List<MakerOfferCandidate> makers;
  OfferBook({required this.makers});
}

class FfiConverterOfferBook {
  static OfferBook lift(RustBuffer buf) {
    return FfiConverterOfferBook.read(buf.asUint8List()).value;
  }

  static LiftRetVal<OfferBook> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final makers_lifted = FfiConverterSequenceMakerOfferCandidate.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makers = makers_lifted.value;
    new_offset += makers_lifted.bytesRead;
    return LiftRetVal(
      OfferBook(makers: makers),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(OfferBook value) {
    final total_length =
        FfiConverterSequenceMakerOfferCandidate.allocationSize(value.makers) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(OfferBook value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterSequenceMakerOfferCandidate.write(
      value.makers,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(OfferBook value) {
    return FfiConverterSequenceMakerOfferCandidate.allocationSize(
          value.makers,
        ) +
        0;
  }
}

class OutPoint {
  final Txid txid;
  final int vout;
  OutPoint({required this.txid, required this.vout});
}

class FfiConverterOutPoint {
  static OutPoint lift(RustBuffer buf) {
    return FfiConverterOutPoint.read(buf.asUint8List()).value;
  }

  static LiftRetVal<OutPoint> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final txid_lifted = FfiConverterTxid.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final txid = txid_lifted.value;
    new_offset += txid_lifted.bytesRead;
    final vout_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final vout = vout_lifted.value;
    new_offset += vout_lifted.bytesRead;
    return LiftRetVal(
      OutPoint(txid: txid, vout: vout),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(OutPoint value) {
    final total_length =
        FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterUInt32.allocationSize(value.vout) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(OutPoint value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterTxid.write(
      value.txid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.vout,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(OutPoint value) {
    return FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterUInt32.allocationSize(value.vout) +
        0;
  }
}

class PublicKey {
  final bool compressed;
  final Uint8List inner;
  PublicKey({required this.compressed, required this.inner});
}

class FfiConverterPublicKey {
  static PublicKey lift(RustBuffer buf) {
    return FfiConverterPublicKey.read(buf.asUint8List()).value;
  }

  static LiftRetVal<PublicKey> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final compressed_lifted = FfiConverterBool.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final compressed = compressed_lifted.value;
    new_offset += compressed_lifted.bytesRead;
    final inner_lifted = FfiConverterUint8List.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final inner = inner_lifted.value;
    new_offset += inner_lifted.bytesRead;
    return LiftRetVal(
      PublicKey(compressed: compressed, inner: inner),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(PublicKey value) {
    final total_length =
        FfiConverterBool.allocationSize(value.compressed) +
        FfiConverterUint8List.allocationSize(value.inner) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(PublicKey value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterBool.write(
      value.compressed,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUint8List.write(
      value.inner,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(PublicKey value) {
    return FfiConverterBool.allocationSize(value.compressed) +
        FfiConverterUint8List.allocationSize(value.inner) +
        0;
  }
}

class RpcConfig {
  final String url;
  final String username;
  final String password;
  final String walletName;
  RpcConfig({
    required this.url,
    required this.username,
    required this.password,
    required this.walletName,
  });
}

class FfiConverterRpcConfig {
  static RpcConfig lift(RustBuffer buf) {
    return FfiConverterRpcConfig.read(buf.asUint8List()).value;
  }

  static LiftRetVal<RpcConfig> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final url_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final url = url_lifted.value;
    new_offset += url_lifted.bytesRead;
    final username_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final username = username_lifted.value;
    new_offset += username_lifted.bytesRead;
    final password_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final password = password_lifted.value;
    new_offset += password_lifted.bytesRead;
    final walletName_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final walletName = walletName_lifted.value;
    new_offset += walletName_lifted.bytesRead;
    return LiftRetVal(
      RpcConfig(
        url: url,
        username: username,
        password: password,
        walletName: walletName,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(RpcConfig value) {
    final total_length =
        FfiConverterString.allocationSize(value.url) +
        FfiConverterString.allocationSize(value.username) +
        FfiConverterString.allocationSize(value.password) +
        FfiConverterString.allocationSize(value.walletName) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(RpcConfig value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.url,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.username,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.password,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.walletName,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(RpcConfig value) {
    return FfiConverterString.allocationSize(value.url) +
        FfiConverterString.allocationSize(value.username) +
        FfiConverterString.allocationSize(value.password) +
        FfiConverterString.allocationSize(value.walletName) +
        0;
  }
}

class ScriptBuf {
  final String hex;
  ScriptBuf({required this.hex});
}

class FfiConverterScriptBuf {
  static ScriptBuf lift(RustBuffer buf) {
    return FfiConverterScriptBuf.read(buf.asUint8List()).value;
  }

  static LiftRetVal<ScriptBuf> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final hex_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final hex = hex_lifted.value;
    new_offset += hex_lifted.bytesRead;
    return LiftRetVal(ScriptBuf(hex: hex), new_offset - buf.offsetInBytes);
  }

  static RustBuffer lower(ScriptBuf value) {
    final total_length = FfiConverterString.allocationSize(value.hex) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(ScriptBuf value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.hex,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(ScriptBuf value) {
    return FfiConverterString.allocationSize(value.hex) + 0;
  }
}

class SignedAmountSats {
  final int sats;
  SignedAmountSats({required this.sats});
}

class FfiConverterSignedAmountSats {
  static SignedAmountSats lift(RustBuffer buf) {
    return FfiConverterSignedAmountSats.read(buf.asUint8List()).value;
  }

  static LiftRetVal<SignedAmountSats> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final sats_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final sats = sats_lifted.value;
    new_offset += sats_lifted.bytesRead;
    return LiftRetVal(
      SignedAmountSats(sats: sats),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(SignedAmountSats value) {
    final total_length = FfiConverterInt64.allocationSize(value.sats) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(SignedAmountSats value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt64.write(
      value.sats,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(SignedAmountSats value) {
    return FfiConverterInt64.allocationSize(value.sats) + 0;
  }
}

class SwapParams {
  final String? protocol;
  final int sendAmount;
  final int makerCount;
  final int? txCount;
  final int? requiredConfirms;
  final List<OutPoint>? manuallySelectedOutpoints;
  final List<String>? preferredMakers;
  SwapParams({
    this.protocol,
    required this.sendAmount,
    required this.makerCount,
    this.txCount,
    this.requiredConfirms,
    this.manuallySelectedOutpoints,
    this.preferredMakers,
  });
}

class FfiConverterSwapParams {
  static SwapParams lift(RustBuffer buf) {
    return FfiConverterSwapParams.read(buf.asUint8List()).value;
  }

  static LiftRetVal<SwapParams> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final protocol_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final protocol = protocol_lifted.value;
    new_offset += protocol_lifted.bytesRead;
    final sendAmount_lifted = FfiConverterUInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final sendAmount = sendAmount_lifted.value;
    new_offset += sendAmount_lifted.bytesRead;
    final makerCount_lifted = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makerCount = makerCount_lifted.value;
    new_offset += makerCount_lifted.bytesRead;
    final txCount_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final txCount = txCount_lifted.value;
    new_offset += txCount_lifted.bytesRead;
    final requiredConfirms_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final requiredConfirms = requiredConfirms_lifted.value;
    new_offset += requiredConfirms_lifted.bytesRead;
    final manuallySelectedOutpoints_lifted =
        FfiConverterOptionalSequenceOutPoint.read(
          Uint8List.view(buf.buffer, new_offset),
        );
    final manuallySelectedOutpoints = manuallySelectedOutpoints_lifted.value;
    new_offset += manuallySelectedOutpoints_lifted.bytesRead;
    final preferredMakers_lifted = FfiConverterOptionalSequenceString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final preferredMakers = preferredMakers_lifted.value;
    new_offset += preferredMakers_lifted.bytesRead;
    return LiftRetVal(
      SwapParams(
        protocol: protocol,
        sendAmount: sendAmount,
        makerCount: makerCount,
        txCount: txCount,
        requiredConfirms: requiredConfirms,
        manuallySelectedOutpoints: manuallySelectedOutpoints,
        preferredMakers: preferredMakers,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(SwapParams value) {
    final total_length =
        FfiConverterOptionalString.allocationSize(value.protocol) +
        FfiConverterUInt64.allocationSize(value.sendAmount) +
        FfiConverterUInt32.allocationSize(value.makerCount) +
        FfiConverterOptionalUInt32.allocationSize(value.txCount) +
        FfiConverterOptionalUInt32.allocationSize(value.requiredConfirms) +
        FfiConverterOptionalSequenceOutPoint.allocationSize(
          value.manuallySelectedOutpoints,
        ) +
        FfiConverterOptionalSequenceString.allocationSize(
          value.preferredMakers,
        ) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(SwapParams value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterOptionalString.write(
      value.protocol,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt64.write(
      value.sendAmount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUInt32.write(
      value.makerCount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.txCount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.requiredConfirms,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalSequenceOutPoint.write(
      value.manuallySelectedOutpoints,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalSequenceString.write(
      value.preferredMakers,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(SwapParams value) {
    return FfiConverterOptionalString.allocationSize(value.protocol) +
        FfiConverterUInt64.allocationSize(value.sendAmount) +
        FfiConverterUInt32.allocationSize(value.makerCount) +
        FfiConverterOptionalUInt32.allocationSize(value.txCount) +
        FfiConverterOptionalUInt32.allocationSize(value.requiredConfirms) +
        FfiConverterOptionalSequenceOutPoint.allocationSize(
          value.manuallySelectedOutpoints,
        ) +
        FfiConverterOptionalSequenceString.allocationSize(
          value.preferredMakers,
        ) +
        0;
  }
}

class SwapReport {
  final String swapId;
  final String role;
  final String status;
  final double swapDurationSeconds;
  final int startTimestamp;
  final int endTimestamp;
  final String network;
  final String? errorMessage;
  final int incomingAmount;
  final int outgoingAmount;
  final int feePaid;
  final String? incomingContractTxid;
  final String? outgoingContractTxid;
  final List<List<String>> fundingTxids;
  final int? makersCount;
  final List<String> makerAddresses;
  final int totalMakerFees;
  final int miningFee;
  final double feePercentage;
  final List<MakerFeeInfo> makerFeeInfo;
  final List<int> inputUtxos;
  final List<int> outputChangeAmounts;
  final List<int> outputSwapAmounts;
  final List<UtxoWithAddress> outputChangeUtxos;
  final List<UtxoWithAddress> outputSwapUtxos;
  SwapReport({
    required this.swapId,
    required this.role,
    required this.status,
    required this.swapDurationSeconds,
    required this.startTimestamp,
    required this.endTimestamp,
    required this.network,
    this.errorMessage,
    required this.incomingAmount,
    required this.outgoingAmount,
    required this.feePaid,
    this.incomingContractTxid,
    this.outgoingContractTxid,
    required this.fundingTxids,
    this.makersCount,
    required this.makerAddresses,
    required this.totalMakerFees,
    required this.miningFee,
    required this.feePercentage,
    required this.makerFeeInfo,
    required this.inputUtxos,
    required this.outputChangeAmounts,
    required this.outputSwapAmounts,
    required this.outputChangeUtxos,
    required this.outputSwapUtxos,
  });
}

class FfiConverterSwapReport {
  static SwapReport lift(RustBuffer buf) {
    return FfiConverterSwapReport.read(buf.asUint8List()).value;
  }

  static LiftRetVal<SwapReport> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final swapId_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final swapId = swapId_lifted.value;
    new_offset += swapId_lifted.bytesRead;
    final role_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final role = role_lifted.value;
    new_offset += role_lifted.bytesRead;
    final status_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final status = status_lifted.value;
    new_offset += status_lifted.bytesRead;
    final swapDurationSeconds_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final swapDurationSeconds = swapDurationSeconds_lifted.value;
    new_offset += swapDurationSeconds_lifted.bytesRead;
    final startTimestamp_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final startTimestamp = startTimestamp_lifted.value;
    new_offset += startTimestamp_lifted.bytesRead;
    final endTimestamp_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final endTimestamp = endTimestamp_lifted.value;
    new_offset += endTimestamp_lifted.bytesRead;
    final network_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final network = network_lifted.value;
    new_offset += network_lifted.bytesRead;
    final errorMessage_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final errorMessage = errorMessage_lifted.value;
    new_offset += errorMessage_lifted.bytesRead;
    final incomingAmount_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final incomingAmount = incomingAmount_lifted.value;
    new_offset += incomingAmount_lifted.bytesRead;
    final outgoingAmount_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outgoingAmount = outgoingAmount_lifted.value;
    new_offset += outgoingAmount_lifted.bytesRead;
    final feePaid_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final feePaid = feePaid_lifted.value;
    new_offset += feePaid_lifted.bytesRead;
    final incomingContractTxid_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final incomingContractTxid = incomingContractTxid_lifted.value;
    new_offset += incomingContractTxid_lifted.bytesRead;
    final outgoingContractTxid_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outgoingContractTxid = outgoingContractTxid_lifted.value;
    new_offset += outgoingContractTxid_lifted.bytesRead;
    final fundingTxids_lifted = FfiConverterSequenceSequenceString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final fundingTxids = fundingTxids_lifted.value;
    new_offset += fundingTxids_lifted.bytesRead;
    final makersCount_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makersCount = makersCount_lifted.value;
    new_offset += makersCount_lifted.bytesRead;
    final makerAddresses_lifted = FfiConverterSequenceString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makerAddresses = makerAddresses_lifted.value;
    new_offset += makerAddresses_lifted.bytesRead;
    final totalMakerFees_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final totalMakerFees = totalMakerFees_lifted.value;
    new_offset += totalMakerFees_lifted.bytesRead;
    final miningFee_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final miningFee = miningFee_lifted.value;
    new_offset += miningFee_lifted.bytesRead;
    final feePercentage_lifted = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final feePercentage = feePercentage_lifted.value;
    new_offset += feePercentage_lifted.bytesRead;
    final makerFeeInfo_lifted = FfiConverterSequenceMakerFeeInfo.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final makerFeeInfo = makerFeeInfo_lifted.value;
    new_offset += makerFeeInfo_lifted.bytesRead;
    final inputUtxos_lifted = FfiConverterSequenceInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final inputUtxos = inputUtxos_lifted.value;
    new_offset += inputUtxos_lifted.bytesRead;
    final outputChangeAmounts_lifted = FfiConverterSequenceInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outputChangeAmounts = outputChangeAmounts_lifted.value;
    new_offset += outputChangeAmounts_lifted.bytesRead;
    final outputSwapAmounts_lifted = FfiConverterSequenceInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outputSwapAmounts = outputSwapAmounts_lifted.value;
    new_offset += outputSwapAmounts_lifted.bytesRead;
    final outputChangeUtxos_lifted = FfiConverterSequenceUtxoWithAddress.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outputChangeUtxos = outputChangeUtxos_lifted.value;
    new_offset += outputChangeUtxos_lifted.bytesRead;
    final outputSwapUtxos_lifted = FfiConverterSequenceUtxoWithAddress.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final outputSwapUtxos = outputSwapUtxos_lifted.value;
    new_offset += outputSwapUtxos_lifted.bytesRead;
    return LiftRetVal(
      SwapReport(
        swapId: swapId,
        role: role,
        status: status,
        swapDurationSeconds: swapDurationSeconds,
        startTimestamp: startTimestamp,
        endTimestamp: endTimestamp,
        network: network,
        errorMessage: errorMessage,
        incomingAmount: incomingAmount,
        outgoingAmount: outgoingAmount,
        feePaid: feePaid,
        incomingContractTxid: incomingContractTxid,
        outgoingContractTxid: outgoingContractTxid,
        fundingTxids: fundingTxids,
        makersCount: makersCount,
        makerAddresses: makerAddresses,
        totalMakerFees: totalMakerFees,
        miningFee: miningFee,
        feePercentage: feePercentage,
        makerFeeInfo: makerFeeInfo,
        inputUtxos: inputUtxos,
        outputChangeAmounts: outputChangeAmounts,
        outputSwapAmounts: outputSwapAmounts,
        outputChangeUtxos: outputChangeUtxos,
        outputSwapUtxos: outputSwapUtxos,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(SwapReport value) {
    final total_length =
        FfiConverterString.allocationSize(value.swapId) +
        FfiConverterString.allocationSize(value.role) +
        FfiConverterString.allocationSize(value.status) +
        FfiConverterDouble64.allocationSize(value.swapDurationSeconds) +
        FfiConverterInt64.allocationSize(value.startTimestamp) +
        FfiConverterInt64.allocationSize(value.endTimestamp) +
        FfiConverterString.allocationSize(value.network) +
        FfiConverterOptionalString.allocationSize(value.errorMessage) +
        FfiConverterInt64.allocationSize(value.incomingAmount) +
        FfiConverterInt64.allocationSize(value.outgoingAmount) +
        FfiConverterInt64.allocationSize(value.feePaid) +
        FfiConverterOptionalString.allocationSize(value.incomingContractTxid) +
        FfiConverterOptionalString.allocationSize(value.outgoingContractTxid) +
        FfiConverterSequenceSequenceString.allocationSize(value.fundingTxids) +
        FfiConverterOptionalUInt32.allocationSize(value.makersCount) +
        FfiConverterSequenceString.allocationSize(value.makerAddresses) +
        FfiConverterInt64.allocationSize(value.totalMakerFees) +
        FfiConverterInt64.allocationSize(value.miningFee) +
        FfiConverterDouble64.allocationSize(value.feePercentage) +
        FfiConverterSequenceMakerFeeInfo.allocationSize(value.makerFeeInfo) +
        FfiConverterSequenceInt64.allocationSize(value.inputUtxos) +
        FfiConverterSequenceInt64.allocationSize(value.outputChangeAmounts) +
        FfiConverterSequenceInt64.allocationSize(value.outputSwapAmounts) +
        FfiConverterSequenceUtxoWithAddress.allocationSize(
          value.outputChangeUtxos,
        ) +
        FfiConverterSequenceUtxoWithAddress.allocationSize(
          value.outputSwapUtxos,
        ) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(SwapReport value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.swapId,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.role,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.status,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.swapDurationSeconds,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.startTimestamp,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.endTimestamp,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.network,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.errorMessage,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.incomingAmount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.outgoingAmount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.feePaid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.incomingContractTxid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.outgoingContractTxid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceSequenceString.write(
      value.fundingTxids,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.makersCount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceString.write(
      value.makerAddresses,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.totalMakerFees,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.miningFee,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterDouble64.write(
      value.feePercentage,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceMakerFeeInfo.write(
      value.makerFeeInfo,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceInt64.write(
      value.inputUtxos,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceInt64.write(
      value.outputChangeAmounts,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceInt64.write(
      value.outputSwapAmounts,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceUtxoWithAddress.write(
      value.outputChangeUtxos,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceUtxoWithAddress.write(
      value.outputSwapUtxos,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(SwapReport value) {
    return FfiConverterString.allocationSize(value.swapId) +
        FfiConverterString.allocationSize(value.role) +
        FfiConverterString.allocationSize(value.status) +
        FfiConverterDouble64.allocationSize(value.swapDurationSeconds) +
        FfiConverterInt64.allocationSize(value.startTimestamp) +
        FfiConverterInt64.allocationSize(value.endTimestamp) +
        FfiConverterString.allocationSize(value.network) +
        FfiConverterOptionalString.allocationSize(value.errorMessage) +
        FfiConverterInt64.allocationSize(value.incomingAmount) +
        FfiConverterInt64.allocationSize(value.outgoingAmount) +
        FfiConverterInt64.allocationSize(value.feePaid) +
        FfiConverterOptionalString.allocationSize(value.incomingContractTxid) +
        FfiConverterOptionalString.allocationSize(value.outgoingContractTxid) +
        FfiConverterSequenceSequenceString.allocationSize(value.fundingTxids) +
        FfiConverterOptionalUInt32.allocationSize(value.makersCount) +
        FfiConverterSequenceString.allocationSize(value.makerAddresses) +
        FfiConverterInt64.allocationSize(value.totalMakerFees) +
        FfiConverterInt64.allocationSize(value.miningFee) +
        FfiConverterDouble64.allocationSize(value.feePercentage) +
        FfiConverterSequenceMakerFeeInfo.allocationSize(value.makerFeeInfo) +
        FfiConverterSequenceInt64.allocationSize(value.inputUtxos) +
        FfiConverterSequenceInt64.allocationSize(value.outputChangeAmounts) +
        FfiConverterSequenceInt64.allocationSize(value.outputSwapAmounts) +
        FfiConverterSequenceUtxoWithAddress.allocationSize(
          value.outputChangeUtxos,
        ) +
        FfiConverterSequenceUtxoWithAddress.allocationSize(
          value.outputSwapUtxos,
        ) +
        0;
  }
}

class TotalUtxoInfo {
  final ListUnspentResultEntry listUnspentResultEntry;
  final UtxoSpendInfo utxoSpendInfo;
  TotalUtxoInfo({
    required this.listUnspentResultEntry,
    required this.utxoSpendInfo,
  });
}

class FfiConverterTotalUtxoInfo {
  static TotalUtxoInfo lift(RustBuffer buf) {
    return FfiConverterTotalUtxoInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<TotalUtxoInfo> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final listUnspentResultEntry_lifted =
        FfiConverterListUnspentResultEntry.read(
          Uint8List.view(buf.buffer, new_offset),
        );
    final listUnspentResultEntry = listUnspentResultEntry_lifted.value;
    new_offset += listUnspentResultEntry_lifted.bytesRead;
    final utxoSpendInfo_lifted = FfiConverterUtxoSpendInfo.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final utxoSpendInfo = utxoSpendInfo_lifted.value;
    new_offset += utxoSpendInfo_lifted.bytesRead;
    return LiftRetVal(
      TotalUtxoInfo(
        listUnspentResultEntry: listUnspentResultEntry,
        utxoSpendInfo: utxoSpendInfo,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(TotalUtxoInfo value) {
    final total_length =
        FfiConverterListUnspentResultEntry.allocationSize(
          value.listUnspentResultEntry,
        ) +
        FfiConverterUtxoSpendInfo.allocationSize(value.utxoSpendInfo) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(TotalUtxoInfo value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterListUnspentResultEntry.write(
      value.listUnspentResultEntry,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterUtxoSpendInfo.write(
      value.utxoSpendInfo,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(TotalUtxoInfo value) {
    return FfiConverterListUnspentResultEntry.allocationSize(
          value.listUnspentResultEntry,
        ) +
        FfiConverterUtxoSpendInfo.allocationSize(value.utxoSpendInfo) +
        0;
  }
}

class Txid {
  final String value;
  Txid({required this.value});
}

class FfiConverterTxid {
  static Txid lift(RustBuffer buf) {
    return FfiConverterTxid.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Txid> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final value_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final value = value_lifted.value;
    new_offset += value_lifted.bytesRead;
    return LiftRetVal(Txid(value: value), new_offset - buf.offsetInBytes);
  }

  static RustBuffer lower(Txid value) {
    final total_length = FfiConverterString.allocationSize(value.value) + 0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(Txid value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.value,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(Txid value) {
    return FfiConverterString.allocationSize(value.value) + 0;
  }
}

class UtxoSpendInfo {
  final String spendType;
  final String? path;
  final ScriptBuf? multisigRedeemscript;
  final Amount? inputValue;
  final int? index;
  UtxoSpendInfo({
    required this.spendType,
    this.path,
    this.multisigRedeemscript,
    this.inputValue,
    this.index,
  });
}

class FfiConverterUtxoSpendInfo {
  static UtxoSpendInfo lift(RustBuffer buf) {
    return FfiConverterUtxoSpendInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<UtxoSpendInfo> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final spendType_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final spendType = spendType_lifted.value;
    new_offset += spendType_lifted.bytesRead;
    final path_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final path = path_lifted.value;
    new_offset += path_lifted.bytesRead;
    final multisigRedeemscript_lifted = FfiConverterOptionalScriptBuf.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final multisigRedeemscript = multisigRedeemscript_lifted.value;
    new_offset += multisigRedeemscript_lifted.bytesRead;
    final inputValue_lifted = FfiConverterOptionalAmount.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final inputValue = inputValue_lifted.value;
    new_offset += inputValue_lifted.bytesRead;
    final index_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final index = index_lifted.value;
    new_offset += index_lifted.bytesRead;
    return LiftRetVal(
      UtxoSpendInfo(
        spendType: spendType,
        path: path,
        multisigRedeemscript: multisigRedeemscript,
        inputValue: inputValue,
        index: index,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(UtxoSpendInfo value) {
    final total_length =
        FfiConverterString.allocationSize(value.spendType) +
        FfiConverterOptionalString.allocationSize(value.path) +
        FfiConverterOptionalScriptBuf.allocationSize(
          value.multisigRedeemscript,
        ) +
        FfiConverterOptionalAmount.allocationSize(value.inputValue) +
        FfiConverterOptionalUInt32.allocationSize(value.index) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(UtxoSpendInfo value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterString.write(
      value.spendType,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.path,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalScriptBuf.write(
      value.multisigRedeemscript,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalAmount.write(
      value.inputValue,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.index,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(UtxoSpendInfo value) {
    return FfiConverterString.allocationSize(value.spendType) +
        FfiConverterOptionalString.allocationSize(value.path) +
        FfiConverterOptionalScriptBuf.allocationSize(
          value.multisigRedeemscript,
        ) +
        FfiConverterOptionalAmount.allocationSize(value.inputValue) +
        FfiConverterOptionalUInt32.allocationSize(value.index) +
        0;
  }
}

class UtxoWithAddress {
  final int amount;
  final String address;
  UtxoWithAddress({required this.amount, required this.address});
}

class FfiConverterUtxoWithAddress {
  static UtxoWithAddress lift(RustBuffer buf) {
    return FfiConverterUtxoWithAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<UtxoWithAddress> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final amount_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final amount = amount_lifted.value;
    new_offset += amount_lifted.bytesRead;
    final address_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final address = address_lifted.value;
    new_offset += address_lifted.bytesRead;
    return LiftRetVal(
      UtxoWithAddress(amount: amount, address: address),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(UtxoWithAddress value) {
    final total_length =
        FfiConverterInt64.allocationSize(value.amount) +
        FfiConverterString.allocationSize(value.address) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(UtxoWithAddress value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt64.write(
      value.amount,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.address,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(UtxoWithAddress value) {
    return FfiConverterInt64.allocationSize(value.amount) +
        FfiConverterString.allocationSize(value.address) +
        0;
  }
}

class WalletTxInfo {
  final int confirmations;
  final String? blockhash;
  final int? blockindex;
  final int? blocktime;
  final int? blockheight;
  final Txid txid;
  final int time;
  final int timereceived;
  final String bip125Replaceable;
  final List<Txid> walletConflicts;
  WalletTxInfo({
    required this.confirmations,
    this.blockhash,
    this.blockindex,
    this.blocktime,
    this.blockheight,
    required this.txid,
    required this.time,
    required this.timereceived,
    required this.bip125Replaceable,
    required this.walletConflicts,
  });
}

class FfiConverterWalletTxInfo {
  static WalletTxInfo lift(RustBuffer buf) {
    return FfiConverterWalletTxInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<WalletTxInfo> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final confirmations_lifted = FfiConverterInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final confirmations = confirmations_lifted.value;
    new_offset += confirmations_lifted.bytesRead;
    final blockhash_lifted = FfiConverterOptionalString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final blockhash = blockhash_lifted.value;
    new_offset += blockhash_lifted.bytesRead;
    final blockindex_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final blockindex = blockindex_lifted.value;
    new_offset += blockindex_lifted.bytesRead;
    final blocktime_lifted = FfiConverterOptionalInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final blocktime = blocktime_lifted.value;
    new_offset += blocktime_lifted.bytesRead;
    final blockheight_lifted = FfiConverterOptionalUInt32.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final blockheight = blockheight_lifted.value;
    new_offset += blockheight_lifted.bytesRead;
    final txid_lifted = FfiConverterTxid.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final txid = txid_lifted.value;
    new_offset += txid_lifted.bytesRead;
    final time_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final time = time_lifted.value;
    new_offset += time_lifted.bytesRead;
    final timereceived_lifted = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final timereceived = timereceived_lifted.value;
    new_offset += timereceived_lifted.bytesRead;
    final bip125Replaceable_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final bip125Replaceable = bip125Replaceable_lifted.value;
    new_offset += bip125Replaceable_lifted.bytesRead;
    final walletConflicts_lifted = FfiConverterSequenceTxid.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final walletConflicts = walletConflicts_lifted.value;
    new_offset += walletConflicts_lifted.bytesRead;
    return LiftRetVal(
      WalletTxInfo(
        confirmations: confirmations,
        blockhash: blockhash,
        blockindex: blockindex,
        blocktime: blocktime,
        blockheight: blockheight,
        txid: txid,
        time: time,
        timereceived: timereceived,
        bip125Replaceable: bip125Replaceable,
        walletConflicts: walletConflicts,
      ),
      new_offset - buf.offsetInBytes,
    );
  }

  static RustBuffer lower(WalletTxInfo value) {
    final total_length =
        FfiConverterInt32.allocationSize(value.confirmations) +
        FfiConverterOptionalString.allocationSize(value.blockhash) +
        FfiConverterOptionalUInt32.allocationSize(value.blockindex) +
        FfiConverterOptionalInt64.allocationSize(value.blocktime) +
        FfiConverterOptionalUInt32.allocationSize(value.blockheight) +
        FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterInt64.allocationSize(value.time) +
        FfiConverterInt64.allocationSize(value.timereceived) +
        FfiConverterString.allocationSize(value.bip125Replaceable) +
        FfiConverterSequenceTxid.allocationSize(value.walletConflicts) +
        0;
    final buf = Uint8List(total_length);
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int write(WalletTxInfo value, Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    new_offset += FfiConverterInt32.write(
      value.confirmations,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalString.write(
      value.blockhash,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.blockindex,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalInt64.write(
      value.blocktime,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterOptionalUInt32.write(
      value.blockheight,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterTxid.write(
      value.txid,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.time,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterInt64.write(
      value.timereceived,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterString.write(
      value.bip125Replaceable,
      Uint8List.view(buf.buffer, new_offset),
    );
    new_offset += FfiConverterSequenceTxid.write(
      value.walletConflicts,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset - buf.offsetInBytes;
  }

  static int allocationSize(WalletTxInfo value) {
    return FfiConverterInt32.allocationSize(value.confirmations) +
        FfiConverterOptionalString.allocationSize(value.blockhash) +
        FfiConverterOptionalUInt32.allocationSize(value.blockindex) +
        FfiConverterOptionalInt64.allocationSize(value.blocktime) +
        FfiConverterOptionalUInt32.allocationSize(value.blockheight) +
        FfiConverterTxid.allocationSize(value.txid) +
        FfiConverterInt64.allocationSize(value.time) +
        FfiConverterInt64.allocationSize(value.timereceived) +
        FfiConverterString.allocationSize(value.bip125Replaceable) +
        FfiConverterSequenceTxid.allocationSize(value.walletConflicts) +
        0;
  }
}

enum TakerBehavior {
  normal,
  dropConnectionAfterFullSetup,
  broadcastContractAfterFullSetup,
}

class FfiConverterTakerBehavior {
  static LiftRetVal<TakerBehavior> read(Uint8List buf) {
    final index = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    switch (index) {
      case 1:
        return LiftRetVal(TakerBehavior.normal, 4);
      case 2:
        return LiftRetVal(TakerBehavior.dropConnectionAfterFullSetup, 4);
      case 3:
        return LiftRetVal(TakerBehavior.broadcastContractAfterFullSetup, 4);
      default:
        throw UniffiInternalError(
          UniffiInternalError.unexpectedEnumCase,
          "Unable to determine enum variant",
        );
    }
  }

  static TakerBehavior lift(RustBuffer buffer) {
    return FfiConverterTakerBehavior.read(buffer.asUint8List()).value;
  }

  static RustBuffer lower(TakerBehavior input) {
    return toRustBuffer(createUint8ListFromInt(input.index + 1));
  }

  static int allocationSize(TakerBehavior _value) {
    return 4;
  }

  static int write(TakerBehavior value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.index + 1);
    return 4;
  }
}

abstract class TakerException implements Exception {
  RustBuffer lower();
  int allocationSize();
  int write(Uint8List buf);
}

class FfiConverterTakerException {
  static TakerException lift(RustBuffer buffer) {
    return FfiConverterTakerException.read(buffer.asUint8List()).value;
  }

  static LiftRetVal<TakerException> read(Uint8List buf) {
    final index = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    final subview = Uint8List.view(buf.buffer, buf.offsetInBytes + 4);
    switch (index) {
      case 1:
        final lifted = WalletTakerException.read(subview);
        return LiftRetVal<TakerException>(
          lifted.value,
          lifted.bytesRead - subview.offsetInBytes + 4,
        );
      case 2:
        final lifted = ProtocolTakerException.read(subview);
        return LiftRetVal<TakerException>(
          lifted.value,
          lifted.bytesRead - subview.offsetInBytes + 4,
        );
      case 3:
        final lifted = NetworkTakerException.read(subview);
        return LiftRetVal<TakerException>(
          lifted.value,
          lifted.bytesRead - subview.offsetInBytes + 4,
        );
      case 4:
        final lifted = GeneralTakerException.read(subview);
        return LiftRetVal<TakerException>(
          lifted.value,
          lifted.bytesRead - subview.offsetInBytes + 4,
        );
      case 5:
        final lifted = IoTakerException.read(subview);
        return LiftRetVal<TakerException>(
          lifted.value,
          lifted.bytesRead - subview.offsetInBytes + 4,
        );
      default:
        throw UniffiInternalError(
          UniffiInternalError.unexpectedEnumCase,
          "Unable to determine enum variant",
        );
    }
  }

  static RustBuffer lower(TakerException value) {
    return value.lower();
  }

  static int allocationSize(TakerException value) {
    return value.allocationSize();
  }

  static int write(TakerException value, Uint8List buf) {
    return value.write(buf) - buf.offsetInBytes;
  }
}

class WalletTakerException extends TakerException {
  final String msg;
  WalletTakerException(String this.msg);
  WalletTakerException._(String this.msg);
  static LiftRetVal<WalletTakerException> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final msg_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final msg = msg_lifted.value;
    new_offset += msg_lifted.bytesRead;
    return LiftRetVal(WalletTakerException._(msg), new_offset);
  }

  @override
  RustBuffer lower() {
    final buf = Uint8List(allocationSize());
    write(buf);
    return toRustBuffer(buf);
  }

  @override
  int allocationSize() {
    return FfiConverterString.allocationSize(msg) + 4;
  }

  @override
  int write(Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, 1);
    int new_offset = buf.offsetInBytes + 4;
    new_offset += FfiConverterString.write(
      msg,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset;
  }

  @override
  String toString() {
    return "WalletTakerException($msg)";
  }
}

class ProtocolTakerException extends TakerException {
  final String msg;
  ProtocolTakerException(String this.msg);
  ProtocolTakerException._(String this.msg);
  static LiftRetVal<ProtocolTakerException> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final msg_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final msg = msg_lifted.value;
    new_offset += msg_lifted.bytesRead;
    return LiftRetVal(ProtocolTakerException._(msg), new_offset);
  }

  @override
  RustBuffer lower() {
    final buf = Uint8List(allocationSize());
    write(buf);
    return toRustBuffer(buf);
  }

  @override
  int allocationSize() {
    return FfiConverterString.allocationSize(msg) + 4;
  }

  @override
  int write(Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, 2);
    int new_offset = buf.offsetInBytes + 4;
    new_offset += FfiConverterString.write(
      msg,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset;
  }

  @override
  String toString() {
    return "ProtocolTakerException($msg)";
  }
}

class NetworkTakerException extends TakerException {
  final String msg;
  NetworkTakerException(String this.msg);
  NetworkTakerException._(String this.msg);
  static LiftRetVal<NetworkTakerException> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final msg_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final msg = msg_lifted.value;
    new_offset += msg_lifted.bytesRead;
    return LiftRetVal(NetworkTakerException._(msg), new_offset);
  }

  @override
  RustBuffer lower() {
    final buf = Uint8List(allocationSize());
    write(buf);
    return toRustBuffer(buf);
  }

  @override
  int allocationSize() {
    return FfiConverterString.allocationSize(msg) + 4;
  }

  @override
  int write(Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, 3);
    int new_offset = buf.offsetInBytes + 4;
    new_offset += FfiConverterString.write(
      msg,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset;
  }

  @override
  String toString() {
    return "NetworkTakerException($msg)";
  }
}

class GeneralTakerException extends TakerException {
  final String msg;
  GeneralTakerException(String this.msg);
  GeneralTakerException._(String this.msg);
  static LiftRetVal<GeneralTakerException> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final msg_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final msg = msg_lifted.value;
    new_offset += msg_lifted.bytesRead;
    return LiftRetVal(GeneralTakerException._(msg), new_offset);
  }

  @override
  RustBuffer lower() {
    final buf = Uint8List(allocationSize());
    write(buf);
    return toRustBuffer(buf);
  }

  @override
  int allocationSize() {
    return FfiConverterString.allocationSize(msg) + 4;
  }

  @override
  int write(Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, 4);
    int new_offset = buf.offsetInBytes + 4;
    new_offset += FfiConverterString.write(
      msg,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset;
  }

  @override
  String toString() {
    return "GeneralTakerException($msg)";
  }
}

class IoTakerException extends TakerException {
  final String msg;
  IoTakerException(String this.msg);
  IoTakerException._(String this.msg);
  static LiftRetVal<IoTakerException> read(Uint8List buf) {
    int new_offset = buf.offsetInBytes;
    final msg_lifted = FfiConverterString.read(
      Uint8List.view(buf.buffer, new_offset),
    );
    final msg = msg_lifted.value;
    new_offset += msg_lifted.bytesRead;
    return LiftRetVal(IoTakerException._(msg), new_offset);
  }

  @override
  RustBuffer lower() {
    final buf = Uint8List(allocationSize());
    write(buf);
    return toRustBuffer(buf);
  }

  @override
  int allocationSize() {
    return FfiConverterString.allocationSize(msg) + 4;
  }

  @override
  int write(Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, 5);
    int new_offset = buf.offsetInBytes + 4;
    new_offset += FfiConverterString.write(
      msg,
      Uint8List.view(buf.buffer, new_offset),
    );
    return new_offset;
  }

  @override
  String toString() {
    return "IoTakerException($msg)";
  }
}

class TakerExceptionErrorHandler extends UniffiRustCallStatusErrorHandler {
  @override
  Exception lift(RustBuffer errorBuf) {
    return FfiConverterTakerException.lift(errorBuf);
  }
}

final TakerExceptionErrorHandler takerExceptionErrorHandler =
    TakerExceptionErrorHandler();

abstract class TakerInterface {
  void backup({required String destinationPath, required String? password});
  String displayOffer({required Offer makerOffer});
  List<String> fetchAllMakers();
  OfferBook fetchOffers();
  Balances getBalances();
  Address getNextExternalAddress({required AddressType addressType});
  List<Address> getNextInternalAddresses({
    required int count,
    required AddressType addressType,
  });
  List<ListTransactionResult> getTransactions({
    required int? count,
    required int? skip,
  });
  String getWalletName();
  List<TotalUtxoInfo> listAllUtxoSpendInfo();
  void lockUnspendableUtxos();
  String prepareCoinswap({required SwapParams swapParams});
  void recoverActiveSwap();
  Txid sendToAddress({
    required String address,
    required int amount,
    required double? feeRate,
    required List<OutPoint>? manuallySelectedOutpoints,
  });
  void setupLogging({required String? dataDir, required String logLevel});
  SwapReport startCoinswap({required String swapId});
  void syncAndSave();
  void syncOfferbookAndWait();
  bool verifyDeniability({required String swapId});
}

final _TakerFinalizer = Finalizer<Pointer<Void>>((ptr) {
  rustCall((status) => uniffi_coinswap_ffi_fn_free_taker(ptr, status));
});

class Taker implements TakerInterface {
  late final Pointer<Void> _ptr;
  Taker._(this._ptr) {
    _TakerFinalizer.attach(this, _ptr, detach: this);
  }
  Taker.init({
    required String? dataDir,
    required String? walletFileName,
    required RpcConfig? rpcConfig,
    required int? controlPort,
    required String? torAuthPassword,
    required String zmqAddr,
    required String? password,
  }) : _ptr = rustCall(
         (status) => uniffi_coinswap_ffi_fn_constructor_taker_init(
           FfiConverterOptionalString.lower(dataDir),
           FfiConverterOptionalString.lower(walletFileName),
           FfiConverterOptionalRpcConfig.lower(rpcConfig),
           FfiConverterOptionalUInt16.lower(controlPort),
           FfiConverterOptionalString.lower(torAuthPassword),
           FfiConverterString.lower(zmqAddr),
           FfiConverterOptionalString.lower(password),
           status,
         ),
         takerExceptionErrorHandler,
       ) {
    _TakerFinalizer.attach(this, _ptr, detach: this);
  }
  factory Taker.lift(Pointer<Void> ptr) {
    return Taker._(ptr);
  }
  static Pointer<Void> lower(Taker value) {
    return value.uniffiClonePointer();
  }

  Pointer<Void> uniffiClonePointer() {
    return rustCall(
      (status) => uniffi_coinswap_ffi_fn_clone_taker(_ptr, status),
    );
  }

  static int allocationSize(Taker value) {
    return 8;
  }

  static LiftRetVal<Taker> read(Uint8List buf) {
    final handle = buf.buffer.asByteData(buf.offsetInBytes).getInt64(0);
    final pointer = Pointer<Void>.fromAddress(handle);
    return LiftRetVal(Taker.lift(pointer), 8);
  }

  static int write(Taker value, Uint8List buf) {
    final handle = lower(value);
    buf.buffer.asByteData(buf.offsetInBytes).setInt64(0, handle.address);
    return 8;
  }

  void dispose() {
    _TakerFinalizer.detach(this);
    rustCall((status) => uniffi_coinswap_ffi_fn_free_taker(_ptr, status));
  }

  void backup({required String destinationPath, required String? password}) {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_backup(
        uniffiClonePointer(),
        FfiConverterString.lower(destinationPath),
        FfiConverterOptionalString.lower(password),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  String displayOffer({required Offer makerOffer}) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_display_offer(
        uniffiClonePointer(),
        FfiConverterOffer.lower(makerOffer),
        status,
      ),
      FfiConverterString.lift,
      takerExceptionErrorHandler,
    );
  }

  List<String> fetchAllMakers() {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_fetch_all_makers(
        uniffiClonePointer(),
        status,
      ),
      FfiConverterSequenceString.lift,
      takerExceptionErrorHandler,
    );
  }

  OfferBook fetchOffers() {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_fetch_offers(
        uniffiClonePointer(),
        status,
      ),
      FfiConverterOfferBook.lift,
      takerExceptionErrorHandler,
    );
  }

  Balances getBalances() {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_get_balances(
        uniffiClonePointer(),
        status,
      ),
      FfiConverterBalances.lift,
      takerExceptionErrorHandler,
    );
  }

  Address getNextExternalAddress({required AddressType addressType}) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_get_next_external_address(
        uniffiClonePointer(),
        FfiConverterAddressType.lower(addressType),
        status,
      ),
      FfiConverterAddress.lift,
      takerExceptionErrorHandler,
    );
  }

  List<Address> getNextInternalAddresses({
    required int count,
    required AddressType addressType,
  }) {
    return rustCallWithLifter(
      (status) =>
          uniffi_coinswap_ffi_fn_method_taker_get_next_internal_addresses(
            uniffiClonePointer(),
            FfiConverterUInt32.lower(count),
            FfiConverterAddressType.lower(addressType),
            status,
          ),
      FfiConverterSequenceAddress.lift,
      takerExceptionErrorHandler,
    );
  }

  List<ListTransactionResult> getTransactions({
    required int? count,
    required int? skip,
  }) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_get_transactions(
        uniffiClonePointer(),
        FfiConverterOptionalUInt32.lower(count),
        FfiConverterOptionalUInt32.lower(skip),
        status,
      ),
      FfiConverterSequenceListTransactionResult.lift,
      takerExceptionErrorHandler,
    );
  }

  String getWalletName() {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_get_wallet_name(
        uniffiClonePointer(),
        status,
      ),
      FfiConverterString.lift,
      takerExceptionErrorHandler,
    );
  }

  List<TotalUtxoInfo> listAllUtxoSpendInfo() {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_list_all_utxo_spend_info(
        uniffiClonePointer(),
        status,
      ),
      FfiConverterSequenceTotalUtxoInfo.lift,
      takerExceptionErrorHandler,
    );
  }

  void lockUnspendableUtxos() {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_lock_unspendable_utxos(
        uniffiClonePointer(),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  String prepareCoinswap({required SwapParams swapParams}) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_prepare_coinswap(
        uniffiClonePointer(),
        FfiConverterSwapParams.lower(swapParams),
        status,
      ),
      FfiConverterString.lift,
      takerExceptionErrorHandler,
    );
  }

  void recoverActiveSwap() {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_recover_active_swap(
        uniffiClonePointer(),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  Txid sendToAddress({
    required String address,
    required int amount,
    required double? feeRate,
    required List<OutPoint>? manuallySelectedOutpoints,
  }) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_send_to_address(
        uniffiClonePointer(),
        FfiConverterString.lower(address),
        FfiConverterInt64.lower(amount),
        FfiConverterOptionalDouble64.lower(feeRate),
        FfiConverterOptionalSequenceOutPoint.lower(manuallySelectedOutpoints),
        status,
      ),
      FfiConverterTxid.lift,
      takerExceptionErrorHandler,
    );
  }

  void setupLogging({required String? dataDir, required String logLevel}) {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_setup_logging(
        uniffiClonePointer(),
        FfiConverterOptionalString.lower(dataDir),
        FfiConverterString.lower(logLevel),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  SwapReport startCoinswap({required String swapId}) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_start_coinswap(
        uniffiClonePointer(),
        FfiConverterString.lower(swapId),
        status,
      ),
      FfiConverterSwapReport.lift,
      takerExceptionErrorHandler,
    );
  }

  void syncAndSave() {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_sync_and_save(
        uniffiClonePointer(),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  void syncOfferbookAndWait() {
    return rustCall((status) {
      uniffi_coinswap_ffi_fn_method_taker_sync_offerbook_and_wait(
        uniffiClonePointer(),
        status,
      );
    }, takerExceptionErrorHandler);
  }

  bool verifyDeniability({required String swapId}) {
    return rustCallWithLifter(
      (status) => uniffi_coinswap_ffi_fn_method_taker_verify_deniability(
        uniffiClonePointer(),
        FfiConverterString.lower(swapId),
        status,
      ),
      FfiConverterBool.lift,
      takerExceptionErrorHandler,
    );
  }
}

class UniffiInternalError implements Exception {
  static const int bufferOverflow = 0;
  static const int incompleteData = 1;
  static const int unexpectedOptionalTag = 2;
  static const int unexpectedEnumCase = 3;
  static const int unexpectedNullPointer = 4;
  static const int unexpectedRustCallStatusCode = 5;
  static const int unexpectedRustCallError = 6;
  static const int unexpectedStaleHandle = 7;
  static const int rustPanic = 8;
  final int errorCode;
  final String? panicMessage;
  const UniffiInternalError(this.errorCode, this.panicMessage);
  static UniffiInternalError panicked(String message) {
    return UniffiInternalError(rustPanic, message);
  }

  @override
  String toString() {
    switch (errorCode) {
      case bufferOverflow:
        return "UniFfi::BufferOverflow";
      case incompleteData:
        return "UniFfi::IncompleteData";
      case unexpectedOptionalTag:
        return "UniFfi::UnexpectedOptionalTag";
      case unexpectedEnumCase:
        return "UniFfi::UnexpectedEnumCase";
      case unexpectedNullPointer:
        return "UniFfi::UnexpectedNullPointer";
      case unexpectedRustCallStatusCode:
        return "UniFfi::UnexpectedRustCallStatusCode";
      case unexpectedRustCallError:
        return "UniFfi::UnexpectedRustCallError";
      case unexpectedStaleHandle:
        return "UniFfi::UnexpectedStaleHandle";
      case rustPanic:
        return "UniFfi::rustPanic: $panicMessage";
      default:
        return "UniFfi::UnknownError: $errorCode";
    }
  }
}

const int CALL_SUCCESS = 0;
const int CALL_ERROR = 1;
const int CALL_UNEXPECTED_ERROR = 2;

final class RustCallStatus extends Struct {
  @Int8()
  external int code;
  external RustBuffer errorBuf;
}

void checkCallStatus(
  UniffiRustCallStatusErrorHandler errorHandler,
  Pointer<RustCallStatus> status,
) {
  if (status.ref.code == CALL_SUCCESS) {
    return;
  } else if (status.ref.code == CALL_ERROR) {
    throw errorHandler.lift(status.ref.errorBuf);
  } else if (status.ref.code == CALL_UNEXPECTED_ERROR) {
    if (status.ref.errorBuf.len > 0) {
      throw UniffiInternalError.panicked(
        FfiConverterString.lift(status.ref.errorBuf),
      );
    } else {
      throw UniffiInternalError.panicked("Rust panic");
    }
  } else {
    throw UniffiInternalError.panicked(
      "Unexpected RustCallStatus code: \${status.ref.code}",
    );
  }
}

T rustCall<T>(
  T Function(Pointer<RustCallStatus>) callback, [
  UniffiRustCallStatusErrorHandler? errorHandler,
]) {
  final status = calloc<RustCallStatus>();
  try {
    final result = callback(status);
    checkCallStatus(errorHandler ?? NullRustCallStatusErrorHandler(), status);
    return result;
  } finally {
    calloc.free(status);
  }
}

T rustCallWithLifter<T, F>(
  F Function(Pointer<RustCallStatus>) ffiCall,
  T Function(F) lifter, [
  UniffiRustCallStatusErrorHandler? errorHandler,
]) {
  final status = calloc<RustCallStatus>();
  try {
    final rawResult = ffiCall(status);
    checkCallStatus(errorHandler ?? NullRustCallStatusErrorHandler(), status);
    return lifter(rawResult);
  } finally {
    calloc.free(status);
  }
}

class NullRustCallStatusErrorHandler extends UniffiRustCallStatusErrorHandler {
  @override
  Exception lift(RustBuffer errorBuf) {
    errorBuf.free();
    return UniffiInternalError.panicked("Unexpected CALL_ERROR");
  }
}

abstract class UniffiRustCallStatusErrorHandler {
  Exception lift(RustBuffer errorBuf);
}

final class RustBuffer extends Struct {
  @Uint64()
  external int capacity;
  @Uint64()
  external int len;
  external Pointer<Uint8> data;
  static RustBuffer alloc(int size) {
    return rustCall(
      (status) => ffi_coinswap_ffi_rustbuffer_alloc(size, status),
    );
  }

  static RustBuffer fromBytes(ForeignBytes bytes) {
    return rustCall(
      (status) => ffi_coinswap_ffi_rustbuffer_from_bytes(bytes, status),
    );
  }

  void free() {
    rustCall((status) => ffi_coinswap_ffi_rustbuffer_free(this, status));
  }

  RustBuffer reserve(int additionalCapacity) {
    return rustCall(
      (status) =>
          ffi_coinswap_ffi_rustbuffer_reserve(this, additionalCapacity, status),
    );
  }

  Uint8List asUint8List() {
    final dataList = data.asTypedList(len);
    final byteData = ByteData.sublistView(dataList);
    return Uint8List.view(byteData.buffer);
  }

  @override
  String toString() {
    return "RustBuffer{capacity: \$capacity, len: \$len, data: \$data}";
  }
}

RustBuffer toRustBuffer(Uint8List data) {
  final length = data.length;
  final Pointer<Uint8> frameData = calloc<Uint8>(length);
  final pointerList = frameData.asTypedList(length);
  pointerList.setAll(0, data);
  final bytes = calloc<ForeignBytes>();
  bytes.ref.len = length;
  bytes.ref.data = frameData;
  return RustBuffer.fromBytes(bytes.ref);
}

final class ForeignBytes extends Struct {
  @Int32()
  external int len;
  external Pointer<Uint8> data;
  void free() {
    calloc.free(data);
  }
}

class LiftRetVal<T> {
  final T value;
  final int bytesRead;
  const LiftRetVal(this.value, this.bytesRead);
  LiftRetVal<T> copyWithOffset(int offset) {
    return LiftRetVal(value, bytesRead + offset);
  }
}

abstract class FfiConverter<D, F> {
  const FfiConverter();
  D lift(F value);
  F lower(D value);
  D read(ByteData buffer, int offset);
  void write(D value, ByteData buffer, int offset);
  int size(D value);
}

mixin FfiConverterPrimitive<T> on FfiConverter<T, T> {
  @override
  T lift(T value) => value;
  @override
  T lower(T value) => value;
}
Uint8List createUint8ListFromInt(int value) {
  int length = value.bitLength ~/ 8 + 1;
  if (length != 4 && length != 8) {
    length = (value < 0x100000000) ? 4 : 8;
  }
  Uint8List uint8List = Uint8List(length);
  for (int i = length - 1; i >= 0; i--) {
    uint8List[i] = value & 0xFF;
    value >>= 8;
  }
  return uint8List;
}

class FfiConverterSequenceSequenceString {
  static List<List<String>> lift(RustBuffer buf) {
    return FfiConverterSequenceSequenceString.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<List<String>>> read(Uint8List buf) {
    List<List<String>> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterSequenceString.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<List<String>> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterSequenceString.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<List<String>> value) {
    return value
            .map((l) => FfiConverterSequenceString.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<List<String>> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterUInt32 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getUint32(0), 4);
  }

  static int lower(int value) {
    if (value < 0 || value > 4294967295) {
      throw ArgumentError("Value out of range for u32: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 4;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setUint32(0, lower(value));
    return 4;
  }
}

class FfiConverterOptionalString {
  static String? lift(RustBuffer buf) {
    return FfiConverterOptionalString.read(buf.asUint8List()).value;
  }

  static LiftRetVal<String?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterString.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<String?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([String? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterString.allocationSize(value) + 1;
  }

  static RustBuffer lower(String? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalString.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalString.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(String? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterString.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterSequenceInt64 {
  static List<int> lift(RustBuffer buf) {
    return FfiConverterSequenceInt64.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<int>> read(Uint8List buf) {
    List<int> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterInt64.read(Uint8List.view(buf.buffer, offset));
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<int> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterInt64.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<int> value) {
    return value
            .map((l) => FfiConverterInt64.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<int> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterDouble64 {
  static double lift(double value) => value;
  static LiftRetVal<double> read(Uint8List buf) {
    return LiftRetVal(
      buf.buffer.asByteData(buf.offsetInBytes).getFloat64(0),
      8,
    );
  }

  static double lower(double value) => value;
  static int allocationSize([double value = 0]) {
    return 8;
  }

  static int write(double value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setFloat64(0, value);
    return FfiConverterDouble64.allocationSize();
  }
}

class FfiConverterOptionalOffer {
  static Offer? lift(RustBuffer buf) {
    return FfiConverterOptionalOffer.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Offer?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterOffer.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<Offer?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([Offer? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterOffer.allocationSize(value) + 1;
  }

  static RustBuffer lower(Offer? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalOffer.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalOffer.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(Offer? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterOffer.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalSequenceOutPoint {
  static List<OutPoint>? lift(RustBuffer buf) {
    return FfiConverterOptionalSequenceOutPoint.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<OutPoint>?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterSequenceOutPoint.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<List<OutPoint>?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([List<OutPoint>? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterSequenceOutPoint.allocationSize(value) + 1;
  }

  static RustBuffer lower(List<OutPoint>? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalSequenceOutPoint.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalSequenceOutPoint.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(List<OutPoint>? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterSequenceOutPoint.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalScriptBuf {
  static ScriptBuf? lift(RustBuffer buf) {
    return FfiConverterOptionalScriptBuf.read(buf.asUint8List()).value;
  }

  static LiftRetVal<ScriptBuf?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterScriptBuf.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<ScriptBuf?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([ScriptBuf? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterScriptBuf.allocationSize(value) + 1;
  }

  static RustBuffer lower(ScriptBuf? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalScriptBuf.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalScriptBuf.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(ScriptBuf? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterScriptBuf.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalMakerProtocol {
  static MakerProtocol? lift(RustBuffer buf) {
    return FfiConverterOptionalMakerProtocol.read(buf.asUint8List()).value;
  }

  static LiftRetVal<MakerProtocol?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterMakerProtocol.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<MakerProtocol?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([MakerProtocol? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterMakerProtocol.allocationSize(value) + 1;
  }

  static RustBuffer lower(MakerProtocol? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalMakerProtocol.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalMakerProtocol.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(MakerProtocol? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterMakerProtocol.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalUInt8 {
  static int? lift(RustBuffer buf) {
    return FfiConverterOptionalUInt8.read(buf.asUint8List()).value;
  }

  static LiftRetVal<int?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterUInt8.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<int?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([int? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterUInt8.allocationSize(value) + 1;
  }

  static RustBuffer lower(int? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalUInt8.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalUInt8.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(int? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterUInt8.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterUInt8 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getUint8(0), 1);
  }

  static int lower(int value) {
    if (value < 0 || value > 255) {
      throw ArgumentError("Value out of range for u8: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 1;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setUint8(0, lower(value));
    return 1;
  }
}

class FfiConverterSequenceUtxoWithAddress {
  static List<UtxoWithAddress> lift(RustBuffer buf) {
    return FfiConverterSequenceUtxoWithAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<UtxoWithAddress>> read(Uint8List buf) {
    List<UtxoWithAddress> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterUtxoWithAddress.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<UtxoWithAddress> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterUtxoWithAddress.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<UtxoWithAddress> value) {
    return value
            .map((l) => FfiConverterUtxoWithAddress.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<UtxoWithAddress> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterBool {
  static bool lift(int value) {
    return value == 1;
  }

  static int lower(bool value) {
    return value ? 1 : 0;
  }

  static LiftRetVal<bool> read(Uint8List buf) {
    return LiftRetVal(FfiConverterBool.lift(buf.first), 1);
  }

  static RustBuffer lowerIntoRustBuffer(bool value) {
    return toRustBuffer(Uint8List.fromList([FfiConverterBool.lower(value)]));
  }

  static int allocationSize([bool value = false]) {
    return 1;
  }

  static int write(bool value, Uint8List buf) {
    buf.setAll(0, [value ? 1 : 0]);
    return allocationSize();
  }
}

class FfiConverterOptionalSequenceString {
  static List<String>? lift(RustBuffer buf) {
    return FfiConverterOptionalSequenceString.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<String>?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterSequenceString.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<List<String>?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([List<String>? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterSequenceString.allocationSize(value) + 1;
  }

  static RustBuffer lower(List<String>? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalSequenceString.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalSequenceString.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(List<String>? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterSequenceString.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterInt64 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getInt64(0), 8);
  }

  static int lower(int value) {
    if (value < -9223372036854775808 || value > 9223372036854775807) {
      throw ArgumentError("Value out of range for i64: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 8;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt64(0, lower(value));
    return 8;
  }
}

class FfiConverterOptionalAddress {
  static Address? lift(RustBuffer buf) {
    return FfiConverterOptionalAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Address?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterAddress.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<Address?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([Address? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterAddress.allocationSize(value) + 1;
  }

  static RustBuffer lower(Address? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalAddress.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalAddress.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(Address? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterAddress.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterUInt64 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getUint64(0), 8);
  }

  static int lower(int value) {
    if (value < 0) {
      throw ArgumentError("Value out of range for u64: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 8;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setUint64(0, lower(value));
    return 8;
  }
}

class FfiConverterOptionalRpcConfig {
  static RpcConfig? lift(RustBuffer buf) {
    return FfiConverterOptionalRpcConfig.read(buf.asUint8List()).value;
  }

  static LiftRetVal<RpcConfig?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterRpcConfig.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<RpcConfig?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([RpcConfig? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterRpcConfig.allocationSize(value) + 1;
  }

  static RustBuffer lower(RpcConfig? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalRpcConfig.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalRpcConfig.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(RpcConfig? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterRpcConfig.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalBool {
  static bool? lift(RustBuffer buf) {
    return FfiConverterOptionalBool.read(buf.asUint8List()).value;
  }

  static LiftRetVal<bool?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterBool.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<bool?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([bool? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterBool.allocationSize(value) + 1;
  }

  static RustBuffer lower(bool? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalBool.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalBool.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(bool? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterBool.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterUInt16 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getUint16(0), 2);
  }

  static int lower(int value) {
    if (value < 0 || value > 65535) {
      throw ArgumentError("Value out of range for u16: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 2;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setUint16(0, lower(value));
    return 2;
  }
}

class FfiConverterInt32 {
  static int lift(int value) => value;
  static LiftRetVal<int> read(Uint8List buf) {
    return LiftRetVal(buf.buffer.asByteData(buf.offsetInBytes).getInt32(0), 4);
  }

  static int lower(int value) {
    if (value < -2147483648 || value > 2147483647) {
      throw ArgumentError("Value out of range for i32: " + value.toString());
    }
    return value;
  }

  static int allocationSize([int value = 0]) {
    return 4;
  }

  static int write(int value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, lower(value));
    return 4;
  }
}

class FfiConverterSequenceOutPoint {
  static List<OutPoint> lift(RustBuffer buf) {
    return FfiConverterSequenceOutPoint.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<OutPoint>> read(Uint8List buf) {
    List<OutPoint> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterOutPoint.read(Uint8List.view(buf.buffer, offset));
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<OutPoint> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterOutPoint.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<OutPoint> value) {
    return value
            .map((l) => FfiConverterOutPoint.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<OutPoint> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterSequenceMakerOfferCandidate {
  static List<MakerOfferCandidate> lift(RustBuffer buf) {
    return FfiConverterSequenceMakerOfferCandidate.read(
      buf.asUint8List(),
    ).value;
  }

  static LiftRetVal<List<MakerOfferCandidate>> read(Uint8List buf) {
    List<MakerOfferCandidate> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterMakerOfferCandidate.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<MakerOfferCandidate> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterMakerOfferCandidate.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<MakerOfferCandidate> value) {
    return value
            .map((l) => FfiConverterMakerOfferCandidate.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<MakerOfferCandidate> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterOptionalInt64 {
  static int? lift(RustBuffer buf) {
    return FfiConverterOptionalInt64.read(buf.asUint8List()).value;
  }

  static LiftRetVal<int?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterInt64.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<int?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([int? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterInt64.allocationSize(value) + 1;
  }

  static RustBuffer lower(int? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalInt64.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalInt64.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(int? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterInt64.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterSequenceListTransactionResult {
  static List<ListTransactionResult> lift(RustBuffer buf) {
    return FfiConverterSequenceListTransactionResult.read(
      buf.asUint8List(),
    ).value;
  }

  static LiftRetVal<List<ListTransactionResult>> read(Uint8List buf) {
    List<ListTransactionResult> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterListTransactionResult.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<ListTransactionResult> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterListTransactionResult.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<ListTransactionResult> value) {
    return value
            .map((l) => FfiConverterListTransactionResult.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<ListTransactionResult> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterSequenceTotalUtxoInfo {
  static List<TotalUtxoInfo> lift(RustBuffer buf) {
    return FfiConverterSequenceTotalUtxoInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<TotalUtxoInfo>> read(Uint8List buf) {
    List<TotalUtxoInfo> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterTotalUtxoInfo.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<TotalUtxoInfo> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterTotalUtxoInfo.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<TotalUtxoInfo> value) {
    return value
            .map((l) => FfiConverterTotalUtxoInfo.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<TotalUtxoInfo> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterOptionalSignedAmountSats {
  static SignedAmountSats? lift(RustBuffer buf) {
    return FfiConverterOptionalSignedAmountSats.read(buf.asUint8List()).value;
  }

  static LiftRetVal<SignedAmountSats?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterSignedAmountSats.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<SignedAmountSats?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([SignedAmountSats? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterSignedAmountSats.allocationSize(value) + 1;
  }

  static RustBuffer lower(SignedAmountSats? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalSignedAmountSats.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalSignedAmountSats.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(SignedAmountSats? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterSignedAmountSats.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterOptionalDouble64 {
  static double? lift(RustBuffer buf) {
    return FfiConverterOptionalDouble64.read(buf.asUint8List()).value;
  }

  static LiftRetVal<double?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterDouble64.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<double?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([double? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterDouble64.allocationSize(value) + 1;
  }

  static RustBuffer lower(double? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalDouble64.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalDouble64.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(double? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterDouble64.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterSequenceTxid {
  static List<Txid> lift(RustBuffer buf) {
    return FfiConverterSequenceTxid.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<Txid>> read(Uint8List buf) {
    List<Txid> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterTxid.read(Uint8List.view(buf.buffer, offset));
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<Txid> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterTxid.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<Txid> value) {
    return value
            .map((l) => FfiConverterTxid.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<Txid> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterOptionalUInt32 {
  static int? lift(RustBuffer buf) {
    return FfiConverterOptionalUInt32.read(buf.asUint8List()).value;
  }

  static LiftRetVal<int?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterUInt32.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<int?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([int? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterUInt32.allocationSize(value) + 1;
  }

  static RustBuffer lower(int? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalUInt32.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalUInt32.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(int? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterUInt32.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterString {
  static String lift(RustBuffer buf) {
    return utf8.decoder.convert(buf.asUint8List());
  }

  static RustBuffer lower(String value) {
    return toRustBuffer(Utf8Encoder().convert(value));
  }

  static LiftRetVal<String> read(Uint8List buf) {
    final end = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0) + 4;
    return LiftRetVal(utf8.decoder.convert(buf, 4, end), end);
  }

  static int allocationSize([String value = ""]) {
    return utf8.encoder.convert(value).length + 4;
  }

  static int write(String value, Uint8List buf) {
    final list = utf8.encoder.convert(value);
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, list.length);
    buf.setAll(4, list);
    return list.length + 4;
  }
}

class FfiConverterSequenceString {
  static List<String> lift(RustBuffer buf) {
    return FfiConverterSequenceString.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<String>> read(Uint8List buf) {
    List<String> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterString.read(Uint8List.view(buf.buffer, offset));
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<String> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterString.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<String> value) {
    return value
            .map((l) => FfiConverterString.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<String> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterOptionalUInt16 {
  static int? lift(RustBuffer buf) {
    return FfiConverterOptionalUInt16.read(buf.asUint8List()).value;
  }

  static LiftRetVal<int?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterUInt16.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<int?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([int? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterUInt16.allocationSize(value) + 1;
  }

  static RustBuffer lower(int? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalUInt16.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalUInt16.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(int? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterUInt16.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

class FfiConverterSequenceAddress {
  static List<Address> lift(RustBuffer buf) {
    return FfiConverterSequenceAddress.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<Address>> read(Uint8List buf) {
    List<Address> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterAddress.read(Uint8List.view(buf.buffer, offset));
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<Address> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterAddress.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<Address> value) {
    return value
            .map((l) => FfiConverterAddress.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<Address> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterUint8List {
  static Uint8List lift(RustBuffer value) {
    return FfiConverterUint8List.read(value.asUint8List()).value;
  }

  static LiftRetVal<Uint8List> read(Uint8List buf) {
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    final bytes = Uint8List.view(buf.buffer, buf.offsetInBytes + 4, length);
    return LiftRetVal(bytes, length + 4);
  }

  static RustBuffer lower(Uint8List value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }

  static int allocationSize([Uint8List? value]) {
    if (value == null) {
      return 4;
    }
    return 4 + value.length;
  }

  static int write(Uint8List value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    buf.setRange(4, 4 + value.length, value);
    return 4 + value.length;
  }
}

class FfiConverterSequenceMakerFeeInfo {
  static List<MakerFeeInfo> lift(RustBuffer buf) {
    return FfiConverterSequenceMakerFeeInfo.read(buf.asUint8List()).value;
  }

  static LiftRetVal<List<MakerFeeInfo>> read(Uint8List buf) {
    List<MakerFeeInfo> res = [];
    final length = buf.buffer.asByteData(buf.offsetInBytes).getInt32(0);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < length; i++) {
      final ret = FfiConverterMakerFeeInfo.read(
        Uint8List.view(buf.buffer, offset),
      );
      offset += ret.bytesRead;
      res.add(ret.value);
    }
    return LiftRetVal(res, offset - buf.offsetInBytes);
  }

  static int write(List<MakerFeeInfo> value, Uint8List buf) {
    buf.buffer.asByteData(buf.offsetInBytes).setInt32(0, value.length);
    int offset = buf.offsetInBytes + 4;
    for (var i = 0; i < value.length; i++) {
      offset += FfiConverterMakerFeeInfo.write(
        value[i],
        Uint8List.view(buf.buffer, offset),
      );
    }
    return offset - buf.offsetInBytes;
  }

  static int allocationSize(List<MakerFeeInfo> value) {
    return value
            .map((l) => FfiConverterMakerFeeInfo.allocationSize(l))
            .fold(0, (a, b) => a + b) +
        4;
  }

  static RustBuffer lower(List<MakerFeeInfo> value) {
    final buf = Uint8List(allocationSize(value));
    write(value, buf);
    return toRustBuffer(buf);
  }
}

class FfiConverterOptionalAmount {
  static Amount? lift(RustBuffer buf) {
    return FfiConverterOptionalAmount.read(buf.asUint8List()).value;
  }

  static LiftRetVal<Amount?> read(Uint8List buf) {
    if (ByteData.view(buf.buffer, buf.offsetInBytes).getInt8(0) == 0) {
      return LiftRetVal(null, 1);
    }
    final result = FfiConverterAmount.read(
      Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
    );
    return LiftRetVal<Amount?>(result.value, result.bytesRead + 1);
  }

  static int allocationSize([Amount? value]) {
    if (value == null) {
      return 1;
    }
    return FfiConverterAmount.allocationSize(value) + 1;
  }

  static RustBuffer lower(Amount? value) {
    if (value == null) {
      return toRustBuffer(Uint8List.fromList([0]));
    }
    final length = FfiConverterOptionalAmount.allocationSize(value);
    final Pointer<Uint8> frameData = calloc<Uint8>(length);
    final buf = frameData.asTypedList(length);
    FfiConverterOptionalAmount.write(value, buf);
    final bytes = calloc<ForeignBytes>();
    bytes.ref.len = length;
    bytes.ref.data = frameData;
    return RustBuffer.fromBytes(bytes.ref);
  }

  static int write(Amount? value, Uint8List buf) {
    if (value == null) {
      buf[0] = 0;
      return 1;
    }
    buf[0] = 1;
    return FfiConverterAmount.write(
          value,
          Uint8List.view(buf.buffer, buf.offsetInBytes + 1),
        ) +
        1;
  }
}

const int UNIFFI_RUST_FUTURE_POLL_READY = 0;
const int UNIFFI_RUST_FUTURE_POLL_MAYBE_READY = 1;
typedef UniffiRustFutureContinuationCallback = Void Function(Uint64, Int8);
final _uniffiRustFutureContinuationHandles = UniffiHandleMap<Completer<int>>();
Future<T> uniffiRustCallAsync<T, F>(
  Pointer<Void> Function() rustFutureFunc,
  void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
  pollFunc,
  F Function(Pointer<Void>, Pointer<RustCallStatus>) completeFunc,
  void Function(Pointer<Void>) freeFunc,
  T Function(F) liftFunc, [
  UniffiRustCallStatusErrorHandler? errorHandler,
]) async {
  final rustFuture = rustFutureFunc();
  final completer = Completer<int>();
  final handle = _uniffiRustFutureContinuationHandles.insert(completer);
  final callbackData = Pointer<Void>.fromAddress(handle);
  late final NativeCallable<UniffiRustFutureContinuationCallback> callback;
  void repoll() {
    pollFunc(rustFuture, callback.nativeFunction, callbackData);
  }

  void onResponse(int data, int pollResult) {
    if (pollResult == UNIFFI_RUST_FUTURE_POLL_READY) {
      final readyCompleter = _uniffiRustFutureContinuationHandles.maybeRemove(
        data,
      );
      if (readyCompleter != null && !readyCompleter.isCompleted) {
        readyCompleter.complete(pollResult);
      }
    } else if (pollResult == UNIFFI_RUST_FUTURE_POLL_MAYBE_READY) {
      repoll();
    } else {
      final errorCompleter = _uniffiRustFutureContinuationHandles.maybeRemove(
        data,
      );
      if (errorCompleter != null && !errorCompleter.isCompleted) {
        errorCompleter.completeError(
          UniffiInternalError.panicked(
            "Unexpected poll result from Rust future: \$pollResult",
          ),
        );
      }
    }
  }

  callback = NativeCallable<UniffiRustFutureContinuationCallback>.listener(
    onResponse,
  );
  try {
    repoll();
    await completer.future;
    final status = calloc<RustCallStatus>();
    try {
      final result = completeFunc(rustFuture, status);
      checkCallStatus(errorHandler ?? NullRustCallStatusErrorHandler(), status);
      return liftFunc(result);
    } finally {
      calloc.free(status);
    }
  } finally {
    callback.close();
    _uniffiRustFutureContinuationHandles.maybeRemove(handle);
    freeFunc(rustFuture);
  }
}

typedef UniffiForeignFutureFree = Void Function(Uint64);
typedef UniffiForeignFutureFreeDart = void Function(int);

class _UniffiForeignFutureState {
  bool cancelled = false;
}

final _uniffiForeignFutureHandleMap =
    UniffiHandleMap<_UniffiForeignFutureState>();
void _uniffiForeignFutureFree(int handle) {
  final state = _uniffiForeignFutureHandleMap.maybeRemove(handle);
  if (state != null) {
    state.cancelled = true;
  }
}

final Pointer<NativeFunction<UniffiForeignFutureFree>>
_uniffiForeignFutureFreePointer = Pointer.fromFunction<UniffiForeignFutureFree>(
  _uniffiForeignFutureFree,
);

final class UniffiForeignFuture extends Struct {
  @Uint64()
  external int handle;
  external Pointer<NativeFunction<UniffiForeignFutureFree>> free;
}

class UniffiHandleMap<T> {
  final Map<int, T> _map = {};
  int _counter = 1;
  int insert(T obj) {
    final handle = _counter;
    _counter += 2;
    _map[handle] = obj;
    return handle;
  }

  T get(int handle) {
    final obj = _map[handle];
    if (obj == null) {
      throw UniffiInternalError(
        UniffiInternalError.unexpectedStaleHandle,
        "Handle not found",
      );
    }
    return obj;
  }

  void remove(int handle) {
    if (maybeRemove(handle) == null) {
      throw UniffiInternalError(
        UniffiInternalError.unexpectedStaleHandle,
        "Handle not found",
      );
    }
  }

  T? maybeRemove(int handle) {
    return _map.remove(handle);
  }
}

const _uniffiAssetId = "package:coinswap_dart/uniffi:coinswap_dart_ffi";
RpcConfig createDefaultRpcConfig() {
  return rustCallWithLifter(
    (status) => uniffi_coinswap_ffi_fn_func_create_default_rpc_config(status),
    FfiConverterRpcConfig.lift,
    null,
  );
}

FeeRates fetchMempoolFees() {
  return rustCallWithLifter(
    (status) => uniffi_coinswap_ffi_fn_func_fetch_mempool_fees(status),
    FfiConverterFeeRates.lift,
    takerExceptionErrorHandler,
  );
}

bool isWalletEncrypted({required String walletPath}) {
  return rustCallWithLifter(
    (status) => uniffi_coinswap_ffi_fn_func_is_wallet_encrypted(
      FfiConverterString.lower(walletPath),
      status,
    ),
    FfiConverterBool.lift,
    takerExceptionErrorHandler,
  );
}

void restoreWalletGuiApp({
  required String? dataDir,
  required String? walletFileName,
  required RpcConfig rpcConfig,
  required String backupFilePath,
  required String? password,
}) {
  return rustCall((status) {
    uniffi_coinswap_ffi_fn_func_restore_wallet_gui_app(
      FfiConverterOptionalString.lower(dataDir),
      FfiConverterOptionalString.lower(walletFileName),
      FfiConverterRpcConfig.lower(rpcConfig),
      FfiConverterString.lower(backupFilePath),
      FfiConverterOptionalString.lower(password),
      status,
    );
  }, null);
}

void setupLogging({required String? dataDir}) {
  return rustCall((status) {
    uniffi_coinswap_ffi_fn_func_setup_logging(
      FfiConverterOptionalString.lower(dataDir),
      status,
    );
  }, takerExceptionErrorHandler);
}

@Native<Pointer<Void> Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external Pointer<Void> uniffi_coinswap_ffi_fn_clone_taker(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_free_taker(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Pointer<Void> Function(
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    Pointer<RustCallStatus>,
  )
>(assetId: _uniffiAssetId)
external Pointer<Void> uniffi_coinswap_ffi_fn_constructor_taker_init(
  RustBuffer data_dir,
  RustBuffer wallet_file_name,
  RustBuffer rpc_config,
  RustBuffer control_port,
  RustBuffer tor_auth_password,
  RustBuffer zmq_addr,
  RustBuffer password,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(Pointer<Void>, RustBuffer, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external void uniffi_coinswap_ffi_fn_method_taker_backup(
  Pointer<Void> ptr,
  RustBuffer destination_path,
  RustBuffer password,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(Pointer<Void>, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_display_offer(
  Pointer<Void> ptr,
  RustBuffer maker_offer,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_fetch_all_makers(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_fetch_offers(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_get_balances(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(Pointer<Void>, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external RustBuffer
uniffi_coinswap_ffi_fn_method_taker_get_next_external_address(
  Pointer<Void> ptr,
  RustBuffer address_type,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(
    Pointer<Void>,
    Uint32,
    RustBuffer,
    Pointer<RustCallStatus>,
  )
>(assetId: _uniffiAssetId)
external RustBuffer
uniffi_coinswap_ffi_fn_method_taker_get_next_internal_addresses(
  Pointer<Void> ptr,
  int count,
  RustBuffer address_type,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(
    Pointer<Void>,
    RustBuffer,
    RustBuffer,
    Pointer<RustCallStatus>,
  )
>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_get_transactions(
  Pointer<Void> ptr,
  RustBuffer count,
  RustBuffer skip,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_get_wallet_name(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer
uniffi_coinswap_ffi_fn_method_taker_list_all_utxo_spend_info(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_method_taker_lock_unspendable_utxos(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(Pointer<Void>, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_prepare_coinswap(
  Pointer<Void> ptr,
  RustBuffer swap_params,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_method_taker_recover_active_swap(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(
    Pointer<Void>,
    RustBuffer,
    Int64,
    RustBuffer,
    RustBuffer,
    Pointer<RustCallStatus>,
  )
>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_send_to_address(
  Pointer<Void> ptr,
  RustBuffer address,
  int amount,
  RustBuffer fee_rate,
  RustBuffer manually_selected_outpoints,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(Pointer<Void>, RustBuffer, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external void uniffi_coinswap_ffi_fn_method_taker_setup_logging(
  Pointer<Void> ptr,
  RustBuffer data_dir,
  RustBuffer log_level,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  RustBuffer Function(Pointer<Void>, RustBuffer, Pointer<RustCallStatus>)
>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_method_taker_start_coinswap(
  Pointer<Void> ptr,
  RustBuffer swap_id,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_method_taker_sync_and_save(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_method_taker_sync_offerbook_and_wait(
  Pointer<Void> ptr,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Int8 Function(Pointer<Void>, RustBuffer, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int uniffi_coinswap_ffi_fn_method_taker_verify_deniability(
  Pointer<Void> ptr,
  RustBuffer swap_id,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<RustCallStatus>)>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_func_create_default_rpc_config(
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Pointer<RustCallStatus>)>(assetId: _uniffiAssetId)
external RustBuffer uniffi_coinswap_ffi_fn_func_fetch_mempool_fees(
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Int8 Function(RustBuffer, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int uniffi_coinswap_ffi_fn_func_is_wallet_encrypted(
  RustBuffer wallet_path,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    RustBuffer,
    Pointer<RustCallStatus>,
  )
>(assetId: _uniffiAssetId)
external void uniffi_coinswap_ffi_fn_func_restore_wallet_gui_app(
  RustBuffer data_dir,
  RustBuffer wallet_file_name,
  RustBuffer rpc_config,
  RustBuffer backup_file_path,
  RustBuffer password,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(RustBuffer, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void uniffi_coinswap_ffi_fn_func_setup_logging(
  RustBuffer data_dir,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(Uint64, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer ffi_coinswap_ffi_rustbuffer_alloc(
  int size,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(ForeignBytes, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer ffi_coinswap_ffi_rustbuffer_from_bytes(
  ForeignBytes bytes,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Void Function(RustBuffer, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void ffi_coinswap_ffi_rustbuffer_free(
  RustBuffer buf,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<RustBuffer Function(RustBuffer, Uint64, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer ffi_coinswap_ffi_rustbuffer_reserve(
  RustBuffer buf,
  int additional,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_u8(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_u8(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_u8(Pointer<Void> handle);

@Native<Uint8 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_u8(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_i8(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_i8(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_i8(Pointer<Void> handle);

@Native<Int8 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_i8(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_u16(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_u16(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_u16(Pointer<Void> handle);

@Native<Uint16 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_u16(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_i16(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_i16(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_i16(Pointer<Void> handle);

@Native<Int16 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_i16(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_u32(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_u32(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_u32(Pointer<Void> handle);

@Native<Uint32 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_u32(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_i32(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_i32(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_i32(Pointer<Void> handle);

@Native<Int32 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_i32(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_u64(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_u64(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_u64(Pointer<Void> handle);

@Native<Uint64 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_u64(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_i64(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_i64(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_i64(Pointer<Void> handle);

@Native<Int64 Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external int ffi_coinswap_ffi_rust_future_complete_i64(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_f32(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_f32(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_f32(Pointer<Void> handle);

@Native<Float Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external double ffi_coinswap_ffi_rust_future_complete_f32(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_f64(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_f64(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_f64(Pointer<Void> handle);

@Native<Double Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external double ffi_coinswap_ffi_rust_future_complete_f64(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_rust_buffer(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_rust_buffer(
  Pointer<Void> handle,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_rust_buffer(
  Pointer<Void> handle,
);

@Native<RustBuffer Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external RustBuffer ffi_coinswap_ffi_rust_future_complete_rust_buffer(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<
  Void Function(
    Pointer<Void>,
    Pointer<NativeFunction<UniffiRustFutureContinuationCallback>>,
    Pointer<Void>,
  )
>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_poll_void(
  Pointer<Void> handle,
  Pointer<NativeFunction<UniffiRustFutureContinuationCallback>> callback,
  Pointer<Void> callback_data,
);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_cancel_void(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>)>(assetId: _uniffiAssetId)
external void ffi_coinswap_ffi_rust_future_free_void(Pointer<Void> handle);

@Native<Void Function(Pointer<Void>, Pointer<RustCallStatus>)>(
  assetId: _uniffiAssetId,
)
external void ffi_coinswap_ffi_rust_future_complete_void(
  Pointer<Void> handle,
  Pointer<RustCallStatus> uniffiStatus,
);

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_func_create_default_rpc_config();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_func_fetch_mempool_fees();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_func_is_wallet_encrypted();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_func_restore_wallet_gui_app();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_func_setup_logging();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_backup();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_display_offer();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_fetch_all_makers();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_fetch_offers();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_get_balances();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int
uniffi_coinswap_ffi_checksum_method_taker_get_next_external_address();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int
uniffi_coinswap_ffi_checksum_method_taker_get_next_internal_addresses();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_get_transactions();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_get_wallet_name();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int
uniffi_coinswap_ffi_checksum_method_taker_list_all_utxo_spend_info();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_lock_unspendable_utxos();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_prepare_coinswap();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_recover_active_swap();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_send_to_address();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_setup_logging();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_start_coinswap();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_sync_and_save();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int
uniffi_coinswap_ffi_checksum_method_taker_sync_offerbook_and_wait();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_method_taker_verify_deniability();

@Native<Uint16 Function()>(assetId: _uniffiAssetId)
external int uniffi_coinswap_ffi_checksum_constructor_taker_init();

@Native<Uint32 Function()>(assetId: _uniffiAssetId)
external int ffi_coinswap_ffi_uniffi_contract_version();

void _checkApiVersion() {
  final bindingsVersion = 30;
  final scaffoldingVersion = ffi_coinswap_ffi_uniffi_contract_version();
  if (bindingsVersion != scaffoldingVersion) {
    throw UniffiInternalError.panicked(
      "UniFFI contract version mismatch: bindings version \$bindingsVersion, scaffolding version \$scaffoldingVersion",
    );
  }
}

void _checkApiChecksums() {
  if (uniffi_coinswap_ffi_checksum_func_create_default_rpc_config() != 9423) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_func_fetch_mempool_fees() != 4168) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_func_is_wallet_encrypted() != 61073) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_func_restore_wallet_gui_app() != 34526) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_func_setup_logging() != 55650) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_backup() != 2540) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_display_offer() != 59421) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_fetch_all_makers() != 37638) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_fetch_offers() != 2851) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_get_balances() != 11304) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_get_next_external_address() !=
      21046) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_get_next_internal_addresses() !=
      24387) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_get_transactions() != 16039) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_get_wallet_name() != 51397) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_list_all_utxo_spend_info() !=
      52958) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_lock_unspendable_utxos() !=
      41246) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_prepare_coinswap() != 18341) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_recover_active_swap() !=
      57486) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_send_to_address() != 42615) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_setup_logging() != 25053) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_start_coinswap() != 42048) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_sync_and_save() != 6570) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_sync_offerbook_and_wait() !=
      52451) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_method_taker_verify_deniability() != 35266) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
  if (uniffi_coinswap_ffi_checksum_constructor_taker_init() != 10033) {
    throw UniffiInternalError.panicked("UniFFI API checksum mismatch");
  }
}

void ensureInitialized() {
  _checkApiVersion();
  _checkApiChecksums();
}

@Deprecated("Use ensureInitialized instead")
void initialize() {
  ensureInitialized();
}
