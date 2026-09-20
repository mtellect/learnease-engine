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
import '../../../features/tutor_management/models/withdrawal_status.dart'
    as _i8z7smr8;

abstract class WithdrawalResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  WithdrawalResult._({
    required this.id,
    required this.amount,
    required this.status,
    required this.message,
  });

  factory WithdrawalResult({
    required String id,
    required double amount,
    required _i8z7smr8.WithdrawalStatus status,
    required String message,
  }) = _WithdrawalResultImpl;

  factory WithdrawalResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return WithdrawalResult(
      id: jsonSerialization['id'] as String,
      amount: (jsonSerialization['amount'] as num).toDouble(),
      status: _i8z7smr8.WithdrawalStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      message: jsonSerialization['message'] as String,
    );
  }

  String id;

  double amount;

  _i8z7smr8.WithdrawalStatus status;

  String message;

  /// Returns a shallow copy of this [WithdrawalResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  WithdrawalResult copyWith({
    String? id,
    double? amount,
    _i8z7smr8.WithdrawalStatus? status,
    String? message,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'WithdrawalResult',
      'id': id,
      'amount': amount,
      'status': status.toJson(),
      'message': message,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'WithdrawalResult',
      'id': id,
      'amount': amount,
      'status': status.toJson(),
      'message': message,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _WithdrawalResultImpl extends WithdrawalResult {
  _WithdrawalResultImpl({
    required String id,
    required double amount,
    required _i8z7smr8.WithdrawalStatus status,
    required String message,
  }) : super._(
         id: id,
         amount: amount,
         status: status,
         message: message,
       );

  /// Returns a shallow copy of this [WithdrawalResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  WithdrawalResult copyWith({
    String? id,
    double? amount,
    _i8z7smr8.WithdrawalStatus? status,
    String? message,
  }) {
    return WithdrawalResult(
      id: id ?? this.id,
      amount: amount ?? this.amount,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }
}
