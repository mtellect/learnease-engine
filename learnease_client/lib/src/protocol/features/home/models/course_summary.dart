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

abstract class CourseSummary
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CourseSummary._({
    required this.subject,
    required this.tutorName,
    required this.totalSessions,
    required this.completedSessions,
    required this.progress,
  });

  factory CourseSummary({
    required String subject,
    required String tutorName,
    required int totalSessions,
    required int completedSessions,
    required double progress,
  }) = _CourseSummaryImpl;

  factory CourseSummary.fromJson(Map<String, dynamic> jsonSerialization) {
    return CourseSummary(
      subject: jsonSerialization['subject'] as String,
      tutorName: jsonSerialization['tutorName'] as String,
      totalSessions: jsonSerialization['totalSessions'] as int,
      completedSessions: jsonSerialization['completedSessions'] as int,
      progress: (jsonSerialization['progress'] as num).toDouble(),
    );
  }

  String subject;

  String tutorName;

  int totalSessions;

  int completedSessions;

  double progress;

  /// Returns a shallow copy of this [CourseSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CourseSummary copyWith({
    String? subject,
    String? tutorName,
    int? totalSessions,
    int? completedSessions,
    double? progress,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CourseSummary',
      'subject': subject,
      'tutorName': tutorName,
      'totalSessions': totalSessions,
      'completedSessions': completedSessions,
      'progress': progress,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CourseSummary',
      'subject': subject,
      'tutorName': tutorName,
      'totalSessions': totalSessions,
      'completedSessions': completedSessions,
      'progress': progress,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CourseSummaryImpl extends CourseSummary {
  _CourseSummaryImpl({
    required String subject,
    required String tutorName,
    required int totalSessions,
    required int completedSessions,
    required double progress,
  }) : super._(
         subject: subject,
         tutorName: tutorName,
         totalSessions: totalSessions,
         completedSessions: completedSessions,
         progress: progress,
       );

  /// Returns a shallow copy of this [CourseSummary]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CourseSummary copyWith({
    String? subject,
    String? tutorName,
    int? totalSessions,
    int? completedSessions,
    double? progress,
  }) {
    return CourseSummary(
      subject: subject ?? this.subject,
      tutorName: tutorName ?? this.tutorName,
      totalSessions: totalSessions ?? this.totalSessions,
      completedSessions: completedSessions ?? this.completedSessions,
      progress: progress ?? this.progress,
    );
  }
}
