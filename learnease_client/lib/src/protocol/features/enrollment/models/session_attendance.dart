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
import '../../../features/enrollment/models/attendance_status.dart'
    as _ijq7gzzx;

abstract class SessionAttendance
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SessionAttendance._({
    required this.sessionId,
    required this.studentId,
    required this.status,
    this.joinAt,
    this.leaveAt,
  });

  factory SessionAttendance({
    required String sessionId,
    required String studentId,
    required _ijq7gzzx.AttendanceStatus status,
    DateTime? joinAt,
    DateTime? leaveAt,
  }) = _SessionAttendanceImpl;

  factory SessionAttendance.fromJson(Map<String, dynamic> jsonSerialization) {
    return SessionAttendance(
      sessionId: jsonSerialization['sessionId'] as String,
      studentId: jsonSerialization['studentId'] as String,
      status: _ijq7gzzx.AttendanceStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      joinAt: jsonSerialization['joinAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['joinAt']),
      leaveAt: jsonSerialization['leaveAt'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(jsonSerialization['leaveAt']),
    );
  }

  String sessionId;

  String studentId;

  _ijq7gzzx.AttendanceStatus status;

  DateTime? joinAt;

  DateTime? leaveAt;

  /// Returns a shallow copy of this [SessionAttendance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SessionAttendance copyWith({
    String? sessionId,
    String? studentId,
    _ijq7gzzx.AttendanceStatus? status,
    DateTime? joinAt,
    DateTime? leaveAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SessionAttendance',
      'sessionId': sessionId,
      'studentId': studentId,
      'status': status.toJson(),
      if (joinAt != null) 'joinAt': joinAt?.toJson(),
      if (leaveAt != null) 'leaveAt': leaveAt?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SessionAttendance',
      'sessionId': sessionId,
      'studentId': studentId,
      'status': status.toJson(),
      if (joinAt != null) 'joinAt': joinAt?.toJson(),
      if (leaveAt != null) 'leaveAt': leaveAt?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _SessionAttendanceImpl extends SessionAttendance {
  _SessionAttendanceImpl({
    required String sessionId,
    required String studentId,
    required _ijq7gzzx.AttendanceStatus status,
    DateTime? joinAt,
    DateTime? leaveAt,
  }) : super._(
         sessionId: sessionId,
         studentId: studentId,
         status: status,
         joinAt: joinAt,
         leaveAt: leaveAt,
       );

  /// Returns a shallow copy of this [SessionAttendance]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SessionAttendance copyWith({
    String? sessionId,
    String? studentId,
    _ijq7gzzx.AttendanceStatus? status,
    Object? joinAt = _Undefined,
    Object? leaveAt = _Undefined,
  }) {
    return SessionAttendance(
      sessionId: sessionId ?? this.sessionId,
      studentId: studentId ?? this.studentId,
      status: status ?? this.status,
      joinAt: joinAt is DateTime? ? joinAt : this.joinAt,
      leaveAt: leaveAt is DateTime? ? leaveAt : this.leaveAt,
    );
  }
}
