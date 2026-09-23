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

abstract class BankDetails
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  BankDetails._({
    required this.id,
    required this.userId,
    required this.bankName,
    required this.accountNumber,
    required this.holderName,
    required this.holderNameMatchesId,
    required this.submittedAt,
    this.verifiedAt,
  });

  factory BankDetails({
    required String id,
    required String userId,
    required String bankName,
    required String accountNumber,
    required String holderName,
    required bool holderNameMatchesId,
    required DateTime submittedAt,
    DateTime? verifiedAt,
  }) = _BankDetailsImpl;

  factory BankDetails.fromJson(Map<String, dynamic> jsonSerialization) {
    return BankDetails(
      id: jsonSerialization['id'] as String,
      userId: jsonSerialization['userId'] as String,
      bankName: jsonSerialization['bankName'] as String,
      accountNumber: jsonSerialization['accountNumber'] as String,
      holderName: jsonSerialization['holderName'] as String,
      holderNameMatchesId: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['holderNameMatchesId'],
      ),
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      verifiedAt: jsonSerialization['verifiedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['verifiedAt'],
            ),
    );
  }

  String id;

  String userId;

  String bankName;

  String accountNumber;

  String holderName;

  bool holderNameMatchesId;

  DateTime submittedAt;

  DateTime? verifiedAt;

  /// Returns a shallow copy of this [BankDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  BankDetails copyWith({
    String? id,
    String? userId,
    String? bankName,
    String? accountNumber,
    String? holderName,
    bool? holderNameMatchesId,
    DateTime? submittedAt,
    DateTime? verifiedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'BankDetails',
      'id': id,
      'userId': userId,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'holderName': holderName,
      'holderNameMatchesId': holderNameMatchesId,
      'submittedAt': submittedAt.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'BankDetails',
      'id': id,
      'userId': userId,
      'bankName': bankName,
      'accountNumber': accountNumber,
      'holderName': holderName,
      'holderNameMatchesId': holderNameMatchesId,
      'submittedAt': submittedAt.toJson(),
      if (verifiedAt != null) 'verifiedAt': verifiedAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _BankDetailsImpl extends BankDetails {
  _BankDetailsImpl({
    required String id,
    required String userId,
    required String bankName,
    required String accountNumber,
    required String holderName,
    required bool holderNameMatchesId,
    required DateTime submittedAt,
    DateTime? verifiedAt,
  }) : super._(
         id: id,
         userId: userId,
         bankName: bankName,
         accountNumber: accountNumber,
         holderName: holderName,
         holderNameMatchesId: holderNameMatchesId,
         submittedAt: submittedAt,
         verifiedAt: verifiedAt,
       );

  /// Returns a shallow copy of this [BankDetails]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  BankDetails copyWith({
    String? id,
    String? userId,
    String? bankName,
    String? accountNumber,
    String? holderName,
    bool? holderNameMatchesId,
    DateTime? submittedAt,
    Object? verifiedAt = _Undefined,
  }) {
    return BankDetails(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      bankName: bankName ?? this.bankName,
      accountNumber: accountNumber ?? this.accountNumber,
      holderName: holderName ?? this.holderName,
      holderNameMatchesId: holderNameMatchesId ?? this.holderNameMatchesId,
      submittedAt: submittedAt ?? this.submittedAt,
      verifiedAt: verifiedAt is DateTime? ? verifiedAt : this.verifiedAt,
    );
  }
}
