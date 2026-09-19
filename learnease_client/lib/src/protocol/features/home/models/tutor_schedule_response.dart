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
import '../../../features/home/models/class_session.dart' as _i1089f49;

abstract class TutorScheduleResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorScheduleResponse._({
    required this.live,
    required this.today,
    required this.upcoming,
    required this.thisWeekCount,
  });

  factory TutorScheduleResponse({
    required List<_i1089f49.ClassSession> live,
    required List<_i1089f49.ClassSession> today,
    required List<_i1089f49.ClassSession> upcoming,
    required int thisWeekCount,
  }) = _TutorScheduleResponseImpl;

  factory TutorScheduleResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorScheduleResponse(
      live: _iroxbj0d.Protocol().deserialize<List<_i1089f49.ClassSession>>(
        jsonSerialization['live'],
      ),
      today: _iroxbj0d.Protocol().deserialize<List<_i1089f49.ClassSession>>(
        jsonSerialization['today'],
      ),
      upcoming: _iroxbj0d.Protocol().deserialize<List<_i1089f49.ClassSession>>(
        jsonSerialization['upcoming'],
      ),
      thisWeekCount: jsonSerialization['thisWeekCount'] as int,
    );
  }

  List<_i1089f49.ClassSession> live;

  List<_i1089f49.ClassSession> today;

  List<_i1089f49.ClassSession> upcoming;

  int thisWeekCount;

  /// Returns a shallow copy of this [TutorScheduleResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorScheduleResponse copyWith({
    List<_i1089f49.ClassSession>? live,
    List<_i1089f49.ClassSession>? today,
    List<_i1089f49.ClassSession>? upcoming,
    int? thisWeekCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorScheduleResponse',
      'live': live.toJson(valueToJson: (v) => v.toJson()),
      'today': today.toJson(valueToJson: (v) => v.toJson()),
      'upcoming': upcoming.toJson(valueToJson: (v) => v.toJson()),
      'thisWeekCount': thisWeekCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorScheduleResponse',
      'live': live.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'today': today.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'upcoming': upcoming.toJson(valueToJson: (v) => v.toJsonForProtocol()),
      'thisWeekCount': thisWeekCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorScheduleResponseImpl extends TutorScheduleResponse {
  _TutorScheduleResponseImpl({
    required List<_i1089f49.ClassSession> live,
    required List<_i1089f49.ClassSession> today,
    required List<_i1089f49.ClassSession> upcoming,
    required int thisWeekCount,
  }) : super._(
         live: live,
         today: today,
         upcoming: upcoming,
         thisWeekCount: thisWeekCount,
       );

  /// Returns a shallow copy of this [TutorScheduleResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorScheduleResponse copyWith({
    List<_i1089f49.ClassSession>? live,
    List<_i1089f49.ClassSession>? today,
    List<_i1089f49.ClassSession>? upcoming,
    int? thisWeekCount,
  }) {
    return TutorScheduleResponse(
      live: live ?? this.live.map((e0) => e0.copyWith()).toList(),
      today: today ?? this.today.map((e0) => e0.copyWith()).toList(),
      upcoming: upcoming ?? this.upcoming.map((e0) => e0.copyWith()).toList(),
      thisWeekCount: thisWeekCount ?? this.thisWeekCount,
    );
  }
}
