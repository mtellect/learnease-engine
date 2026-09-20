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
import '../../../features/enrollment/models/enrollment_status.dart'
    as _ios7y1au;

abstract class Enrollment
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Enrollment._({
    required this.id,
    required this.cycleId,
    required this.childId,
    required this.childName,
    required this.parentId,
    required this.status,
    required this.totalFee,
    required this.createdAt,
  });

  factory Enrollment({
    required String id,
    required String cycleId,
    required String childId,
    required String childName,
    required String parentId,
    required _ios7y1au.EnrollmentStatus status,
    required double totalFee,
    required DateTime createdAt,
  }) = _EnrollmentImpl;

  factory Enrollment.fromJson(Map<String, dynamic> jsonSerialization) {
    return Enrollment(
      id: jsonSerialization['id'] as String,
      cycleId: jsonSerialization['cycleId'] as String,
      childId: jsonSerialization['childId'] as String,
      childName: jsonSerialization['childName'] as String,
      parentId: jsonSerialization['parentId'] as String,
      status: _ios7y1au.EnrollmentStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      totalFee: (jsonSerialization['totalFee'] as num).toDouble(),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  String cycleId;

  String childId;

  String childName;

  String parentId;

  _ios7y1au.EnrollmentStatus status;

  double totalFee;

  DateTime createdAt;

  /// Returns a shallow copy of this [Enrollment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Enrollment copyWith({
    String? id,
    String? cycleId,
    String? childId,
    String? childName,
    String? parentId,
    _ios7y1au.EnrollmentStatus? status,
    double? totalFee,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Enrollment',
      'id': id,
      'cycleId': cycleId,
      'childId': childId,
      'childName': childName,
      'parentId': parentId,
      'status': status.toJson(),
      'totalFee': totalFee,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Enrollment',
      'id': id,
      'cycleId': cycleId,
      'childId': childId,
      'childName': childName,
      'parentId': parentId,
      'status': status.toJson(),
      'totalFee': totalFee,
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EnrollmentImpl extends Enrollment {
  _EnrollmentImpl({
    required String id,
    required String cycleId,
    required String childId,
    required String childName,
    required String parentId,
    required _ios7y1au.EnrollmentStatus status,
    required double totalFee,
    required DateTime createdAt,
  }) : super._(
         id: id,
         cycleId: cycleId,
         childId: childId,
         childName: childName,
         parentId: parentId,
         status: status,
         totalFee: totalFee,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [Enrollment]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Enrollment copyWith({
    String? id,
    String? cycleId,
    String? childId,
    String? childName,
    String? parentId,
    _ios7y1au.EnrollmentStatus? status,
    double? totalFee,
    DateTime? createdAt,
  }) {
    return Enrollment(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      childId: childId ?? this.childId,
      childName: childName ?? this.childName,
      parentId: parentId ?? this.parentId,
      status: status ?? this.status,
      totalFee: totalFee ?? this.totalFee,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
