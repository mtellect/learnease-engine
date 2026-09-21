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

abstract class AuditLogEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AuditLogEntry._({
    required this.id,
    required this.actorIdentity,
    required this.actorRole,
    required this.action,
    this.targetType,
    this.targetId,
    this.detail,
    required this.createdAt,
  });

  factory AuditLogEntry({
    required String id,
    required String actorIdentity,
    required _it1fawf0.UserRole actorRole,
    required String action,
    String? targetType,
    String? targetId,
    String? detail,
    required DateTime createdAt,
  }) = _AuditLogEntryImpl;

  factory AuditLogEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return AuditLogEntry(
      id: jsonSerialization['id'] as String,
      actorIdentity: jsonSerialization['actorIdentity'] as String,
      actorRole: _it1fawf0.UserRole.fromJson(
        (jsonSerialization['actorRole'] as String),
      ),
      action: jsonSerialization['action'] as String,
      targetType: jsonSerialization['targetType'] as String?,
      targetId: jsonSerialization['targetId'] as String?,
      detail: jsonSerialization['detail'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  String actorIdentity;

  _it1fawf0.UserRole actorRole;

  String action;

  String? targetType;

  String? targetId;

  String? detail;

  DateTime createdAt;

  /// Returns a shallow copy of this [AuditLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AuditLogEntry copyWith({
    String? id,
    String? actorIdentity,
    _it1fawf0.UserRole? actorRole,
    String? action,
    String? targetType,
    String? targetId,
    String? detail,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AuditLogEntry',
      'id': id,
      'actorIdentity': actorIdentity,
      'actorRole': actorRole.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (detail != null) 'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AuditLogEntry',
      'id': id,
      'actorIdentity': actorIdentity,
      'actorRole': actorRole.toJson(),
      'action': action,
      if (targetType != null) 'targetType': targetType,
      if (targetId != null) 'targetId': targetId,
      if (detail != null) 'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _AuditLogEntryImpl extends AuditLogEntry {
  _AuditLogEntryImpl({
    required String id,
    required String actorIdentity,
    required _it1fawf0.UserRole actorRole,
    required String action,
    String? targetType,
    String? targetId,
    String? detail,
    required DateTime createdAt,
  }) : super._(
         id: id,
         actorIdentity: actorIdentity,
         actorRole: actorRole,
         action: action,
         targetType: targetType,
         targetId: targetId,
         detail: detail,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [AuditLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AuditLogEntry copyWith({
    String? id,
    String? actorIdentity,
    _it1fawf0.UserRole? actorRole,
    String? action,
    Object? targetType = _Undefined,
    Object? targetId = _Undefined,
    Object? detail = _Undefined,
    DateTime? createdAt,
  }) {
    return AuditLogEntry(
      id: id ?? this.id,
      actorIdentity: actorIdentity ?? this.actorIdentity,
      actorRole: actorRole ?? this.actorRole,
      action: action ?? this.action,
      targetType: targetType is String? ? targetType : this.targetType,
      targetId: targetId is String? ? targetId : this.targetId,
      detail: detail is String? ? detail : this.detail,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
