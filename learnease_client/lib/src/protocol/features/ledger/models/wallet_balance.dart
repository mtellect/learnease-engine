/* AUTOMATICALLY GENERATED CODE DO NOT MODIFY */
/*   To generate run: "serverpod generate"    */

// ignore_for_file: implementation_imports
// ignore_for_file: library_private_types_in_public_api
// ignore_for_file: non_constant_identifier_names
// ignore_for_file: public_member_api_docs
// ignore_for_file: type_literal_in_constant_pattern
// ignore_for_file: use_super_parameters
// ignore_for_file: invalid_use_of_internal_member

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:learnease_client/src/protocol/protocol.dart' as _iroxbj0d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../../features/ledger/models/ledger_account.dart' as _i34rz276;

abstract class WalletBalance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WalletBalance._({
    required this.account,
    required this.balance,
  });

  factory WalletBalance({
    required _i34rz276.LedgerAccount account,
    required double balance,
  }) = _WalletBalanceImpl;

  factory WalletBalance.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalletBalance(
      account: _iroxbj0d.Protocol().deserialize<_i34rz276.LedgerAccount>(
        jsonSerialization['account'],
      ),
      balance: (jsonSerialization['balance'] as num).toDouble(),
    );
  }

  _i34rz276.LedgerAccount account;

  double balance;

  /// Returns a shallow copy of this [WalletBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WalletBalance copyWith({
    _i34rz276.LedgerAccount? account,
    double? balance,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalletBalance',
      'account': account.toJson(),
      'balance': balance,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalletBalance',
      'account': account.toJsonForProtocol(),
      'balance': balance,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WalletBalanceImpl extends WalletBalance {
  _WalletBalanceImpl({
    required _i34rz276.LedgerAccount account,
    required double balance,
  }) : super._(
         account: account,
         balance: balance,
       );

  /// Returns a shallow copy of this [WalletBalance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WalletBalance copyWith({
    _i34rz276.LedgerAccount? account,
    double? balance,
  }) {
    return WalletBalance(
      account: account ?? this.account.copyWith(),
      balance: balance ?? this.balance,
    );
  }
}
