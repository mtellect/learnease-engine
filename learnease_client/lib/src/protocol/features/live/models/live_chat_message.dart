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

abstract class LiveChatMessage
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveChatMessage._({
    required this.id,
    required this.sessionId,
    required this.authorIdentity,
    required this.authorName,
    required this.authorRole,
    required this.text,
    required this.sentAt,
    required this.isSystem,
  });

  factory LiveChatMessage({
    required String id,
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required _it1fawf0.UserRole authorRole,
    required String text,
    required DateTime sentAt,
    required bool isSystem,
  }) = _LiveChatMessageImpl;

  factory LiveChatMessage.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveChatMessage(
      id: jsonSerialization['id'] as String,
      sessionId: jsonSerialization['sessionId'] as String,
      authorIdentity: jsonSerialization['authorIdentity'] as String,
      authorName: jsonSerialization['authorName'] as String,
      authorRole: _it1fawf0.UserRole.fromJson(
        (jsonSerialization['authorRole'] as String),
      ),
      text: jsonSerialization['text'] as String,
      sentAt: _isc.DateTimeJsonExtension.fromJson(jsonSerialization['sentAt']),
      isSystem: _isc.BoolJsonExtension.fromJson(jsonSerialization['isSystem']),
    );
  }

  String id;

  String sessionId;

  String authorIdentity;

  String authorName;

  _it1fawf0.UserRole authorRole;

  String text;

  DateTime sentAt;

  bool isSystem;

  /// Returns a shallow copy of this [LiveChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveChatMessage copyWith({
    String? id,
    String? sessionId,
    String? authorIdentity,
    String? authorName,
    _it1fawf0.UserRole? authorRole,
    String? text,
    DateTime? sentAt,
    bool? isSystem,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveChatMessage',
      'id': id,
      'sessionId': sessionId,
      'authorIdentity': authorIdentity,
      'authorName': authorName,
      'authorRole': authorRole.toJson(),
      'text': text,
      'sentAt': sentAt.toJson(),
      'isSystem': isSystem,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveChatMessage',
      'id': id,
      'sessionId': sessionId,
      'authorIdentity': authorIdentity,
      'authorName': authorName,
      'authorRole': authorRole.toJson(),
      'text': text,
      'sentAt': sentAt.toJson(),
      'isSystem': isSystem,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveChatMessageImpl extends LiveChatMessage {
  _LiveChatMessageImpl({
    required String id,
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required _it1fawf0.UserRole authorRole,
    required String text,
    required DateTime sentAt,
    required bool isSystem,
  }) : super._(
         id: id,
         sessionId: sessionId,
         authorIdentity: authorIdentity,
         authorName: authorName,
         authorRole: authorRole,
         text: text,
         sentAt: sentAt,
         isSystem: isSystem,
       );

  /// Returns a shallow copy of this [LiveChatMessage]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveChatMessage copyWith({
    String? id,
    String? sessionId,
    String? authorIdentity,
    String? authorName,
    _it1fawf0.UserRole? authorRole,
    String? text,
    DateTime? sentAt,
    bool? isSystem,
  }) {
    return LiveChatMessage(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      authorIdentity: authorIdentity ?? this.authorIdentity,
      authorName: authorName ?? this.authorName,
      authorRole: authorRole ?? this.authorRole,
      text: text ?? this.text,
      sentAt: sentAt ?? this.sentAt,
      isSystem: isSystem ?? this.isSystem,
    );
  }
}
