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
import '../../../features/notification/models/notification_channel.dart'
    as _id782nc0;
import '../../../features/notification/models/notification_status.dart'
    as _idnt6xp1;

abstract class NotificationLogEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationLogEntry._({
    required this.id,
    required this.event,
    required this.recipientIdentity,
    required this.channel,
    required this.status,
    required this.title,
    required this.body,
    this.detail,
    required this.createdAt,
  });

  factory NotificationLogEntry({
    required String id,
    required String event,
    required String recipientIdentity,
    required _id782nc0.NotificationChannel channel,
    required _idnt6xp1.NotificationStatus status,
    required String title,
    required String body,
    String? detail,
    required DateTime createdAt,
  }) = _NotificationLogEntryImpl;

  factory NotificationLogEntry.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationLogEntry(
      id: jsonSerialization['id'] as String,
      event: jsonSerialization['event'] as String,
      recipientIdentity: jsonSerialization['recipientIdentity'] as String,
      channel: _id782nc0.NotificationChannel.fromJson(
        (jsonSerialization['channel'] as String),
      ),
      status: _idnt6xp1.NotificationStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      title: jsonSerialization['title'] as String,
      body: jsonSerialization['body'] as String,
      detail: jsonSerialization['detail'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  String event;

  String recipientIdentity;

  _id782nc0.NotificationChannel channel;

  _idnt6xp1.NotificationStatus status;

  String title;

  String body;

  String? detail;

  DateTime createdAt;

  /// Returns a shallow copy of this [NotificationLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationLogEntry copyWith({
    String? id,
    String? event,
    String? recipientIdentity,
    _id782nc0.NotificationChannel? channel,
    _idnt6xp1.NotificationStatus? status,
    String? title,
    String? body,
    String? detail,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationLogEntry',
      'id': id,
      'event': event,
      'recipientIdentity': recipientIdentity,
      'channel': channel.toJson(),
      'status': status.toJson(),
      'title': title,
      'body': body,
      if (detail != null) 'detail': detail,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationLogEntry',
      'id': id,
      'event': event,
      'recipientIdentity': recipientIdentity,
      'channel': channel.toJson(),
      'status': status.toJson(),
      'title': title,
      'body': body,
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

class _NotificationLogEntryImpl extends NotificationLogEntry {
  _NotificationLogEntryImpl({
    required String id,
    required String event,
    required String recipientIdentity,
    required _id782nc0.NotificationChannel channel,
    required _idnt6xp1.NotificationStatus status,
    required String title,
    required String body,
    String? detail,
    required DateTime createdAt,
  }) : super._(
         id: id,
         event: event,
         recipientIdentity: recipientIdentity,
         channel: channel,
         status: status,
         title: title,
         body: body,
         detail: detail,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [NotificationLogEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationLogEntry copyWith({
    String? id,
    String? event,
    String? recipientIdentity,
    _id782nc0.NotificationChannel? channel,
    _idnt6xp1.NotificationStatus? status,
    String? title,
    String? body,
    Object? detail = _Undefined,
    DateTime? createdAt,
  }) {
    return NotificationLogEntry(
      id: id ?? this.id,
      event: event ?? this.event,
      recipientIdentity: recipientIdentity ?? this.recipientIdentity,
      channel: channel ?? this.channel,
      status: status ?? this.status,
      title: title ?? this.title,
      body: body ?? this.body,
      detail: detail is String? ? detail : this.detail,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
