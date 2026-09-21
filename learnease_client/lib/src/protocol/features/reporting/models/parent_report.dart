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

abstract class ParentReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  ParentReport._({
    required this.childId,
    required this.progressPct,
    required this.attendancePct,
    required this.averageGrade,
    required this.payments,
  });

  factory ParentReport({
    required String childId,
    required double progressPct,
    required double attendancePct,
    required double averageGrade,
    required double payments,
  }) = _ParentReportImpl;

  factory ParentReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return ParentReport(
      childId: jsonSerialization['childId'] as String,
      progressPct: (jsonSerialization['progressPct'] as num).toDouble(),
      attendancePct: (jsonSerialization['attendancePct'] as num).toDouble(),
      averageGrade: (jsonSerialization['averageGrade'] as num).toDouble(),
      payments: (jsonSerialization['payments'] as num).toDouble(),
    );
  }

  String childId;

  double progressPct;

  double attendancePct;

  double averageGrade;

  double payments;

  /// Returns a shallow copy of this [ParentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  ParentReport copyWith({
    String? childId,
    double? progressPct,
    double? attendancePct,
    double? averageGrade,
    double? payments,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'ParentReport',
      'childId': childId,
      'progressPct': progressPct,
      'attendancePct': attendancePct,
      'averageGrade': averageGrade,
      'payments': payments,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'ParentReport',
      'childId': childId,
      'progressPct': progressPct,
      'attendancePct': attendancePct,
      'averageGrade': averageGrade,
      'payments': payments,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _ParentReportImpl extends ParentReport {
  _ParentReportImpl({
    required String childId,
    required double progressPct,
    required double attendancePct,
    required double averageGrade,
    required double payments,
  }) : super._(
         childId: childId,
         progressPct: progressPct,
         attendancePct: attendancePct,
         averageGrade: averageGrade,
         payments: payments,
       );

  /// Returns a shallow copy of this [ParentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  ParentReport copyWith({
    String? childId,
    double? progressPct,
    double? attendancePct,
    double? averageGrade,
    double? payments,
  }) {
    return ParentReport(
      childId: childId ?? this.childId,
      progressPct: progressPct ?? this.progressPct,
      attendancePct: attendancePct ?? this.attendancePct,
      averageGrade: averageGrade ?? this.averageGrade,
      payments: payments ?? this.payments,
    );
  }
}
