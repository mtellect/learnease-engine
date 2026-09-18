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

/// One transparent ranking reason, e.g. "Teaches Mathematics".
abstract class DemoTutorReason
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoTutorReason._({required this.text});

  factory DemoTutorReason({required String text}) = _DemoTutorReasonImpl;

  factory DemoTutorReason.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoTutorReason(text: jsonSerialization['text'] as String);
  }

  /// Human-readable reason shown under the tutor card (5.2: no black box).
  String text;

  /// Returns a shallow copy of this [DemoTutorReason]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoTutorReason copyWith({String? text});
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoTutorReason',
      'text': text,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoTutorReason',
      'text': text,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoTutorReasonImpl extends DemoTutorReason {
  _DemoTutorReasonImpl({required String text}) : super._(text: text);

  /// Returns a shallow copy of this [DemoTutorReason]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoTutorReason copyWith({String? text}) {
    return DemoTutorReason(text: text ?? this.text);
  }
}
