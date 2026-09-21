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

abstract class RecordingPolicy
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  RecordingPolicy._({
    required this.demoRetentionDays,
    required this.cycleRetentionDays,
  });

  factory RecordingPolicy({
    required int demoRetentionDays,
    required int cycleRetentionDays,
  }) = _RecordingPolicyImpl;

  factory RecordingPolicy.fromJson(Map<String, dynamic> jsonSerialization) {
    return RecordingPolicy(
      demoRetentionDays: jsonSerialization['demoRetentionDays'] as int,
      cycleRetentionDays: jsonSerialization['cycleRetentionDays'] as int,
    );
  }

  int demoRetentionDays;

  int cycleRetentionDays;

  /// Returns a shallow copy of this [RecordingPolicy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  RecordingPolicy copyWith({
    int? demoRetentionDays,
    int? cycleRetentionDays,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'RecordingPolicy',
      'demoRetentionDays': demoRetentionDays,
      'cycleRetentionDays': cycleRetentionDays,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'RecordingPolicy',
      'demoRetentionDays': demoRetentionDays,
      'cycleRetentionDays': cycleRetentionDays,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _RecordingPolicyImpl extends RecordingPolicy {
  _RecordingPolicyImpl({
    required int demoRetentionDays,
    required int cycleRetentionDays,
  }) : super._(
         demoRetentionDays: demoRetentionDays,
         cycleRetentionDays: cycleRetentionDays,
       );

  /// Returns a shallow copy of this [RecordingPolicy]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  RecordingPolicy copyWith({
    int? demoRetentionDays,
    int? cycleRetentionDays,
  }) {
    return RecordingPolicy(
      demoRetentionDays: demoRetentionDays ?? this.demoRetentionDays,
      cycleRetentionDays: cycleRetentionDays ?? this.cycleRetentionDays,
    );
  }
}
