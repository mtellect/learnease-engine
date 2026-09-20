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

abstract class SubjectLine
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubjectLine._({
    required this.id,
    required this.cycleId,
    required this.subject,
    required this.tutorId,
    required this.tutorName,
    required this.daysPerWeek,
    required this.sessionCount,
    required this.tutorRate,
    required this.parentPrice,
  });

  factory SubjectLine({
    required String id,
    required String cycleId,
    required String subject,
    required String tutorId,
    required String tutorName,
    required int daysPerWeek,
    required int sessionCount,
    required double tutorRate,
    required double parentPrice,
  }) = _SubjectLineImpl;

  factory SubjectLine.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubjectLine(
      id: jsonSerialization['id'] as String,
      cycleId: jsonSerialization['cycleId'] as String,
      subject: jsonSerialization['subject'] as String,
      tutorId: jsonSerialization['tutorId'] as String,
      tutorName: jsonSerialization['tutorName'] as String,
      daysPerWeek: jsonSerialization['daysPerWeek'] as int,
      sessionCount: jsonSerialization['sessionCount'] as int,
      tutorRate: (jsonSerialization['tutorRate'] as num).toDouble(),
      parentPrice: (jsonSerialization['parentPrice'] as num).toDouble(),
    );
  }

  String id;

  String cycleId;

  String subject;

  String tutorId;

  String tutorName;

  int daysPerWeek;

  int sessionCount;

  double tutorRate;

  double parentPrice;

  /// Returns a shallow copy of this [SubjectLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubjectLine copyWith({
    String? id,
    String? cycleId,
    String? subject,
    String? tutorId,
    String? tutorName,
    int? daysPerWeek,
    int? sessionCount,
    double? tutorRate,
    double? parentPrice,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubjectLine',
      'id': id,
      'cycleId': cycleId,
      'subject': subject,
      'tutorId': tutorId,
      'tutorName': tutorName,
      'daysPerWeek': daysPerWeek,
      'sessionCount': sessionCount,
      'tutorRate': tutorRate,
      'parentPrice': parentPrice,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubjectLine',
      'id': id,
      'cycleId': cycleId,
      'subject': subject,
      'tutorId': tutorId,
      'tutorName': tutorName,
      'daysPerWeek': daysPerWeek,
      'sessionCount': sessionCount,
      'tutorRate': tutorRate,
      'parentPrice': parentPrice,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SubjectLineImpl extends SubjectLine {
  _SubjectLineImpl({
    required String id,
    required String cycleId,
    required String subject,
    required String tutorId,
    required String tutorName,
    required int daysPerWeek,
    required int sessionCount,
    required double tutorRate,
    required double parentPrice,
  }) : super._(
         id: id,
         cycleId: cycleId,
         subject: subject,
         tutorId: tutorId,
         tutorName: tutorName,
         daysPerWeek: daysPerWeek,
         sessionCount: sessionCount,
         tutorRate: tutorRate,
         parentPrice: parentPrice,
       );

  /// Returns a shallow copy of this [SubjectLine]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubjectLine copyWith({
    String? id,
    String? cycleId,
    String? subject,
    String? tutorId,
    String? tutorName,
    int? daysPerWeek,
    int? sessionCount,
    double? tutorRate,
    double? parentPrice,
  }) {
    return SubjectLine(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      subject: subject ?? this.subject,
      tutorId: tutorId ?? this.tutorId,
      tutorName: tutorName ?? this.tutorName,
      daysPerWeek: daysPerWeek ?? this.daysPerWeek,
      sessionCount: sessionCount ?? this.sessionCount,
      tutorRate: tutorRate ?? this.tutorRate,
      parentPrice: parentPrice ?? this.parentPrice,
    );
  }
}
