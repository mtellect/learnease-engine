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
import 'package:serverpod_client/serverpod_client.dart' as _isc;
import '../../../features/ledger/models/ledger_direction.dart' as _i5c0n2zu;

abstract class LedgerPosting
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerPosting._({
    required this.accountId,
    required this.direction,
    required this.amount,
  });

  factory LedgerPosting({
    required String accountId,
    required _i5c0n2zu.LedgerDirection direction,
    required double amount,
  }) = _LedgerPostingImpl;

  factory LedgerPosting.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerPosting(
      accountId: jsonSerialization['accountId'] as String,
      direction: _i5c0n2zu.LedgerDirection.fromJson(
        (jsonSerialization['direction'] as String),
      ),
      amount: (jsonSerialization['amount'] as num).toDouble(),
    );
  }

  String accountId;

  _i5c0n2zu.LedgerDirection direction;

  double amount;

  /// Returns a shallow copy of this [LedgerPosting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerPosting copyWith({
    String? accountId,
    _i5c0n2zu.LedgerDirection? direction,
    double? amount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerPosting',
      'accountId': accountId,
      'direction': direction.toJson(),
      'amount': amount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerPosting',
      'accountId': accountId,
      'direction': direction.toJson(),
      'amount': amount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LedgerPostingImpl extends LedgerPosting {
  _LedgerPostingImpl({
    required String accountId,
    required _i5c0n2zu.LedgerDirection direction,
    required double amount,
  }) : super._(
         accountId: accountId,
         direction: direction,
         amount: amount,
       );

  /// Returns a shallow copy of this [LedgerPosting]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerPosting copyWith({
    String? accountId,
    _i5c0n2zu.LedgerDirection? direction,
    double? amount,
  }) {
    return LedgerPosting(
      accountId: accountId ?? this.accountId,
      direction: direction ?? this.direction,
      amount: amount ?? this.amount,
    );
  }
}
