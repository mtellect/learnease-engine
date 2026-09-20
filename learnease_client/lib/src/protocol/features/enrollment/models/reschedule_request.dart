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
import '../../../features/enrollment/models/reschedule_status.dart'
    as _i2tb4ktc;

abstract class RescheduleRequest
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RescheduleRequest._({
    required this.id,
    required this.cycleId,
    required this.sessionId,
    required this.originalStart,
    required this.proposedStart,
    required this.status,
  });

  factory RescheduleRequest({
    required String id,
    required String cycleId,
    required String sessionId,
    required DateTime originalStart,
    required DateTime proposedStart,
    required _i2tb4ktc.RescheduleStatus status,
  }) = _RescheduleRequestImpl;

  factory RescheduleRequest.fromJson(Map<String, dynamic> jsonSerialization) {
    return RescheduleRequest(
      id: jsonSerialization['id'] as String,
      cycleId: jsonSerialization['cycleId'] as String,
      sessionId: jsonSerialization['sessionId'] as String,
      originalStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['originalStart'],
      ),
      proposedStart: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['proposedStart'],
      ),
      status: _i2tb4ktc.RescheduleStatus.fromJson(
        (jsonSerialization['status'] as String),
      ),
    );
  }

  String id;

  String cycleId;

  String sessionId;

  DateTime originalStart;

  DateTime proposedStart;

  _i2tb4ktc.RescheduleStatus status;

  /// Returns a shallow copy of this [RescheduleRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RescheduleRequest copyWith({
    String? id,
    String? cycleId,
    String? sessionId,
    DateTime? originalStart,
    DateTime? proposedStart,
    _i2tb4ktc.RescheduleStatus? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RescheduleRequest',
      'id': id,
      'cycleId': cycleId,
      'sessionId': sessionId,
      'originalStart': originalStart.toJson(),
      'proposedStart': proposedStart.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RescheduleRequest',
      'id': id,
      'cycleId': cycleId,
      'sessionId': sessionId,
      'originalStart': originalStart.toJson(),
      'proposedStart': proposedStart.toJson(),
      'status': status.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RescheduleRequestImpl extends RescheduleRequest {
  _RescheduleRequestImpl({
    required String id,
    required String cycleId,
    required String sessionId,
    required DateTime originalStart,
    required DateTime proposedStart,
    required _i2tb4ktc.RescheduleStatus status,
  }) : super._(
         id: id,
         cycleId: cycleId,
         sessionId: sessionId,
         originalStart: originalStart,
         proposedStart: proposedStart,
         status: status,
       );

  /// Returns a shallow copy of this [RescheduleRequest]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RescheduleRequest copyWith({
    String? id,
    String? cycleId,
    String? sessionId,
    DateTime? originalStart,
    DateTime? proposedStart,
    _i2tb4ktc.RescheduleStatus? status,
  }) {
    return RescheduleRequest(
      id: id ?? this.id,
      cycleId: cycleId ?? this.cycleId,
      sessionId: sessionId ?? this.sessionId,
      originalStart: originalStart ?? this.originalStart,
      proposedStart: proposedStart ?? this.proposedStart,
      status: status ?? this.status,
    );
  }
}
