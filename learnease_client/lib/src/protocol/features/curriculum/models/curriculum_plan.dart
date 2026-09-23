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
import '../../../features/curriculum/models/curriculum_track.dart' as _irk7xzpx;

abstract class CurriculumPlan
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CurriculumPlan._({
    required this.id,
    required this.cycleId,
    required this.subjectLineId,
    required this.subjectCode,
    required this.curriculumTrack,
    required this.topicIds,
    required this.sessionTopicMap,
    required this.createdAt,
  });

  factory CurriculumPlan({
    required String id,
    required String cycleId,
    required String subjectLineId,
    required String subjectCode,
    required _irk7xzpx.CurriculumTrack curriculumTrack,
    required List<String> topicIds,
    required Map<int, String> sessionTopicMap,
    required DateTime createdAt,
  }) = _CurriculumPlanImpl;

  factory CurriculumPlan.fromJson(Map<String, dynamic> jsonSerialization) {
    return CurriculumPlan(
      id: jsonSerialization['id'] as String,
      cycleId: jsonSerialization['cycleId'] as String,
      subjectLineId: jsonSerialization['subjectLineId'] as String,
      subjectCode: jsonSerialization['subjectCode'] as String,
      curriculumTrack: _irk7xzpx.CurriculumTrack.fromJson(
        (jsonSerialization['curriculumTrack'] as String),
      ),
      topicIds: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['topicIds'],
      ),
      sessionTopicMap: _iroxbj0d.Protocol().deserialize<Map<int, String>>(
        jsonSerialization['sessionTopicMap'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  String cycleId;

  String subjectLineId;

  String subjectCode;

  _irk7xzpx.CurriculumTrack curriculumTrack;

  List<String> topicIds;

  Map<int, String> sessionTopicMap;

  DateTime createdAt;

  /// Returns a shallow copy of this [CurriculumPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CurriculumPlan copyWith({
    String? id,
    String? cycleId,
    String? subjectLineId,
    String? subjectCode,
    _irk7xzpx.CurriculumTrack? curriculumTrack,
    List<String>? topicIds,
    Map<int, String>? sessionTopicMap,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CurriculumPlan',
      'id': id,
      'cycleId': cycleId,
      'subjectLineId': subjectLineId,
      'subjectCode': subjectCode,
      'curriculumTrack': curriculumTrack.toJson(),
      'topicIds': topicIds.toJson(),
      'sessionTopicMap': sessionTopicMap.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CurriculumPlan',
      'id': id,
      'cycleId': cycleId,
      'subjectLineId': subjectLineId,
      'subjectCode': subjectCode,
      'curriculumTrack': curriculumTrack.toJson(),
      'topicIds': topicIds.toJson(),
      'sessionTopicMap': sessionTopicMap.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CurriculumPlanImpl extends CurriculumPlan {
  _CurriculumPlanImpl({
    required String id,
    required String cycleId,
    required String subjectLineId,
    required String subjectCode,
    required _irk7xzpx.CurriculumTrack curriculumTrack,
    required List<String> topicIds,
    required Map<int, String> sessionTopicMap,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cycleId: cycleId,
         subjectLineId: subjectLineId,
         subjectCode: subjectCode,
         curriculumTrack: curriculumTrack,
         topicIds: topicIds,
         sessionTopicMap: sessionTopicMap,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [CurriculumPlan]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CurriculumPlan copyWith({
    String? id,
    String? cycleId,
    String? subjectLineId,
    String? subjectCode,
    _irk7xzpx.CurriculumTrack? curriculumTrack,
    List<String>? topicIds,
    Map<int, String>? sessionTopicMap,
    DateTime? createdAt,
  }) {
    return CurriculumPlan(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      subjectLineId: subjectLineId ?? this.subjectLineId,
      subjectCode: subjectCode ?? this.subjectCode,
      curriculumTrack: curriculumTrack ?? this.curriculumTrack,
      topicIds: topicIds ?? this.topicIds.map((e0) => e0).toList(),
      sessionTopicMap:
          sessionTopicMap ??
          this.sessionTopicMap.map(
            (
              key0,
              value0,
            ) => MapEntry(
              key0,
              value0,
            ),
          ),
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
