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
import '../../../features/home/models/take_home_status.dart' as _irlro457;
import '../../../features/home/models/take_home_type.dart' as _iddld2t8;

abstract class TakeHome
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHome._({
    required this.id,
    required this.sessionId,
    required this.subject,
    required this.title,
    required this.description,
    required this.dueDate,
    required this.type,
    required this.status,
    this.feedback,
    this.grade,
  });

  factory TakeHome({
    required String id,
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required _iddld2t8.TakeHomeType type,
    required _irlro457.TakeHomeStatus status,
    String? feedback,
    int? grade,
  }) = _TakeHomeImpl;

  factory TakeHome.fromJson(Map<String, dynamic> jsonSerialization) {
    return TakeHome(
      id: jsonSerialization['id'] as String,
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
      status: _irlro457.TakeHomeStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      feedback: jsonSerialization['feedback'] as String?,
      grade: jsonSerialization['grade'] as int?,
    );
  }

  String id;

  String sessionId;

  String subject;

  String title;

  String description;

  DateTime dueDate;

  _iddld2t8.TakeHomeType type;

  _irlro457.TakeHomeStatus status;

  String? feedback;

  int? grade;

  /// Returns a shallow copy of this [TakeHome]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHome copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? title,
    String? description,
    DateTime? dueDate,
    _iddld2t8.TakeHomeType? type,
    _irlro457.TakeHomeStatus? status,
    String? feedback,
    int? grade,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHome',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'title': title,
      'description': description,
      'dueDate': dueDate.toJson(),
      'type': type.toJson(),
      'status': status.toJson(),
      if (feedback != null) 'feedback': feedback,
      if (grade != null) 'grade': grade,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHome',
      'id': id,
      'sessionId': sessionId,
      'subject': subject,
      'title': title,
      'description': description,
      'dueDate': dueDate.toJson(),
      'type': type.toJson(),
      'status': status.toJson(),
      if (feedback != null) 'feedback': feedback,
      if (grade != null) 'grade': grade,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TakeHomeImpl extends TakeHome {
  _TakeHomeImpl({
    required String id,
    required String sessionId,
    required String subject,
    required String title,
    required String description,
    required DateTime dueDate,
    required _iddld2t8.TakeHomeType type,
    required _irlro457.TakeHomeStatus status,
    String? feedback,
    int? grade,
  }) : super._(
         id: id,
         sessionId: sessionId,
         subject: subject,
         title: title,
         description: description,
         dueDate: dueDate,
         type: type,
         status: status,
         feedback: feedback,
         grade: grade,
       );

  /// Returns a shallow copy of this [TakeHome]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHome copyWith({
    String? id,
    String? sessionId,
    String? subject,
    String? title,
    String? description,
    DateTime? dueDate,
    _iddld2t8.TakeHomeType? type,
    _irlro457.TakeHomeStatus? status,
    Object? feedback = _Undefined,
    Object? grade = _Undefined,
  }) {
    return TakeHome(
      id: id ?? this.id,
      sessionId: sessionId ?? this.sessionId,
      subject: subject ?? this.subject,
      title: title ?? this.title,
      description: description ?? this.description,
      dueDate: dueDate ?? this.dueDate,
      type: type ?? this.type,
      status: status ?? this.status,
      feedback: feedback is String? ? feedback : this.feedback,
      grade: grade is int? ? grade : this.grade,
    );
  }
}
