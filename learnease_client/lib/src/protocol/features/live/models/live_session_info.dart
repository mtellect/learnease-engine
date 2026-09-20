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

abstract class LiveSessionInfo
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveSessionInfo._({
    required this.sessionId,
    required this.roomName,
    required this.subject,
    required this.topic,
    required this.status,
    required this.recordingEnabled,
  });

  factory LiveSessionInfo({
    required String sessionId,
    required String roomName,
    required String subject,
    required String topic,
    required String status,
    required bool recordingEnabled,
  }) = _LiveSessionInfoImpl;

  factory LiveSessionInfo.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveSessionInfo(
      sessionId: jsonSerialization['sessionId'] as String,
      roomName: jsonSerialization['roomName'] as String,
      subject: jsonSerialization['subject'] as String,
      topic: jsonSerialization['topic'] as String,
      status: jsonSerialization['status'] as String,
      recordingEnabled: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['recordingEnabled'],
      ),
    );
  }

  String sessionId;

  String roomName;

  String subject;

  String topic;

  String status;

  bool recordingEnabled;

  /// Returns a shallow copy of this [LiveSessionInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveSessionInfo copyWith({
    String? sessionId,
    String? roomName,
    String? subject,
    String? topic,
    String? status,
    bool? recordingEnabled,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveSessionInfo',
      'sessionId': sessionId,
      'roomName': roomName,
      'subject': subject,
      'topic': topic,
      'status': status,
      'recordingEnabled': recordingEnabled,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveSessionInfo',
      'sessionId': sessionId,
      'roomName': roomName,
      'subject': subject,
      'topic': topic,
      'status': status,
      'recordingEnabled': recordingEnabled,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveSessionInfoImpl extends LiveSessionInfo {
  _LiveSessionInfoImpl({
    required String sessionId,
    required String roomName,
    required String subject,
    required String topic,
    required String status,
    required bool recordingEnabled,
  }) : super._(
         sessionId: sessionId,
         roomName: roomName,
         subject: subject,
         topic: topic,
         status: status,
         recordingEnabled: recordingEnabled,
       );

  /// Returns a shallow copy of this [LiveSessionInfo]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveSessionInfo copyWith({
    String? sessionId,
    String? roomName,
    String? subject,
    String? topic,
    String? status,
    bool? recordingEnabled,
  }) {
    return LiveSessionInfo(
      sessionId: sessionId ?? this.sessionId,
      roomName: roomName ?? this.roomName,
      subject: subject ?? this.subject,
      topic: topic ?? this.topic,
      status: status ?? this.status,
      recordingEnabled: recordingEnabled ?? this.recordingEnabled,
    );
  }
}
