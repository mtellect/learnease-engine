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

abstract class SessionStatusCounts
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SessionStatusCounts._({
    required this.total,
    required this.live,
    required this.upcoming,
    required this.completed,
  });

  factory SessionStatusCounts({
    required int total,
    required int live,
    required int upcoming,
    required int completed,
  }) = _SessionStatusCountsImpl;

  factory SessionStatusCounts.fromJson(Map<String, dynamic> jsonSerialization) {
    return SessionStatusCounts(
      total: jsonSerialization['total'] as int,
      live: jsonSerialization['live'] as int,
      upcoming: jsonSerialization['upcoming'] as int,
      completed: jsonSerialization['completed'] as int,
    );
  }

  int total;

  int live;

  int upcoming;

  int completed;

  /// Returns a shallow copy of this [SessionStatusCounts]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SessionStatusCounts copyWith({
    int? total,
    int? live,
    int? upcoming,
    int? completed,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SessionStatusCounts',
      'total': total,
      'live': live,
      'upcoming': upcoming,
      'completed': completed,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SessionStatusCounts',
      'total': total,
      'live': live,
      'upcoming': upcoming,
      'completed': completed,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SessionStatusCountsImpl extends SessionStatusCounts {
  _SessionStatusCountsImpl({
    required int total,
    required int live,
    required int upcoming,
    required int completed,
  }) : super._(
         total: total,
         live: live,
         upcoming: upcoming,
         completed: completed,
       );

  /// Returns a shallow copy of this [SessionStatusCounts]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SessionStatusCounts copyWith({
    int? total,
    int? live,
    int? upcoming,
    int? completed,
  }) {
    return SessionStatusCounts(
      total: total ?? this.total,
      live: live ?? this.live,
      upcoming: upcoming ?? this.upcoming,
      completed: completed ?? this.completed,
    );
  }
}
