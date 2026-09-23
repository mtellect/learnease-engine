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

abstract class UserProfile
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  UserProfile._({
    required this.userId,
    required this.displayName,
    required this.email,
    required this.role,
    this.token,
  });

  factory UserProfile({
    required String userId,
    required String displayName,
    required String email,
    required _it1fawf0.UserRole role,
    String? token,
  }) = _UserProfileImpl;

  factory UserProfile.fromJson(Map<String, dynamic> jsonSerialization) {
    return UserProfile(
      userId: jsonSerialization['userId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      email: jsonSerialization['email'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      token: jsonSerialization['token'] as String?,
    );
  }

  String userId;

  String displayName;

  String email;

  _it1fawf0.UserRole role;

  String? token;

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  UserProfile copyWith({
    String? userId,
    String? displayName,
    String? email,
    _it1fawf0.UserRole? role,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'UserProfile',
      'userId': userId,
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      if (token != null) 'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'UserProfile',
      'userId': userId,
      'displayName': displayName,
      'email': email,
      'role': role.toJson(),
      if (token != null) 'token': token,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _UserProfileImpl extends UserProfile {
  _UserProfileImpl({
    required String userId,
    required String displayName,
    required String email,
    required _it1fawf0.UserRole role,
    String? token,
  }) : super._(
         userId: userId,
         displayName: displayName,
         email: email,
         role: role,
         token: token,
       );

  /// Returns a shallow copy of this [UserProfile]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  UserProfile copyWith({
    String? userId,
    String? displayName,
    String? email,
    _it1fawf0.UserRole? role,
    Object? token = _Undefined,
  }) {
    return UserProfile(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      email: email ?? this.email,
      role: role ?? this.role,
      token: token is String? ? token : this.token,
    );
  }
}
