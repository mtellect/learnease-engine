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
import '../../../features/reporting/models/tutor_leaderboard_entry.dart'
    as _i76y3plv;

abstract class AgentReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentReport._({
    required this.agentId,
    required this.enrollments,
    required this.revenue,
    required this.payouts,
    required this.seats,
    required this.leaderboard,
  });

  factory AgentReport({
    required String agentId,
    required int enrollments,
    required double revenue,
    required double payouts,
    required int seats,
    required List<_i76y3plv.TutorLeaderboardEntry> leaderboard,
  }) = _AgentReportImpl;

  factory AgentReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentReport(
      agentId: jsonSerialization['agentId'] as String,
      enrollments: jsonSerialization['enrollments'] as int,
      revenue: (jsonSerialization['revenue'] as num).toDouble(),
      payouts: (jsonSerialization['payouts'] as num).toDouble(),
      seats: jsonSerialization['seats'] as int,
      leaderboard: _iroxbj0d.Protocol()
          .deserialize<List<_i76y3plv.TutorLeaderboardEntry>>(
            jsonSerialization['leaderboard'],
          ),
    );
  }

  String agentId;

  int enrollments;

  double revenue;

  double payouts;

  int seats;

  List<_i76y3plv.TutorLeaderboardEntry> leaderboard;

  /// Returns a shallow copy of this [AgentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentReport copyWith({
    String? agentId,
    int? enrollments,
    double? revenue,
    double? payouts,
    int? seats,
    List<_i76y3plv.TutorLeaderboardEntry>? leaderboard,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentReport',
      'agentId': agentId,
      'enrollments': enrollments,
      'revenue': revenue,
      'payouts': payouts,
      'seats': seats,
      'leaderboard': leaderboard.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentReport',
      'agentId': agentId,
      'enrollments': enrollments,
      'revenue': revenue,
      'payouts': payouts,
      'seats': seats,
      'leaderboard': leaderboard.toJson(
        valueToJson: (v) => v.toJsonForProtocol(),
      ),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AgentReportImpl extends AgentReport {
  _AgentReportImpl({
    required String agentId,
    required int enrollments,
    required double revenue,
    required double payouts,
    required int seats,
    required List<_i76y3plv.TutorLeaderboardEntry> leaderboard,
  }) : super._(
         agentId: agentId,
         enrollments: enrollments,
         revenue: revenue,
         payouts: payouts,
         seats: seats,
         leaderboard: leaderboard,
       );

  /// Returns a shallow copy of this [AgentReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentReport copyWith({
    String? agentId,
    int? enrollments,
    double? revenue,
    double? payouts,
    int? seats,
    List<_i76y3plv.TutorLeaderboardEntry>? leaderboard,
  }) {
    return AgentReport(
      agentId: agentId ?? this.agentId,
      enrollments: enrollments ?? this.enrollments,
      revenue: revenue ?? this.revenue,
      payouts: payouts ?? this.payouts,
      seats: seats ?? this.seats,
      leaderboard:
          leaderboard ?? this.leaderboard.map((e0) => e0.copyWith()).toList(),
    );
  }
}
