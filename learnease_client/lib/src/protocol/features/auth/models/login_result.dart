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

abstract class LoginResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LoginResult._({
    required this.userId,
    required this.displayName,
    required this.role,
    required this.token,
  });

  factory LoginResult({
    required String userId,
    required String displayName,
    required _it1fawf0.UserRole role,
    required String token,
  }) = _LoginResultImpl;

  factory LoginResult.fromJson(Map<String, dynamic> jsonSerialization) {
    return LoginResult(
      userId: jsonSerialization['userId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      token: jsonSerialization['token'] as String,
    );
  }

  String userId;

  String displayName;

  _it1fawf0.UserRole role;

  String token;

  /// Returns a shallow copy of this [LoginResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LoginResult copyWith({
    String? userId,
    String? displayName,
    _it1fawf0.UserRole? role,
    String? token,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LoginResult',
      'userId': userId,
      'displayName': displayName,
      'role': role.toJson(),
      'token': token,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LoginResult',
      'userId': userId,
      'displayName': displayName,
      'role': role.toJson(),
      'token': token,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _LoginResultImpl extends LoginResult {
  _LoginResultImpl({
    required String userId,
    required String displayName,
    required _it1fawf0.UserRole role,
    required String token,
  }) : super._(
         userId: userId,
         displayName: displayName,
         role: role,
         token: token,
       );

  /// Returns a shallow copy of this [LoginResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LoginResult copyWith({
    String? userId,
    String? displayName,
    _it1fawf0.UserRole? role,
    String? token,
  }) {
    return LoginResult(
      userId: userId ?? this.userId,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      token: token ?? this.token,
    );
  }
}
