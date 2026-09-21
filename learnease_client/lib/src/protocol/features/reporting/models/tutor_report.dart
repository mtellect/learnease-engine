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

abstract class TutorReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorReport._({
    required this.tutorId,
    required this.sessions,
    required this.attendancePct,
    required this.takeHomes,
    required this.earnings,
    required this.conversionPct,
  });

  factory TutorReport({
    required String tutorId,
    required int sessions,
    required double attendancePct,
    required int takeHomes,
    required double earnings,
    required double conversionPct,
  }) = _TutorReportImpl;

  factory TutorReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorReport(
      tutorId: jsonSerialization['tutorId'] as String,
      sessions: jsonSerialization['sessions'] as int,
      attendancePct: (jsonSerialization['attendancePct'] as num).toDouble(),
      takeHomes: jsonSerialization['takeHomes'] as int,
      earnings: (jsonSerialization['earnings'] as num).toDouble(),
      conversionPct: (jsonSerialization['conversionPct'] as num).toDouble(),
    );
  }

  String tutorId;

  int sessions;

  double attendancePct;

  int takeHomes;

  double earnings;

  double conversionPct;

  /// Returns a shallow copy of this [TutorReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorReport copyWith({
    String? tutorId,
    int? sessions,
    double? attendancePct,
    int? takeHomes,
    double? earnings,
    double? conversionPct,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorReport',
      'tutorId': tutorId,
      'sessions': sessions,
      'attendancePct': attendancePct,
      'takeHomes': takeHomes,
      'earnings': earnings,
      'conversionPct': conversionPct,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorReport',
      'tutorId': tutorId,
      'sessions': sessions,
      'attendancePct': attendancePct,
      'takeHomes': takeHomes,
      'earnings': earnings,
      'conversionPct': conversionPct,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorReportImpl extends TutorReport {
  _TutorReportImpl({
    required String tutorId,
    required int sessions,
    required double attendancePct,
    required int takeHomes,
    required double earnings,
    required double conversionPct,
  }) : super._(
         tutorId: tutorId,
         sessions: sessions,
         attendancePct: attendancePct,
         takeHomes: takeHomes,
         earnings: earnings,
         conversionPct: conversionPct,
       );

  /// Returns a shallow copy of this [TutorReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorReport copyWith({
    String? tutorId,
    int? sessions,
    double? attendancePct,
    int? takeHomes,
    double? earnings,
    double? conversionPct,
  }) {
    return TutorReport(
      tutorId: tutorId ?? this.tutorId,
      sessions: sessions ?? this.sessions,
      attendancePct: attendancePct ?? this.attendancePct,
      takeHomes: takeHomes ?? this.takeHomes,
      earnings: earnings ?? this.earnings,
      conversionPct: conversionPct ?? this.conversionPct,
    );
  }
}
