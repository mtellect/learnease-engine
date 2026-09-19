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

abstract class TakeHomeCounts
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHomeCounts._({
    required this.total,
    required this.pending,
    required this.submitted,
    required this.graded,
    required this.late,
    required this.openCount,
  });

  factory TakeHomeCounts({
    required int total,
    required int pending,
    required int submitted,
    required int graded,
    required int late,
    required int openCount,
  }) = _TakeHomeCountsImpl;

  factory TakeHomeCounts.fromJson(Map<String, dynamic> jsonSerialization) {
    return TakeHomeCounts(
      total: jsonSerialization['total'] as int,
      pending: jsonSerialization['pending'] as int,
      submitted: jsonSerialization['submitted'] as int,
      graded: jsonSerialization['graded'] as int,
      late: jsonSerialization['late'] as int,
      openCount: jsonSerialization['openCount'] as int,
    );
  }

  int total;

  int pending;

  int submitted;

  int graded;

  int late;

  int openCount;

  /// Returns a shallow copy of this [TakeHomeCounts]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHomeCounts copyWith({
    int? total,
    int? pending,
    int? submitted,
    int? graded,
    int? late,
    int? openCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHomeCounts',
      'total': total,
      'pending': pending,
      'submitted': submitted,
      'graded': graded,
      'late': late,
      'openCount': openCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHomeCounts',
      'total': total,
      'pending': pending,
      'submitted': submitted,
      'graded': graded,
      'late': late,
      'openCount': openCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TakeHomeCountsImpl extends TakeHomeCounts {
  _TakeHomeCountsImpl({
    required int total,
    required int pending,
    required int submitted,
    required int graded,
    required int late,
    required int openCount,
  }) : super._(
         total: total,
         pending: pending,
         submitted: submitted,
         graded: graded,
         late: late,
         openCount: openCount,
       );

  /// Returns a shallow copy of this [TakeHomeCounts]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHomeCounts copyWith({
    int? total,
    int? pending,
    int? submitted,
    int? graded,
    int? late,
    int? openCount,
  }) {
    return TakeHomeCounts(
      total: total ?? this.total,
      pending: pending ?? this.pending,
      submitted: submitted ?? this.submitted,
      graded: graded ?? this.graded,
      late: late ?? this.late,
      openCount: openCount ?? this.openCount,
    );
  }
}
