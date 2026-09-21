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

abstract class LiveChatRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveChatRequest._({
    required this.sessionId,
    required this.authorIdentity,
    required this.authorName,
    required this.authorRole,
    required this.text,
  });

  factory LiveChatRequest({
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required _it1fawf0.UserRole authorRole,
    required String text,
  }) = _LiveChatRequestImpl;

  factory LiveChatRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveChatRequest(
      sessionId: jsonSerialization['sessionId'] as String,
      authorIdentity: jsonSerialization['authorIdentity'] as String,
      authorName: jsonSerialization['authorName'] as String,
      authorRole: _it1fawf0.UserRole.fromJson(
        (jsonSerialization['authorRole'] as String),
      ),
      text: jsonSerialization['text'] as String,
    );
  }

  String sessionId;

  String authorIdentity;

  String authorName;

  _it1fawf0.UserRole authorRole;

  String text;

  /// Returns a shallow copy of this [LiveChatRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveChatRequest copyWith({
    String? sessionId,
    String? authorIdentity,
    String? authorName,
    _it1fawf0.UserRole? authorRole,
    String? text,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveChatRequest',
      'sessionId': sessionId,
      'authorIdentity': authorIdentity,
      'authorName': authorName,
      'authorRole': authorRole.toJson(),
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveChatRequest',
      'sessionId': sessionId,
      'authorIdentity': authorIdentity,
      'authorName': authorName,
      'authorRole': authorRole.toJson(),
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveChatRequestImpl extends LiveChatRequest {
  _LiveChatRequestImpl({
    required String sessionId,
    required String authorIdentity,
    required String authorName,
    required _it1fawf0.UserRole authorRole,
    required String text,
  }) : super._(
         sessionId: sessionId,
         authorIdentity: authorIdentity,
         authorName: authorName,
         authorRole: authorRole,
         text: text,
       );

  /// Returns a shallow copy of this [LiveChatRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveChatRequest copyWith({
    String? sessionId,
    String? authorIdentity,
    String? authorName,
    _it1fawf0.UserRole? authorRole,
    String? text,
  }) {
    return LiveChatRequest(
      sessionId: sessionId ?? this.sessionId,
      authorIdentity: authorIdentity ?? this.authorIdentity,
      authorName: authorName ?? this.authorName,
      authorRole: authorRole ?? this.authorRole,
      text: text ?? this.text,
    );
  }
}
