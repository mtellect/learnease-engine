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

abstract class PlatformReport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlatformReport._({
    required this.agents,
    required this.users,
    required this.cycles,
    required this.saasRevenue,
    required this.houseRevenue,
  });

  factory PlatformReport({
    required int agents,
    required int users,
    required int cycles,
    required double saasRevenue,
    required double houseRevenue,
  }) = _PlatformReportImpl;

  factory PlatformReport.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlatformReport(
      agents: jsonSerialization['agents'] as int,
      users: jsonSerialization['users'] as int,
      cycles: jsonSerialization['cycles'] as int,
      saasRevenue: (jsonSerialization['saasRevenue'] as num).toDouble(),
      houseRevenue: (jsonSerialization['houseRevenue'] as num).toDouble(),
    );
  }

  int agents;

  int users;

  int cycles;

  double saasRevenue;

  double houseRevenue;

  /// Returns a shallow copy of this [PlatformReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlatformReport copyWith({
    int? agents,
    int? users,
    int? cycles,
    double? saasRevenue,
    double? houseRevenue,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformReport',
      'agents': agents,
      'users': users,
      'cycles': cycles,
      'saasRevenue': saasRevenue,
      'houseRevenue': houseRevenue,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformReport',
      'agents': agents,
      'users': users,
      'cycles': cycles,
      'saasRevenue': saasRevenue,
      'houseRevenue': houseRevenue,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlatformReportImpl extends PlatformReport {
  _PlatformReportImpl({
    required int agents,
    required int users,
    required int cycles,
    required double saasRevenue,
    required double houseRevenue,
  }) : super._(
         agents: agents,
         users: users,
         cycles: cycles,
         saasRevenue: saasRevenue,
         houseRevenue: houseRevenue,
       );

  /// Returns a shallow copy of this [PlatformReport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlatformReport copyWith({
    int? agents,
    int? users,
    int? cycles,
    double? saasRevenue,
    double? houseRevenue,
  }) {
    return PlatformReport(
      agents: agents ?? this.agents,
      users: users ?? this.users,
      cycles: cycles ?? this.cycles,
      saasRevenue: saasRevenue ?? this.saasRevenue,
      houseRevenue: houseRevenue ?? this.houseRevenue,
    );
  }
}
