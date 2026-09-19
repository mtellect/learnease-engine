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
import '../../../features/home/models/wallet_transaction.dart' as _iope6rxa;

abstract class Wallet
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Wallet._({
    required this.balance,
    required this.recentTransactions,
  });

  factory Wallet({
    required double balance,
    required List<_iope6rxa.WalletTransaction> recentTransactions,
  }) = _WalletImpl;

  factory Wallet.fromJson(Map<String, dynamic> jsonSerialization) {
    return Wallet(
      balance: (jsonSerialization['balance'] as num).toDouble(),
      recentTransactions: _iroxbj0d.Protocol()
          .deserialize<List<_iope6rxa.WalletTransaction>>(
            jsonSerialization['recentTransactions'],
          ),
    );
  }

  double balance;

  List<_iope6rxa.WalletTransaction> recentTransactions;

  /// Returns a shallow copy of this [Wallet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Wallet copyWith({
    double? balance,
    List<_iope6rxa.WalletTransaction>? recentTransactions,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Wallet',
      'balance': balance,
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJson(),
      ),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Wallet',
      'balance': balance,
      'recentTransactions': recentTransactions.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WalletImpl extends Wallet {
  _WalletImpl({
    required double balance,
    required List<_iope6rxa.WalletTransaction> recentTransactions,
  }) : super._(
         balance: balance,
         recentTransactions: recentTransactions,
       );

  /// Returns a shallow copy of this [Wallet]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Wallet copyWith({
    double? balance,
    List<_iope6rxa.WalletTransaction>? recentTransactions,
  }) {
    return Wallet(
      balance: balance ?? this.balance,
      recentTransactions:
          recentTransactions ??
          this.recentTransactions.map((e0) => e0.copyWith()).toList(),
    );
  }
}
