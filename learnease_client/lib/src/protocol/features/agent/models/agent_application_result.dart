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

abstract class AgentApplicationResult
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentApplicationResult._({
    required this.applicationId,
    required this.status,
  });

  factory AgentApplicationResult({
    required String applicationId,
    required String status,
  }) = _AgentApplicationResultImpl;

  factory AgentApplicationResult.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return AgentApplicationResult(
      applicationId: jsonSerialization['applicationId'] as String,
      status: jsonSerialization['status'] as String,
    );
  }

  String applicationId;

  String status;

  /// Returns a shallow copy of this [AgentApplicationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentApplicationResult copyWith({
    String? applicationId,
    String? status,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentApplicationResult',
      'applicationId': applicationId,
      'status': status,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentApplicationResult',
      'applicationId': applicationId,
      'status': status,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AgentApplicationResultImpl extends AgentApplicationResult {
  _AgentApplicationResultImpl({
    required String applicationId,
    required String status,
  }) : super._(
         applicationId: applicationId,
         status: status,
       );

  /// Returns a shallow copy of this [AgentApplicationResult]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentApplicationResult copyWith({
    String? applicationId,
    String? status,
  }) {
    return AgentApplicationResult(
      applicationId: applicationId ?? this.applicationId,
      status: status ?? this.status,
    );
  }
}
