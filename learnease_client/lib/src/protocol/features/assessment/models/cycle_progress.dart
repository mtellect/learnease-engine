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

abstract class CycleProgress
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CycleProgress._({
    required this.cycleId,
    required this.sessionsDone,
    required this.sessionsLeft,
    required this.attendancePct,
    required this.takeHomePct,
    required this.averageGrade,
  });

  factory CycleProgress({
    required String cycleId,
    required int sessionsDone,
    required int sessionsLeft,
    required double attendancePct,
    required double takeHomePct,
    required double averageGrade,
  }) = _CycleProgressImpl;

  factory CycleProgress.fromJson(Map<String, dynamic> jsonSerialization) {
    return CycleProgress(
      cycleId: jsonSerialization['cycleId'] as String,
      sessionsDone: jsonSerialization['sessionsDone'] as int,
      sessionsLeft: jsonSerialization['sessionsLeft'] as int,
      attendancePct: (jsonSerialization['attendancePct'] as num).toDouble(),
      takeHomePct: (jsonSerialization['takeHomePct'] as num).toDouble(),
      averageGrade: (jsonSerialization['averageGrade'] as num).toDouble(),
    );
  }

  String cycleId;

  int sessionsDone;

  int sessionsLeft;

  double attendancePct;

  double takeHomePct;

  double averageGrade;

  /// Returns a shallow copy of this [CycleProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CycleProgress copyWith({
    String? cycleId,
    int? sessionsDone,
    int? sessionsLeft,
    double? attendancePct,
    double? takeHomePct,
    double? averageGrade,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CycleProgress',
      'cycleId': cycleId,
      'sessionsDone': sessionsDone,
      'sessionsLeft': sessionsLeft,
      'attendancePct': attendancePct,
      'takeHomePct': takeHomePct,
      'averageGrade': averageGrade,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CycleProgress',
      'cycleId': cycleId,
      'sessionsDone': sessionsDone,
      'sessionsLeft': sessionsLeft,
      'attendancePct': attendancePct,
      'takeHomePct': takeHomePct,
      'averageGrade': averageGrade,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CycleProgressImpl extends CycleProgress {
  _CycleProgressImpl({
    required String cycleId,
    required int sessionsDone,
    required int sessionsLeft,
    required double attendancePct,
    required double takeHomePct,
    required double averageGrade,
  }) : super._(
         cycleId: cycleId,
         sessionsDone: sessionsDone,
         sessionsLeft: sessionsLeft,
         attendancePct: attendancePct,
         takeHomePct: takeHomePct,
         averageGrade: averageGrade,
       );

  /// Returns a shallow copy of this [CycleProgress]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CycleProgress copyWith({
    String? cycleId,
    int? sessionsDone,
    int? sessionsLeft,
    double? attendancePct,
    double? takeHomePct,
    double? averageGrade,
  }) {
    return CycleProgress(
      cycleId: cycleId ?? this.cycleId,
      sessionsDone: sessionsDone ?? this.sessionsDone,
      sessionsLeft: sessionsLeft ?? this.sessionsLeft,
      attendancePct: attendancePct ?? this.attendancePct,
      takeHomePct: takeHomePct ?? this.takeHomePct,
      averageGrade: averageGrade ?? this.averageGrade,
    );
  }
}
