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

abstract class LiveJoinRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LiveJoinRequest._({
    required this.sessionId,
    required this.identity,
    required this.displayName,
    required this.role,
  });

  factory LiveJoinRequest({
    required String sessionId,
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
  }) = _LiveJoinRequestImpl;

  factory LiveJoinRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return LiveJoinRequest(
      sessionId: jsonSerialization['sessionId'] as String,
      identity: jsonSerialization['identity'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
    );
  }

  String sessionId;

  String identity;

  String displayName;

  _it1fawf0.UserRole role;

  /// Returns a shallow copy of this [LiveJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LiveJoinRequest copyWith({
    String? sessionId,
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LiveJoinRequest',
      'sessionId': sessionId,
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LiveJoinRequest',
      'sessionId': sessionId,
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LiveJoinRequestImpl extends LiveJoinRequest {
  _LiveJoinRequestImpl({
    required String sessionId,
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
  }) : super._(
         sessionId: sessionId,
         identity: identity,
         displayName: displayName,
         role: role,
       );

  /// Returns a shallow copy of this [LiveJoinRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LiveJoinRequest copyWith({
    String? sessionId,
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
  }) {
    return LiveJoinRequest(
      sessionId: sessionId ?? this.sessionId,
      identity: identity ?? this.identity,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
    );
  }
}
