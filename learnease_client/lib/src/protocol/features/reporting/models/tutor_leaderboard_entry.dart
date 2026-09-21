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

abstract class TutorLeaderboardEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorLeaderboardEntry._({
    required this.tutorId,
    required this.displayName,
    required this.sessions,
    required this.earnings,
  });

  factory TutorLeaderboardEntry({
    required String tutorId,
    required String displayName,
    required int sessions,
    required double earnings,
  }) = _TutorLeaderboardEntryImpl;

  factory TutorLeaderboardEntry.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return TutorLeaderboardEntry(
      tutorId: jsonSerialization['tutorId'] as String,
      displayName: jsonSerialization['displayName'] as String,
      sessions: jsonSerialization['sessions'] as int,
      earnings: (jsonSerialization['earnings'] as num).toDouble(),
    );
  }

  String tutorId;

  String displayName;

  int sessions;

  double earnings;

  /// Returns a shallow copy of this [TutorLeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorLeaderboardEntry copyWith({
    String? tutorId,
    String? displayName,
    int? sessions,
    double? earnings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorLeaderboardEntry',
      'tutorId': tutorId,
      'displayName': displayName,
      'sessions': sessions,
      'earnings': earnings,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorLeaderboardEntry',
      'tutorId': tutorId,
      'displayName': displayName,
      'sessions': sessions,
      'earnings': earnings,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorLeaderboardEntryImpl extends TutorLeaderboardEntry {
  _TutorLeaderboardEntryImpl({
    required String tutorId,
    required String displayName,
    required int sessions,
    required double earnings,
  }) : super._(
         tutorId: tutorId,
         displayName: displayName,
         sessions: sessions,
         earnings: earnings,
       );

  /// Returns a shallow copy of this [TutorLeaderboardEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorLeaderboardEntry copyWith({
    String? tutorId,
    String? displayName,
    int? sessions,
    double? earnings,
  }) {
    return TutorLeaderboardEntry(
      tutorId: tutorId ?? this.tutorId,
      displayName: displayName ?? this.displayName,
      sessions: sessions ?? this.sessions,
      earnings: earnings ?? this.earnings,
    );
  }
}
