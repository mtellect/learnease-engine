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
import '../../../features/home/models/session_status.dart' as _iyta05rg;

abstract class ClassSession
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ClassSession._({
    required this.id,
    required this.subject,
    required this.tutorName,
    required this.studentName,
    required this.scheduledAt,
    required this.durationMinutes,
    required this.status,
    this.recordingUrl,
  });

  factory ClassSession({
    required String id,
    required String subject,
    required String tutorName,
    required String studentName,
    required DateTime scheduledAt,
    required int durationMinutes,
    required _iyta05rg.SessionStatus status,
    String? recordingUrl,
  }) = _ClassSessionImpl;

  factory ClassSession.fromJson(Map<String, dynamic> jsonSerialization) {
    return ClassSession(
      id: jsonSerialization['id'] as String,
      subject: jsonSerialization['subject'] as String,
      tutorName: jsonSerialization['tutorName'] as String,
      studentName: jsonSerialization['studentName'] as String,
      scheduledAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['scheduledAt'],
      ),
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      status: _iyta05rg.SessionStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      recordingUrl: jsonSerialization['recordingUrl'] as String?,
    );
  }

  String id;

  String subject;

  String tutorName;

  String studentName;

  DateTime scheduledAt;

  int durationMinutes;

  _iyta05rg.SessionStatus status;

  String? recordingUrl;

  /// Returns a shallow copy of this [ClassSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ClassSession copyWith({
    String? id,
    String? subject,
    String? tutorName,
    String? studentName,
    DateTime? scheduledAt,
    int? durationMinutes,
    _iyta05rg.SessionStatus? status,
    String? recordingUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ClassSession',
      'id': id,
      'subject': subject,
      'tutorName': tutorName,
      'studentName': studentName,
      'scheduledAt': scheduledAt.toJson(),
      'durationMinutes': durationMinutes,
      'status': status.toJson(),
      if (recordingUrl != null) 'recordingUrl': recordingUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ClassSession',
      'id': id,
      'subject': subject,
      'tutorName': tutorName,
      'studentName': studentName,
      'scheduledAt': scheduledAt.toJson(),
      'durationMinutes': durationMinutes,
      'status': status.toJson(),
      if (recordingUrl != null) 'recordingUrl': recordingUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ClassSessionImpl extends ClassSession {
  _ClassSessionImpl({
    required String id,
    required String subject,
    required String tutorName,
    required String studentName,
    required DateTime scheduledAt,
    required int durationMinutes,
    required _iyta05rg.SessionStatus status,
    String? recordingUrl,
  }) : super._(
         id: id,
         subject: subject,
         tutorName: tutorName,
         studentName: studentName,
         scheduledAt: scheduledAt,
         durationMinutes: durationMinutes,
         status: status,
         recordingUrl: recordingUrl,
       );

  /// Returns a shallow copy of this [ClassSession]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ClassSession copyWith({
    String? id,
    String? subject,
    String? tutorName,
    String? studentName,
    DateTime? scheduledAt,
    int? durationMinutes,
    _iyta05rg.SessionStatus? status,
    Object? recordingUrl = _Undefined,
  }) {
    return ClassSession(
      id: id ?? this.id,
      subject: subject ?? this.subject,
      tutorName: tutorName ?? this.tutorName,
      studentName: studentName ?? this.studentName,
      scheduledAt: scheduledAt ?? this.scheduledAt,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      status: status ?? this.status,
      recordingUrl: recordingUrl is String? ? recordingUrl : this.recordingUrl,
    );
  }
}
