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
import '../../../features/home/models/transaction_type.dart' as _i9akzdpi;

abstract class WalletTransaction
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WalletTransaction._({
    required this.id,
    required this.description,
    required this.amount,
    required this.type,
    required this.date,
  });

  factory WalletTransaction({
    required String id,
    required String description,
    required double amount,
    required _i9akzdpi.TransactionType type,
    required DateTime date,
  }) = _WalletTransactionImpl;

  factory WalletTransaction.fromJson(Map<String, dynamic> jsonSerialization) {
    return WalletTransaction(
      id: jsonSerialization['id'] as String,
      description: jsonSerialization['description'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      type: _i9akzdpi.TransactionType.fromJson(
        (jsonSerialization['type'] as String),
      ),
      date: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['date']),
    );
  }

  String id;

  String description;

  double amount;

  _i9akzdpi.TransactionType type;

  DateTime date;

  /// Returns a shallow copy of this [WalletTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WalletTransaction copyWith({
    String? id,
    String? description,
    double? amount,
    _i9akzdpi.TransactionType? type,
    DateTime? date,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WalletTransaction',
      'id': id,
      'description': description,
      'amount': amount,
      'type': type.toJson(),
      'date': date.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WalletTransaction',
      'id': id,
      'description': description,
      'amount': amount,
      'type': type.toJson(),
      'date': date.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WalletTransactionImpl extends WalletTransaction {
  _WalletTransactionImpl({
    required String id,
    required String description,
    required double amount,
    required _i9akzdpi.TransactionType type,
    required DateTime date,
  }) : super._(
         id: id,
         description: description,
         amount: amount,
         type: type,
         date: date,
       );

  /// Returns a shallow copy of this [WalletTransaction]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WalletTransaction copyWith({
    String? id,
    String? description,
    double? amount,
    _i9akzdpi.TransactionType? type,
    DateTime? date,
  }) {
    return WalletTransaction(
      id: id ?? this.id,
      description: description ?? this.description,
      amount: amount ?? this.amount,
      type: type ?? this.type,
      date: date ?? this.date,
    );
  }
}
