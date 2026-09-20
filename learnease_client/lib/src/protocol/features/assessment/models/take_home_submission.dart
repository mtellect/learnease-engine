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
import 'package:learnease_client/src/protocol/protocol.dart' as _iroxbj0d;
import 'package:serverpod_client/serverpod_client.dart' as _isc;

abstract class TakeHomeSubmission
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHomeSubmission._({
    required this.id,
    required this.takeHomeId,
    required this.answers,
    this.uploadRef,
    this.autoGrade,
    required this.late,
    required this.submittedAt,
  });

  factory TakeHomeSubmission({
    required String id,
    required String takeHomeId,
    required List<int> answers,
    String? uploadRef,
    int? autoGrade,
    required bool late,
    required DateTime submittedAt,
  }) = _TakeHomeSubmissionImpl;

  factory TakeHomeSubmission.fromJson(Map<String, dynamic> jsonSerialization) {
    return TakeHomeSubmission(
      id: jsonSerialization['id'] as String,
      takeHomeId: jsonSerialization['takeHomeId'] as String,
      answers: _iroxbj0d.Protocol().deserialize<List<int>>(
        jsonSerialization['answers'],
      ),
      uploadRef: jsonSerialization['uploadRef'] as String?,
      autoGrade: jsonSerialization['autoGrade'] as int?,
      late: _isc.BoolJsonExtension.fromJson(jsonSerialization['late']),
      submittedAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['submittedAt'],
      ),
    );
  }

  String id;

  String takeHomeId;

  List<int> answers;

  String? uploadRef;

  int? autoGrade;

  bool late;

  DateTime submittedAt;

  /// Returns a shallow copy of this [TakeHomeSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHomeSubmission copyWith({
    String? id,
    String? takeHomeId,
    List<int>? answers,
    String? uploadRef,
    int? autoGrade,
    bool? late,
    DateTime? submittedAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHomeSubmission',
      'id': id,
      'takeHomeId': takeHomeId,
      'answers': answers.toJson(),
      if (uploadRef != null) 'uploadRef': uploadRef,
      if (autoGrade != null) 'autoGrade': autoGrade,
      'late': late,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHomeSubmission',
      'id': id,
      'takeHomeId': takeHomeId,
      'answers': answers.toJson(),
      if (uploadRef != null) 'uploadRef': uploadRef,
      if (autoGrade != null) 'autoGrade': autoGrade,
      'late': late,
      'submittedAt': submittedAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TakeHomeSubmissionImpl extends TakeHomeSubmission {
  _TakeHomeSubmissionImpl({
    required String id,
    required String takeHomeId,
    required List<int> answers,
    String? uploadRef,
    int? autoGrade,
    required bool late,
    required DateTime submittedAt,
  }) : super._(
         id: id,
         takeHomeId: takeHomeId,
         answers: answers,
         uploadRef: uploadRef,
         autoGrade: autoGrade,
         late: late,
         submittedAt: submittedAt,
       );

  /// Returns a shallow copy of this [TakeHomeSubmission]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHomeSubmission copyWith({
    String? id,
    String? takeHomeId,
    List<int>? answers,
    Object? uploadRef = _Undefined,
    Object? autoGrade = _Undefined,
    bool? late,
    DateTime? submittedAt,
  }) {
    return TakeHomeSubmission(
      id: id ?? this.id,
      takeHomeId: takeHomeId ?? this.takeHomeId,
      answers: answers ?? this.answers.map((e0) => e0).toList(),
      uploadRef: uploadRef is String? ? uploadRef : this.uploadRef,
      autoGrade: autoGrade is int? ? autoGrade : this.autoGrade,
      late: late ?? this.late,
      submittedAt: submittedAt ?? this.submittedAt,
    );
  }
}
