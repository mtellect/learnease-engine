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

abstract class SubAgentGrant
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  SubAgentGrant._({
    required this.subAgentIdentity,
    required this.agentId,
    required this.canDiscountPct,
    required this.scopes,
  });

  factory SubAgentGrant({
    required String subAgentIdentity,
    required String agentId,
    required double canDiscountPct,
    required List<String> scopes,
  }) = _SubAgentGrantImpl;

  factory SubAgentGrant.fromJson(Map<String, dynamic> jsonSerialization) {
    return SubAgentGrant(
      subAgentIdentity: jsonSerialization['subAgentIdentity'] as String,
      agentId: jsonSerialization['agentId'] as String,
      canDiscountPct: (jsonSerialization['canDiscountPct'] as num).toDouble(),
      scopes: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['scopes'],
      ),
    );
  }

  String subAgentIdentity;

  String agentId;

  double canDiscountPct;

  List<String> scopes;

  /// Returns a shallow copy of this [SubAgentGrant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  SubAgentGrant copyWith({
    String? subAgentIdentity,
    String? agentId,
    double? canDiscountPct,
    List<String>? scopes,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'SubAgentGrant',
      'subAgentIdentity': subAgentIdentity,
      'agentId': agentId,
      'canDiscountPct': canDiscountPct,
      'scopes': scopes.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'SubAgentGrant',
      'subAgentIdentity': subAgentIdentity,
      'agentId': agentId,
      'canDiscountPct': canDiscountPct,
      'scopes': scopes.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _SubAgentGrantImpl extends SubAgentGrant {
  _SubAgentGrantImpl({
    required String subAgentIdentity,
    required String agentId,
    required double canDiscountPct,
    required List<String> scopes,
  }) : super._(
         subAgentIdentity: subAgentIdentity,
         agentId: agentId,
         canDiscountPct: canDiscountPct,
         scopes: scopes,
       );

  /// Returns a shallow copy of this [SubAgentGrant]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  SubAgentGrant copyWith({
    String? subAgentIdentity,
    String? agentId,
    double? canDiscountPct,
    List<String>? scopes,
  }) {
    return SubAgentGrant(
      subAgentIdentity: subAgentIdentity ?? this.subAgentIdentity,
      agentId: agentId ?? this.agentId,
      canDiscountPct: canDiscountPct ?? this.canDiscountPct,
      scopes: scopes ?? this.scopes.map((e0) => e0).toList(),
    );
  }
}
