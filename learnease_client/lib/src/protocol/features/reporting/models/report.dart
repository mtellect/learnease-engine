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
import '../../../features/auth/models/user_role.dart' as _it1fawf0;
import '../../../features/reporting/models/tutor_leaderboard_entry.dart'
    as _i76y3plv;

abstract class Report
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  Report._({
    required this.id,
    required this.role,
    this.enrollments,
    this.revenue,
    this.payouts,
    this.seats,
    this.leaderboard,
    this.sessions,
    this.attendancePct,
    this.takeHomes,
    this.earnings,
    this.conversionPct,
    this.progressPct,
    this.averageGrade,
    this.payments,
    this.agents,
    this.users,
    this.cycles,
    this.saasRevenue,
    this.houseRevenue,
  });

  factory Report({
    required String id,
    required _it1fawf0.UserRole role,
    int? enrollments,
    double? revenue,
    double? payouts,
    int? seats,
    List<_i76y3plv.TutorLeaderboardEntry>? leaderboard,
    int? sessions,
    double? attendancePct,
    int? takeHomes,
    double? earnings,
    double? conversionPct,
    double? progressPct,
    double? averageGrade,
    double? payments,
    int? agents,
    int? users,
    int? cycles,
    double? saasRevenue,
    double? houseRevenue,
  }) = _ReportImpl;

  factory Report.fromJson(Map<String, dynamic> jsonSerialization) {
    return Report(
      id: jsonSerialization['id'] as String,
      role: _it1fawf0.UserRole.fromJson((jsonSerialization['role'] as String)),
      enrollments: jsonSerialization['enrollments'] as int?,
      revenue: (jsonSerialization['revenue'] as num?)?.toDouble(),
      payouts: (jsonSerialization['payouts'] as num?)?.toDouble(),
      seats: jsonSerialization['seats'] as int?,
      leaderboard: jsonSerialization['leaderboard'] == null
          ? null
          : _iroxbj0d.Protocol()
                .deserialize<List<_i76y3plv.TutorLeaderboardEntry>>(
                  jsonSerialization['leaderboard'],
                ),
      sessions: jsonSerialization['sessions'] as int?,
      attendancePct: (jsonSerialization['attendancePct'] as num?)?.toDouble(),
      takeHomes: jsonSerialization['takeHomes'] as int?,
      earnings: (jsonSerialization['earnings'] as num?)?.toDouble(),
      conversionPct: (jsonSerialization['conversionPct'] as num?)?.toDouble(),
      progressPct: (jsonSerialization['progressPct'] as num?)?.toDouble(),
      averageGrade: (jsonSerialization['averageGrade'] as num?)?.toDouble(),
      payments: (jsonSerialization['payments'] as num?)?.toDouble(),
      agents: jsonSerialization['agents'] as int?,
      users: jsonSerialization['users'] as int?,
      cycles: jsonSerialization['cycles'] as int?,
      saasRevenue: (jsonSerialization['saasRevenue'] as num?)?.toDouble(),
      houseRevenue: (jsonSerialization['houseRevenue'] as num?)?.toDouble(),
    );
  }

  _it1fawf0.UserRole role;

  String id;

  int? enrollments;

  double? revenue;

  double? payouts;

  int? seats;

  List<_i76y3plv.TutorLeaderboardEntry>? leaderboard;

  int? sessions;

  double? attendancePct;

  int? takeHomes;

  double? earnings;

  double? conversionPct;

  double? progressPct;

  double? averageGrade;

  double? payments;

  int? agents;

  int? users;

  int? cycles;

  double? saasRevenue;

  double? houseRevenue;

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  Report copyWith({
    String? id,
    _it1fawf0.UserRole? role,
    int? enrollments,
    double? revenue,
    double? payouts,
    int? seats,
    List<_i76y3plv.TutorLeaderboardEntry>? leaderboard,
    int? sessions,
    double? attendancePct,
    int? takeHomes,
    double? earnings,
    double? conversionPct,
    double? progressPct,
    double? averageGrade,
    double? payments,
    int? agents,
    int? users,
    int? cycles,
    double? saasRevenue,
    double? houseRevenue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'Report',
      'id': id,
      'role': role.toJson(),
      if (enrollments != null) 'enrollments': enrollments,
      if (revenue != null) 'revenue': revenue,
      if (payouts != null) 'payouts': payouts,
      if (seats != null) 'seats': seats,
      if (leaderboard != null)
        'leaderboard': leaderboard?.toJson(valueToJson: (v) => v.toJson()),
      if (sessions != null) 'sessions': sessions,
      if (attendancePct != null) 'attendancePct': attendancePct,
      if (takeHomes != null) 'takeHomes': takeHomes,
      if (earnings != null) 'earnings': earnings,
      if (conversionPct != null) 'conversionPct': conversionPct,
      if (progressPct != null) 'progressPct': progressPct,
      if (averageGrade != null) 'averageGrade': averageGrade,
      if (payments != null) 'payments': payments,
      if (agents != null) 'agents': agents,
      if (users != null) 'users': users,
      if (cycles != null) 'cycles': cycles,
      if (saasRevenue != null) 'saasRevenue': saasRevenue,
      if (houseRevenue != null) 'houseRevenue': houseRevenue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'Report',
      'id': id,
      'role': role.toJson(),
      if (enrollments != null) 'enrollments': enrollments,
      if (revenue != null) 'revenue': revenue,
      if (payouts != null) 'payouts': payouts,
      if (seats != null) 'seats': seats,
      if (leaderboard != null)
        'leaderboard': leaderboard?.toJson(
          valueToJson: (v) => v.toJsonForProtocol(),
        ),
      if (sessions != null) 'sessions': sessions,
      if (attendancePct != null) 'attendancePct': attendancePct,
      if (takeHomes != null) 'takeHomes': takeHomes,
      if (earnings != null) 'earnings': earnings,
      if (conversionPct != null) 'conversionPct': conversionPct,
      if (progressPct != null) 'progressPct': progressPct,
      if (averageGrade != null) 'averageGrade': averageGrade,
      if (payments != null) 'payments': payments,
      if (agents != null) 'agents': agents,
      if (users != null) 'users': users,
      if (cycles != null) 'cycles': cycles,
      if (saasRevenue != null) 'saasRevenue': saasRevenue,
      if (houseRevenue != null) 'houseRevenue': houseRevenue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _ReportImpl extends Report {
  _ReportImpl({
    required String id,
    required _it1fawf0.UserRole role,
    int? enrollments,
    double? revenue,
    double? payouts,
    int? seats,
    List<_i76y3plv.TutorLeaderboardEntry>? leaderboard,
    int? sessions,
    double? attendancePct,
    int? takeHomes,
    double? earnings,
    double? conversionPct,
    double? progressPct,
    double? averageGrade,
    double? payments,
    int? agents,
    int? users,
    int? cycles,
    double? saasRevenue,
    double? houseRevenue,
  }) : super._(
         id: id,
         role: role,
         enrollments: enrollments,
         revenue: revenue,
         payouts: payouts,
         seats: seats,
         leaderboard: leaderboard,
         sessions: sessions,
         attendancePct: attendancePct,
         takeHomes: takeHomes,
         earnings: earnings,
         conversionPct: conversionPct,
         progressPct: progressPct,
         averageGrade: averageGrade,
         payments: payments,
         agents: agents,
         users: users,
         cycles: cycles,
         saasRevenue: saasRevenue,
         houseRevenue: houseRevenue,
       );

  /// Returns a shallow copy of this [Report]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  Report copyWith({
    String? id,
    _it1fawf0.UserRole? role,
    Object? enrollments = _Undefined,
    Object? revenue = _Undefined,
    Object? payouts = _Undefined,
    Object? seats = _Undefined,
    Object? leaderboard = _Undefined,
    Object? sessions = _Undefined,
    Object? attendancePct = _Undefined,
    Object? takeHomes = _Undefined,
    Object? earnings = _Undefined,
    Object? conversionPct = _Undefined,
    Object? progressPct = _Undefined,
    Object? averageGrade = _Undefined,
    Object? payments = _Undefined,
    Object? agents = _Undefined,
    Object? users = _Undefined,
    Object? cycles = _Undefined,
    Object? saasRevenue = _Undefined,
    Object? houseRevenue = _Undefined,
  }) {
    return Report(
      id: id ?? this.id,
      role: role ?? this.role,
      enrollments: enrollments is int? ? enrollments : this.enrollments,
      revenue: revenue is double? ? revenue : this.revenue,
      payouts: payouts is double? ? payouts : this.payouts,
      seats: seats is int? ? seats : this.seats,
      leaderboard: leaderboard is List<_i76y3plv.TutorLeaderboardEntry>?
          ? leaderboard
          : this.leaderboard?.map((e0) => e0.copyWith()).toList(),
      sessions: sessions is int? ? sessions : this.sessions,
      attendancePct: attendancePct is double?
          ? attendancePct
          : this.attendancePct,
      takeHomes: takeHomes is int? ? takeHomes : this.takeHomes,
      earnings: earnings is double? ? earnings : this.earnings,
      conversionPct: conversionPct is double?
          ? conversionPct
          : this.conversionPct,
      progressPct: progressPct is double? ? progressPct : this.progressPct,
      averageGrade: averageGrade is double? ? averageGrade : this.averageGrade,
      payments: payments is double? ? payments : this.payments,
      agents: agents is int? ? agents : this.agents,
      users: users is int? ? users : this.users,
      cycles: cycles is int? ? cycles : this.cycles,
      saasRevenue: saasRevenue is double? ? saasRevenue : this.saasRevenue,
      houseRevenue: houseRevenue is double? ? houseRevenue : this.houseRevenue,
    );
  }
}
