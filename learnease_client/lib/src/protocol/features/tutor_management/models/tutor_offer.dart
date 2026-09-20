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
import '../../../features/enrollment/models/offer_status.dart' as _ikwqo9g7;

abstract class TutorOffer
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorOffer._({
    required this.id,
    required this.tutorId,
    required this.tutorName,
    required this.studentName,
    required this.subject,
    required this.agentId,
    required this.agentName,
    required this.rate,
    required this.proposedStart,
    required this.expiresAt,
    required this.status,
  });

  factory TutorOffer({
    required String id,
    required String tutorId,
    required String tutorName,
    required String studentName,
    required String subject,
    required String agentId,
    required String agentName,
    required double rate,
    required DateTime proposedStart,
    required DateTime expiresAt,
    required _ikwqo9g7.OfferStatus status,
  }) = _TutorOfferImpl;

  factory TutorOffer.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorOffer(
      id: jsonSerialization['id'] as String,
      tutorId: jsonSerialization['tutorId'] as String,
      tutorName: jsonSerialization['tutorName'] as String,
      studentName: jsonSerialization['studentName'] as String,
      subject: jsonSerialization['subject'] as String,
      agentId: jsonSerialization['agentId'] as String,
      agentName: jsonSerialization['agentName'] as String,
      rate: (jsonSerialization['rate'] as num).toDouble(),
      proposedStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['proposedStart'],
      ),
      expiresAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['expiresAt'],
      ),
      status: _ikwqo9g7.OfferStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  String id;

  String tutorId;

  String tutorName;

  String studentName;

  String subject;

  String agentId;

  String agentName;

  double rate;

  DateTime proposedStart;

  DateTime expiresAt;

  _ikwqo9g7.OfferStatus status;

  /// Returns a shallow copy of this [TutorOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorOffer copyWith({
    String? id,
    String? tutorId,
    String? tutorName,
    String? studentName,
    String? subject,
    String? agentId,
    String? agentName,
    double? rate,
    DateTime? proposedStart,
    DateTime? expiresAt,
    _ikwqo9g7.OfferStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorOffer',
      'id': id,
      'tutorId': tutorId,
      'tutorName': tutorName,
      'studentName': studentName,
      'subject': subject,
      'agentId': agentId,
      'agentName': agentName,
      'rate': rate,
      'proposedStart': proposedStart.toJson(),
      'expiresAt': expiresAt.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorOffer',
      'id': id,
      'tutorId': tutorId,
      'tutorName': tutorName,
      'studentName': studentName,
      'subject': subject,
      'agentId': agentId,
      'agentName': agentName,
      'rate': rate,
      'proposedStart': proposedStart.toJson(),
      'expiresAt': expiresAt.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorOfferImpl extends TutorOffer {
  _TutorOfferImpl({
    required String id,
    required String tutorId,
    required String tutorName,
    required String studentName,
    required String subject,
    required String agentId,
    required String agentName,
    required double rate,
    required DateTime proposedStart,
    required DateTime expiresAt,
    required _ikwqo9g7.OfferStatus status,
  }) : super._(
         id: id,
         tutorId: tutorId,
         tutorName: tutorName,
         studentName: studentName,
         subject: subject,
         agentId: agentId,
         agentName: agentName,
         rate: rate,
         proposedStart: proposedStart,
         expiresAt: expiresAt,
         status: status,
       );

  /// Returns a shallow copy of this [TutorOffer]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorOffer copyWith({
    String? id,
    String? tutorId,
    String? tutorName,
    String? studentName,
    String? subject,
    String? agentId,
    String? agentName,
    double? rate,
    DateTime? proposedStart,
    DateTime? expiresAt,
    _ikwqo9g7.OfferStatus? status,
  }) {
    return TutorOffer(
      id: id ?? this.id,
      tutorId: tutorId ?? this.tutorId,
      tutorName: tutorName ?? this.tutorName,
      studentName: studentName ?? this.studentName,
      subject: subject ?? this.subject,
      agentId: agentId ?? this.agentId,
      agentName: agentName ?? this.agentName,
      rate: rate ?? this.rate,
      proposedStart: proposedStart ?? this.proposedStart,
      expiresAt: expiresAt ?? this.expiresAt,
      status: status ?? this.status,
    );
  }
}
