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

abstract class DiscountDecision
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DiscountDecision._({
    required this.allowed,
    required this.reason,
  });

  factory DiscountDecision({
    required bool allowed,
    required String reason,
  }) = _DiscountDecisionImpl;

  factory DiscountDecision.fromJson(Map<String, dynamic> jsonSerialization) {
    return DiscountDecision(
      allowed: _isc.BoolJsonExtension.fromJson(jsonSerialization['allowed']),
      reason: jsonSerialization['reason'] as String,
    );
  }

  bool allowed;

  String reason;

  /// Returns a shallow copy of this [DiscountDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DiscountDecision copyWith({
    bool? allowed,
    String? reason,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DiscountDecision',
      'allowed': allowed,
      'reason': reason,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DiscountDecision',
      'allowed': allowed,
      'reason': reason,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DiscountDecisionImpl extends DiscountDecision {
  _DiscountDecisionImpl({
    required bool allowed,
    required String reason,
  }) : super._(
         allowed: allowed,
         reason: reason,
       );

  /// Returns a shallow copy of this [DiscountDecision]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DiscountDecision copyWith({
    bool? allowed,
    String? reason,
  }) {
    return DiscountDecision(
      allowed: allowed ?? this.allowed,
      reason: reason ?? this.reason,
    );
  }
}
