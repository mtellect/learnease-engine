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
import '../../../features/curriculum/models/curriculum_track.dart' as _irk7xzpx;

abstract class Topic
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Topic._({
    required this.id,
    required this.subjectCode,
    required this.code,
    required this.name,
    this.parentTopicId,
    required this.curriculumTrack,
    required this.order,
  });

  factory Topic({
    required String id,
    required String subjectCode,
    required String code,
    required String name,
    String? parentTopicId,
    required _irk7xzpx.CurriculumTrack curriculumTrack,
    required int order,
  }) = _TopicImpl;

  factory Topic.fromJson(Map<String, dynamic> jsonSerialization) {
    return Topic(
      id: jsonSerialization['id'] as String,
      subjectCode: jsonSerialization['subjectCode'] as String,
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      parentTopicId: jsonSerialization['parentTopicId'] as String?,
      curriculumTrack: _irk7xzpx.CurriculumTrack.fromJson(
        (jsonSerialization['curriculumTrack'] as String),
      ),
      order: jsonSerialization['order'] as int,
    );
  }

  String id;

  String subjectCode;

  String code;

  String name;

  String? parentTopicId;

  _irk7xzpx.CurriculumTrack curriculumTrack;

  int order;

  /// Returns a shallow copy of this [Topic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Topic copyWith({
    String? id,
    String? subjectCode,
    String? code,
    String? name,
    String? parentTopicId,
    _irk7xzpx.CurriculumTrack? curriculumTrack,
    int? order,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Topic',
      'id': id,
      'subjectCode': subjectCode,
      'code': code,
      'name': name,
      if (parentTopicId != null) 'parentTopicId': parentTopicId,
      'curriculumTrack': curriculumTrack.toJson(),
      'order': order,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Topic',
      'id': id,
      'subjectCode': subjectCode,
      'code': code,
      'name': name,
      if (parentTopicId != null) 'parentTopicId': parentTopicId,
      'curriculumTrack': curriculumTrack.toJson(),
      'order': order,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _TopicImpl extends Topic {
  _TopicImpl({
    required String id,
    required String subjectCode,
    required String code,
    required String name,
    String? parentTopicId,
    required _irk7xzpx.CurriculumTrack curriculumTrack,
    required int order,
  }) : super._(
         id: id,
         subjectCode: subjectCode,
         code: code,
         name: name,
         parentTopicId: parentTopicId,
         curriculumTrack: curriculumTrack,
         order: order,
       );

  /// Returns a shallow copy of this [Topic]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Topic copyWith({
    String? id,
    String? subjectCode,
    String? code,
    String? name,
    Object? parentTopicId = _Undefined,
    _irk7xzpx.CurriculumTrack? curriculumTrack,
    int? order,
  }) {
    return Topic(
      id: id ?? this.id,
      subjectCode: subjectCode ?? this.subjectCode,
      code: code ?? this.code,
      name: name ?? this.name,
      parentTopicId: parentTopicId is String?
          ? parentTopicId
          : this.parentTopicId,
      curriculumTrack: curriculumTrack ?? this.curriculumTrack,
      order: order ?? this.order,
    );
  }
}
