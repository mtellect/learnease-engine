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
import '../../../features/tutor_management/models/application_status.dart'
    as _ii81ow1g;
import '../../../features/tutor_management/models/kyc_status.dart' as _i48dkpg6;

abstract class TutorApplication
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorApplication._({
    required this.id,
    required this.fullName,
    required this.email,
    required this.phone,
    required this.subjectCodes,
    required this.kycStatus,
    required this.status,
    required this.demoEligible,
    required this.submittedAt,
  });

  factory TutorApplication({
    required String id,
    required String fullName,
    required String email,
    required String phone,
    required List<String> subjectCodes,
    required _i48dkpg6.KycStatus kycStatus,
    required _ii81ow1g.ApplicationStatus status,
    required bool demoEligible,
    required DateTime submittedAt,
  }) = _TutorApplicationImpl;

  factory TutorApplication.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorApplication(
      id: jsonSerialization['id'] as String,
      fullName: jsonSerialization['fullName'] as String,
      email: jsonSerialization['email'] as String,
      phone: jsonSerialization['phone'] as String,
      subjectCodes: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['subjectCodes'],
      ),
      kycStatus: _i48dkpg6.KycStatus.fromJson(
        (jsonSerialization['kycStatus'] as String),
      ),
      status: _ii81ow1g.ApplicationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      demoEligible: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['demoEligible'],
      ),
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
    );
  }

  String id;

  String fullName;

  String email;

  String phone;

  List<String> subjectCodes;

  _i48dkpg6.KycStatus kycStatus;

  _ii81ow1g.ApplicationStatus status;

  bool demoEligible;

  DateTime submittedAt;

  /// Returns a shallow copy of this [TutorApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorApplication copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    List<String>? subjectCodes,
    _i48dkpg6.KycStatus? kycStatus,
    _ii81ow1g.ApplicationStatus? status,
    bool? demoEligible,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorApplication',
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'subjectCodes': subjectCodes.toJson(),
      'kycStatus': kycStatus.toJson(),
      'status': status.toJson(),
      'demoEligible': demoEligible,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorApplication',
      'id': id,
      'fullName': fullName,
      'email': email,
      'phone': phone,
      'subjectCodes': subjectCodes.toJson(),
      'kycStatus': kycStatus.toJson(),
      'status': status.toJson(),
      'demoEligible': demoEligible,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorApplicationImpl extends TutorApplication {
  _TutorApplicationImpl({
    required String id,
    required String fullName,
    required String email,
    required String phone,
    required List<String> subjectCodes,
    required _i48dkpg6.KycStatus kycStatus,
    required _ii81ow1g.ApplicationStatus status,
    required bool demoEligible,
    required DateTime submittedAt,
  }) : super._(
         id: id,
         fullName: fullName,
         email: email,
         phone: phone,
         subjectCodes: subjectCodes,
         kycStatus: kycStatus,
         status: status,
         demoEligible: demoEligible,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [TutorApplication]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorApplication copyWith({
    String? id,
    String? fullName,
    String? email,
    String? phone,
    List<String>? subjectCodes,
    _i48dkpg6.KycStatus? kycStatus,
    _ii81ow1g.ApplicationStatus? status,
    bool? demoEligible,
    DateTime? submittedAt,
  }) {
    return TutorApplication(
      id: id ?? this.id,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      phone: phone ?? this.phone,
      subjectCodes: subjectCodes ?? this.subjectCodes.map((e0) => e0).toList(),
      kycStatus: kycStatus ?? this.kycStatus,
      status: status ?? this.status,
      demoEligible: demoEligible ?? this.demoEligible,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
