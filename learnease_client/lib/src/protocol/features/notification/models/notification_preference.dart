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

abstract class NotificationPreference
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  NotificationPreference._({
    required this.identity,
    required this.pushReminders,
    required this.pushMessages,
    required this.pushHomework,
    required this.emailDigest,
    required this.emailPayments,
    required this.emailMarketing,
  });

  factory NotificationPreference({
    required String identity,
    required bool pushReminders,
    required bool pushMessages,
    required bool pushHomework,
    required bool emailDigest,
    required bool emailPayments,
    required bool emailMarketing,
  }) = _NotificationPreferenceImpl;

  factory NotificationPreference.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return NotificationPreference(
      identity: jsonSerialization['identity'] as String,
      pushReminders: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['pushReminders'],
      ),
      pushMessages: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['pushMessages'],
      ),
      pushHomework: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['pushHomework'],
      ),
      emailDigest: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['emailDigest'],
      ),
      emailPayments: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['emailPayments'],
      ),
      emailMarketing: _isc.BoolJsonExtension.fromJson(
        jsonSerialization['emailMarketing'],
      ),
    );
  }

  String identity;

  bool pushReminders;

  bool pushMessages;

  bool pushHomework;

  bool emailDigest;

  bool emailPayments;

  bool emailMarketing;

  /// Returns a shallow copy of this [NotificationPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  NotificationPreference copyWith({
    String? identity,
    bool? pushReminders,
    bool? pushMessages,
    bool? pushHomework,
    bool? emailDigest,
    bool? emailPayments,
    bool? emailMarketing,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'NotificationPreference',
      'identity': identity,
      'pushReminders': pushReminders,
      'pushMessages': pushMessages,
      'pushHomework': pushHomework,
      'emailDigest': emailDigest,
      'emailPayments': emailPayments,
      'emailMarketing': emailMarketing,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'NotificationPreference',
      'identity': identity,
      'pushReminders': pushReminders,
      'pushMessages': pushMessages,
      'pushHomework': pushHomework,
      'emailDigest': emailDigest,
      'emailPayments': emailPayments,
      'emailMarketing': emailMarketing,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _NotificationPreferenceImpl extends NotificationPreference {
  _NotificationPreferenceImpl({
    required String identity,
    required bool pushReminders,
    required bool pushMessages,
    required bool pushHomework,
    required bool emailDigest,
    required bool emailPayments,
    required bool emailMarketing,
  }) : super._(
         identity: identity,
         pushReminders: pushReminders,
         pushMessages: pushMessages,
         pushHomework: pushHomework,
         emailDigest: emailDigest,
         emailPayments: emailPayments,
         emailMarketing: emailMarketing,
       );

  /// Returns a shallow copy of this [NotificationPreference]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  NotificationPreference copyWith({
    String? identity,
    bool? pushReminders,
    bool? pushMessages,
    bool? pushHomework,
    bool? emailDigest,
    bool? emailPayments,
    bool? emailMarketing,
  }) {
    return NotificationPreference(
      identity: identity ?? this.identity,
      pushReminders: pushReminders ?? this.pushReminders,
      pushMessages: pushMessages ?? this.pushMessages,
      pushHomework: pushHomework ?? this.pushHomework,
      emailDigest: emailDigest ?? this.emailDigest,
      emailPayments: emailPayments ?? this.emailPayments,
      emailMarketing: emailMarketing ?? this.emailMarketing,
    );
  }
}
