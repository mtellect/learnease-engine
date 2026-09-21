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
import '../../../features/admin/models/user_status.dart' as _i3xfqtm8;
import '../../../features/auth/models/user_role.dart' as _it1fawf0;

abstract class ManagedUser
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ManagedUser._({
    required this.identity,
    required this.displayName,
    required this.role,
    required this.status,
    this.agentId,
    required this.createdAt,
  });

  factory ManagedUser({
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
    required _i3xfqtm8.UserStatus status,
    String? agentId,
    required DateTime createdAt,
  }) = _ManagedUserImpl;

  factory ManagedUser.fromJson(Map<String, dynamic> jsonSerialization) {
    return ManagedUser(
      identity: jsonSerialization['identity'] as String,
      displayName: jsonSerialization['displayName'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      status: _i3xfqtm8.UserStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      agentId: jsonSerialization['agentId'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String identity;

  String displayName;

  _it1fawf0.UserRole role;

  _i3xfqtm8.UserStatus status;

  String? agentId;

  DateTime createdAt;

  /// Returns a shallow copy of this [ManagedUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ManagedUser copyWith({
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
    _i3xfqtm8.UserStatus? status,
    String? agentId,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ManagedUser',
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
      'status': status.toJson(),
      if (agentId != null) 'agentId': agentId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ManagedUser',
      'identity': identity,
      'displayName': displayName,
      'role': role.toJson(),
      'status': status.toJson(),
      if (agentId != null) 'agentId': agentId,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ManagedUserImpl extends ManagedUser {
  _ManagedUserImpl({
    required String identity,
    required String displayName,
    required _it1fawf0.UserRole role,
    required _i3xfqtm8.UserStatus status,
    String? agentId,
    required DateTime createdAt,
  }) : super._(
         identity: identity,
         displayName: displayName,
         role: role,
         status: status,
         agentId: agentId,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [ManagedUser]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ManagedUser copyWith({
    String? identity,
    String? displayName,
    _it1fawf0.UserRole? role,
    _i3xfqtm8.UserStatus? status,
    Object? agentId = _Undefined,
    DateTime? createdAt,
  }) {
    return ManagedUser(
      identity: identity ?? this.identity,
      displayName: displayName ?? this.displayName,
      role: role ?? this.role,
      status: status ?? this.status,
      agentId: agentId is String? ? agentId : this.agentId,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
