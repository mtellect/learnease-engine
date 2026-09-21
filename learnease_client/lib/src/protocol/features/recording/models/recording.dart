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
import '../../../features/recording/models/recording_status.dart' as _ifh1pj1n;

abstract class Recording
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Recording._({
    required this.id,
    required this.sessionId,
    required this.subject,
    required this.tutorName,
    required this.status,
    this.url,
    required this.durationMinutes,
    required this.recordedAt,
    this.retentionUntil,
  });

  factory Recording({
    required String id,
    required String sessionId,
    required String subject,
    required String tutorName,
    required _ifh1pj1n.RecordingStatus status,
    String? url,
    required int durationMinutes,
    required DateTime recordedAt,
    DateTime? retentionUntil,
  }) = _RecordingImpl;

  factory Recording.fromJson(Map<String, dynamic> jsonSerialization) {
    return Recording(
      id: jsonSerialization['id'] as String,
      sessionId: jsonSerialization['sessionId'] as String,
      subject: jsonSerialization['subject'] as String,
      tutorName: jsonSerialization['tutorName'] as String,
      status: _ifh1pj1n.RecordingStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      url: jsonSerialization['url'] as String?,
      durationMinutes: jsonSerialization['durationMinutes'] as int,
      recordedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['recordedAt'],
      ),
      retentionUntil: jsonSerialization['retentionUntil'] == null
          ? null
          : _isc.DateTimeJsonExtension.fromJson(
              jsonSerialization['retentionUntil'],
            ),
    );
  }

  String id;

  String sessionId;

  String subject;

  String tutorName;

  _ifh1pj1n.RecordingStatus status;

  String? url;

  int durationMinutes;

  DateTime recordedAt;

  DateTime? retentionUntil;

  /// Returns a shallow copy of this [Recording]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Recording copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? tutorName,
    _ifh1pj1n.RecordingStatus? status,
    String? url,
    int? durationMinutes,
    DateTime? recordedAt,
    DateTime? retentionUntil,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Recording',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'tutorName': tutorName,
      'status': status.toJson(),
      if (url != null) 'url': url,
      'durationMinutes': durationMinutes,
      'recordedAt': recordedAt.toJson(),
      if (retentionUntil != null) 'retentionUntil': retentionUntil?.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Recording',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'tutorName': tutorName,
      'status': status.toJson(),
      if (url != null) 'url': url,
      'durationMinutes': durationMinutes,
      'recordedAt': recordedAt.toJson(),
      if (retentionUntil != null) 'retentionUntil': retentionUntil?.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _RecordingImpl extends Recording {
  _RecordingImpl({
    required String id,
    required String sessionId,
    required String subject,
    required String tutorName,
    required _ifh1pj1n.RecordingStatus status,
    String? url,
    required int durationMinutes,
    required DateTime recordedAt,
    DateTime? retentionUntil,
  }) : super._(
         id: id,
         sessionId: sessionId,
         subject: subject,
         tutorName: tutorName,
         status: status,
         url: url,
         durationMinutes: durationMinutes,
         recordedAt: recordedAt,
         retentionUntil: retentionUntil,
       );

  /// Returns a shallow copy of this [Recording]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Recording copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? tutorName,
    _ifh1pj1n.RecordingStatus? status,
    Object? url = _Undefined,
    int? durationMinutes,
    DateTime? recordedAt,
    Object? retentionUntil = _Undefined,
  }) {
    return Recording(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      subject: subject ?? this.subject,
      tutorName: tutorName ?? this.tutorName,
      status: status ?? this.status,
      url: url is String? ? url : this.url,
      durationMinutes: durationMinutes ?? this.durationMinutes,
      recordedAt: recordedAt ?? this.recordedAt,
      retentionUntil: retentionUntil is DateTime?
          ? retentionUntil
          : this.retentionUntil,
    );
  }
}
