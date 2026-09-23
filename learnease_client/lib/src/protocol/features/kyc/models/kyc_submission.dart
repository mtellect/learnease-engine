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
import '../../../features/auth/models/user_role.dart' as _it1fawf0;
import '../../../features/tutor_management/models/kyc_status.dart' as _i48dkpg6;

abstract class KycSubmission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  KycSubmission._({
    required this.id,
    required this.userId,
    required this.role,
    required this.documentType,
    required this.documentUrl,
    required this.selfieUrl,
    required this.status,
    this.vendorRef,
    required this.submittedAt,
    this.reviewedAt,
    this.expiresAt,
  });

  factory KycSubmission({
    required String id,
    required String userId,
    required _it1fawf0.UserRole role,
    required String documentType,
    required String documentUrl,
    required String selfieUrl,
    required _i48dkpg6.KycStatus status,
    String? vendorRef,
    required DateTime submittedAt,
    DateTime? reviewedAt,
    DateTime? expiresAt,
  }) = _KycSubmissionImpl;

  factory KycSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return KycSubmission(
      id: jsonSerialization['id'] as String,
      userId: jsonSerialization['userId'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      documentType: jsonSerialization['documentType'] as String,
      documentUrl: jsonSerialization['documentUrl'] as String,
      selfieUrl: jsonSerialization['selfieUrl'] as String,
      status: _i48dkpg6.KycStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      vendorRef: jsonSerialization['vendorRef'] as String?,
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
      reviewedAt: jsonSerialization['reviewedAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['reviewedAt'],
            ),
      expiresAt: jsonSerialization['expiresAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['expiresAt']),
    );
  }

  String id;

  String userId;

  _it1fawf0.UserRole role;

  String documentType;

  String documentUrl;

  String selfieUrl;

  _i48dkpg6.KycStatus status;

  String? vendorRef;

  DateTime submittedAt;

  DateTime? reviewedAt;

  DateTime? expiresAt;

  /// Returns a shallow copy of this [KycSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  KycSubmission copyWith({
    String? id,
    String? userId,
    _it1fawf0.UserRole? role,
    String? documentType,
    String? documentUrl,
    String? selfieUrl,
    _i48dkpg6.KycStatus? status,
    String? vendorRef,
    DateTime? submittedAt,
    DateTime? reviewedAt,
    DateTime? expiresAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'KycSubmission',
      'id': id,
      'userId': userId,
      'role': role.toJson(),
      'documentType': documentType,
      'documentUrl': documentUrl,
      'selfieUrl': selfieUrl,
      'status': status.toJson(),
      if (vendorRef != null) 'vendorRef': vendorRef,
      'submittedAt': submittedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'KycSubmission',
      'id': id,
      'userId': userId,
      'role': role.toJson(),
      'documentType': documentType,
      'documentUrl': documentUrl,
      'selfieUrl': selfieUrl,
      'status': status.toJson(),
      if (vendorRef != null) 'vendorRef': vendorRef,
      'submittedAt': submittedAt.toJson(),
      if (reviewedAt != null) 'reviewedAt': reviewedAt?.toJson(),
      if (expiresAt != null) 'expiresAt': expiresAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _KycSubmissionImpl extends KycSubmission {
  _KycSubmissionImpl({
    required String id,
    required String userId,
    required _it1fawf0.UserRole role,
    required String documentType,
    required String documentUrl,
    required String selfieUrl,
    required _i48dkpg6.KycStatus status,
    String? vendorRef,
    required DateTime submittedAt,
    DateTime? reviewedAt,
    DateTime? expiresAt,
  }) : super._(
         id: id,
         userId: userId,
         role: role,
         documentType: documentType,
         documentUrl: documentUrl,
         selfieUrl: selfieUrl,
         status: status,
         vendorRef: vendorRef,
         submittedAt: submittedAt,
         reviewedAt: reviewedAt,
         expiresAt: expiresAt,
       );

  /// Returns a shallow copy of this [KycSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  KycSubmission copyWith({
    String? id,
    String? userId,
    _it1fawf0.UserRole? role,
    String? documentType,
    String? documentUrl,
    String? selfieUrl,
    _i48dkpg6.KycStatus? status,
    Object? vendorRef = _Undefined,
    DateTime? submittedAt,
    Object? reviewedAt = _Undefined,
    Object? expiresAt = _Undefined,
  }) {
    return KycSubmission(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      role: role ?? this.role,
      documentType: documentType ?? this.documentType,
      documentUrl: documentUrl ?? this.documentUrl,
      selfieUrl: selfieUrl ?? this.selfieUrl,
      status: status ?? this.status,
      vendorRef: vendorRef is String? ? vendorRef : this.vendorRef,
      submittedAt: submittedAt ?? this.submittedAt,
      reviewedAt: reviewedAt is DateTime? ? reviewedAt : this.reviewedAt,
      expiresAt: expiresAt is DateTime? ? expiresAt : this.expiresAt,
    );
  }
}
