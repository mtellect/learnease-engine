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
import '../../../features/home/models/take_home_type.dart' as _iddld2t8;

abstract class TakeHomeAssignRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHomeAssignRequest._({
    required this.sessionId,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.type,
  });

  factory TakeHomeAssignRequest({
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required _iddld2t8.TakeHomeType type,
  }) = _TakeHomeAssignRequestImpl;

  factory TakeHomeAssignRequest.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TakeHomeAssignRequest(
      sessionId: jsonSerialization['sessionId'] as String,
      subject: jsonSerialization['subject'] as String,
      title: jsonSerialization['title'] as String,
      description: jsonSerialization['description'] as String,
      dueDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['dueDate'],
      ),
      type: _iddld2t8.TakeHomeType.fromJson(
        (jsonSerialization['type'] as String),
      ),
    );
  }

  String sessionId;

  String subject;

  String title;

  String description;

  DateTime dueDate;

  _iddld2t8.TakeHomeType type;

  /// Returns a shallow copy of this [TakeHomeAssignRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHomeAssignRequest copyWith({
    String? sessionId,
    String? subject,
    String? title,
    String? description,
    DateTime? dueDate,
    _iddld2t8.TakeHomeType? type,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHomeAssignRequest',
      'sessionId': sessionId,
      'subject': subject,
      'title': title,
      'description': description,
      'dueDate': dueDate.toJson(),
      'type': type.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHomeAssignRequest',
      'sessionId': sessionId,
      'subject': subject,
      'title': title,
      'description': description,
      'dueDate': dueDate.toJson(),
      'type': type.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TakeHomeAssignRequestImpl extends TakeHomeAssignRequest {
  _TakeHomeAssignRequestImpl({
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required _iddld2t8.TakeHomeType type,
  }) : super._(
         sessionId: sessionId,
         subject: subject,
         title: title,
         description: description,
         dueDate: dueDate,
         type: type,
       );

  /// Returns a shallow copy of this [TakeHomeAssignRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHomeAssignRequest copyWith({
    String? sessionId,
    String? subject,
    String? title,
    String? description,
    DateTime? dueDate,
    _iddld2t8.TakeHomeType? type,
  }) {
    return TakeHomeAssignRequest(
      sessionId: sessionId ?? this.sessionId,
      subject: subject ?? this.subject,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      type: type ?? this.type,
    );
  }
}
