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
import '../../../features/enrollment/models/cycle_status.dart' as _i5mkabjy;
import '../../../features/enrollment/models/subject_line.dart' as _i8xz4sz8;

abstract class Cycle
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Cycle._({
    required this.id,
    required this.childId,
    required this.childName,
    required this.agentId,
    required this.status,
    required this.startDate,
    required this.endDate,
    required this.lengthWeeks,
    required this.locked,
    required this.subjectLines,
  });

  factory Cycle({
    required String id,
    required String childId,
    required String childName,
    required String agentId,
    required _i5mkabjy.CycleStatus status,
    required DateTime startDate,
    required DateTime endDate,
    required int lengthWeeks,
    required bool locked,
    required List<_i8xz4sz8.SubjectLine> subjectLines,
  }) = _CycleImpl;

  factory Cycle.fromJson(Map<String, dynamic> jsonSerialization) {
    return Cycle(
      id: jsonSerialization['id'] as String,
      childId: jsonSerialization['childId'] as String,
      childName: jsonSerialization['childName'] as String,
      agentId: jsonSerialization['agentId'] as String,
      status: _i5mkabjy.CycleStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      startDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['startDate'],
      ),
      endDate: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['endDate'],
      ),
      lengthWeeks: jsonSerialization['lengthWeeks'] as int,
      locked: _isc.BoolJsonExtension.fromJson(jsonSerialization['locked']),
      subjectLines: _iroxbj0d.Protocol()
          .deserialize<List<_i8xz4sz8.SubjectLine>>(
            jsonSerialization['subjectLines'],
          ),
    );
  }

  String id;

  String childId;

  String childName;

  String agentId;

  _i5mkabjy.CycleStatus status;

  DateTime startDate;

  DateTime endDate;

  int lengthWeeks;

  bool locked;

  List<_i8xz4sz8.SubjectLine> subjectLines;

  /// Returns a shallow copy of this [Cycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Cycle copyWith({
    String? id,
    String? childId,
    String? childName,
    String? agentId,
    _i5mkabjy.CycleStatus? status,
    DateTime? startDate,
    DateTime? endDate,
    int? lengthWeeks,
    bool? locked,
    List<_i8xz4sz8.SubjectLine>? subjectLines,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Cycle',
      'id': id,
      'childId': childId,
      'childName': childName,
      'agentId': agentId,
      'status': status.toJson(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'lengthWeeks': lengthWeeks,
      'locked': locked,
      'subjectLines': subjectLines.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Cycle',
      'id': id,
      'childId': childId,
      'childName': childName,
      'agentId': agentId,
      'status': status.toJson(),
      'startDate': startDate.toJson(),
      'endDate': endDate.toJson(),
      'lengthWeeks': lengthWeeks,
      'locked': locked,
      'subjectLines': subjectLines.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CycleImpl extends Cycle {
  _CycleImpl({
    required String id,
    required String childId,
    required String childName,
    required String agentId,
    required _i5mkabjy.CycleStatus status,
    required DateTime startDate,
    required DateTime endDate,
    required int lengthWeeks,
    required bool locked,
    required List<_i8xz4sz8.SubjectLine> subjectLines,
  }) : super._(
         id: id,
         childId: childId,
         childName: childName,
         agentId: agentId,
         status: status,
         startDate: startDate,
         endDate: endDate,
         lengthWeeks: lengthWeeks,
         locked: locked,
         subjectLines: subjectLines,
       );

  /// Returns a shallow copy of this [Cycle]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Cycle copyWith({
    String? id,
    String? childId,
    String? childName,
    String? agentId,
    _i5mkabjy.CycleStatus? status,
    DateTime? startDate,
    DateTime? endDate,
    int? lengthWeeks,
    bool? locked,
    List<_i8xz4sz8.SubjectLine>? subjectLines,
  }) {
    return Cycle(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      childName: childName ?? this.childName,
      agentId: agentId ?? this.agentId,
      status: status ?? this.status,
      startDate: startDate ?? this.startDate,
      endDate: endDate ?? this.endDate,
      lengthWeeks: lengthWeeks ?? this.lengthWeeks,
      locked: locked ?? this.locked,
      subjectLines:
          subjectLines ?? this.subjectLines.map((e0) => e0.copyWith()).toList(),
    );
  }
}
