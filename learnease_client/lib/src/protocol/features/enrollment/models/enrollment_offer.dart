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
import '../../../features/enrollment/models/offer_status.dart' as _ikwqo9g7;
import '../../../features/enrollment/models/subject_line.dart' as _i8xz4sz8;

abstract class EnrollmentOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  EnrollmentOffer._({
    required this.id,
    required this.childId,
    required this.childName,
    required this.subjectLines,
    required this.price,
    required this.status,
    required this.expiresAt,
    required this.createdAt,
  });

  factory EnrollmentOffer({
    required String id,
    required String childId,
    required String childName,
    required List<_i8xz4sz8.SubjectLine> subjectLines,
    required double price,
    required _ikwqo9g7.OfferStatus status,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) = _EnrollmentOfferImpl;

  factory EnrollmentOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return EnrollmentOffer(
      id: jsonSerialization['id'] as String,
      childId: jsonSerialization['childId'] as String,
      childName: jsonSerialization['childName'] as String,
      subjectLines: _iroxbj0d.Protocol()
          .deserialize<List<_i8xz4sz8.SubjectLine>>(
            jsonSerialization['subjectLines'],
          ),
      price: (jsonSerialization['price'] as num).toDouble(),
      status: _ikwqo9g7.OfferStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
    );
  }

  String id;

  String childId;

  String childName;

  List<_i8xz4sz8.SubjectLine> subjectLines;

  double price;

  _ikwqo9g7.OfferStatus status;

  DateTime expiresAt;

  DateTime createdAt;

  /// Returns a shallow copy of this [EnrollmentOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  EnrollmentOffer copyWith({
    String? id,
    String? childId,
    String? childName,
    List<_i8xz4sz8.SubjectLine>? subjectLines,
    double? price,
    _ikwqo9g7.OfferStatus? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'EnrollmentOffer',
      'id': id,
      'childId': childId,
      'childName': childName,
      'subjectLines': subjectLines.toJson(valueToJson: (v) => v.toJson()),
      'price': price,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'EnrollmentOffer',
      'id': id,
      'childId': childId,
      'childName': childName,
      'subjectLines': subjectLines.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
      'price': price,
      'status': status.toJson(),
      'expiresAt': expiresAt.toJson(),
      'createdAt': createdAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _EnrollmentOfferImpl extends EnrollmentOffer {
  _EnrollmentOfferImpl({
    required String id,
    required String childId,
    required String childName,
    required List<_i8xz4sz8.SubjectLine> subjectLines,
    required double price,
    required _ikwqo9g7.OfferStatus status,
    required DateTime expiresAt,
    required DateTime createdAt,
  }) : super._(
         id: id,
         childId: childId,
         childName: childName,
         subjectLines: subjectLines,
         price: price,
         status: status,
         expiresAt: expiresAt,
         createdAt: createdAt,
       );

  /// Returns a shallow copy of this [EnrollmentOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  EnrollmentOffer copyWith({
    String? id,
    String? childId,
    String? childName,
    List<_i8xz4sz8.SubjectLine>? subjectLines,
    double? price,
    _ikwqo9g7.OfferStatus? status,
    DateTime? expiresAt,
    DateTime? createdAt,
  }) {
    return EnrollmentOffer(
      id: id ?? this.id,
      childId: childId ?? this.childId,
      childName: childName ?? this.childName,
      subjectLines:
          subjectLines ?? this.subjectLines.map((e0) => e0.copyWith()).toList(),
      price: price ?? this.price,
      status: status ?? this.status,
      expiresAt: expiresAt ?? this.expiresAt,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}
