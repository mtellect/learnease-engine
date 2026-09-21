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

abstract class PlatformSettings
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PlatformSettings._({
    required this.cycleLengthWeeks,
    required this.demoDurationMinutes,
    required this.recordingRetentionDays,
    required this.agentFloorPct,
    required this.withdrawalAutoApproveCap,
  });

  factory PlatformSettings({
    required int cycleLengthWeeks,
    required int demoDurationMinutes,
    required int recordingRetentionDays,
    required double agentFloorPct,
    required double withdrawalAutoApproveCap,
  }) = _PlatformSettingsImpl;

  factory PlatformSettings.fromJson(Map<String, dynamic> jsonSerialization) {
    return PlatformSettings(
      cycleLengthWeeks: jsonSerialization['cycleLengthWeeks'] as int,
      demoDurationMinutes: jsonSerialization['demoDurationMinutes'] as int,
      recordingRetentionDays:
          jsonSerialization['recordingRetentionDays'] as int,
      agentFloorPct: (jsonSerialization['agentFloorPct'] as num).toDouble(),
      withdrawalAutoApproveCap:
          (jsonSerialization['withdrawalAutoApproveCap'] as num).toDouble(),
    );
  }

  int cycleLengthWeeks;

  int demoDurationMinutes;

  int recordingRetentionDays;

  double agentFloorPct;

  double withdrawalAutoApproveCap;

  /// Returns a shallow copy of this [PlatformSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PlatformSettings copyWith({
    int? cycleLengthWeeks,
    int? demoDurationMinutes,
    int? recordingRetentionDays,
    double? agentFloorPct,
    double? withdrawalAutoApproveCap,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PlatformSettings',
      'cycleLengthWeeks': cycleLengthWeeks,
      'demoDurationMinutes': demoDurationMinutes,
      'recordingRetentionDays': recordingRetentionDays,
      'agentFloorPct': agentFloorPct,
      'withdrawalAutoApproveCap': withdrawalAutoApproveCap,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PlatformSettings',
      'cycleLengthWeeks': cycleLengthWeeks,
      'demoDurationMinutes': demoDurationMinutes,
      'recordingRetentionDays': recordingRetentionDays,
      'agentFloorPct': agentFloorPct,
      'withdrawalAutoApproveCap': withdrawalAutoApproveCap,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PlatformSettingsImpl extends PlatformSettings {
  _PlatformSettingsImpl({
    required int cycleLengthWeeks,
    required int demoDurationMinutes,
    required int recordingRetentionDays,
    required double agentFloorPct,
    required double withdrawalAutoApproveCap,
  }) : super._(
         cycleLengthWeeks: cycleLengthWeeks,
         demoDurationMinutes: demoDurationMinutes,
         recordingRetentionDays: recordingRetentionDays,
         agentFloorPct: agentFloorPct,
         withdrawalAutoApproveCap: withdrawalAutoApproveCap,
       );

  /// Returns a shallow copy of this [PlatformSettings]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PlatformSettings copyWith({
    int? cycleLengthWeeks,
    int? demoDurationMinutes,
    int? recordingRetentionDays,
    double? agentFloorPct,
    double? withdrawalAutoApproveCap,
  }) {
    return PlatformSettings(
      cycleLengthWeeks: cycleLengthWeeks ?? this.cycleLengthWeeks,
      demoDurationMinutes: demoDurationMinutes ?? this.demoDurationMinutes,
      recordingRetentionDays:
          recordingRetentionDays ?? this.recordingRetentionDays,
      agentFloorPct: agentFloorPct ?? this.agentFloorPct,
      withdrawalAutoApproveCap:
          withdrawalAutoApproveCap ?? this.withdrawalAutoApproveCap,
    );
  }
}
