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

abstract class TutorSlotOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorSlotOption._({
    required this.id,
    required this.label,
  });

  factory TutorSlotOption({
    required String id,
    required String label,
  }) = _TutorSlotOptionImpl;

  factory TutorSlotOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorSlotOption(
      id: jsonSerialization['id'] as String,
      label: jsonSerialization['label'] as String,
    );
  }

  String id;

  String label;

  /// Returns a shallow copy of this [TutorSlotOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorSlotOption copyWith({
    String? id,
    String? label,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorSlotOption',
      'id': id,
      'label': label,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorSlotOption',
      'id': id,
      'label': label,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorSlotOptionImpl extends TutorSlotOption {
  _TutorSlotOptionImpl({
    required String id,
    required String label,
  }) : super._(
         id: id,
         label: label,
       );

  /// Returns a shallow copy of this [TutorSlotOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorSlotOption copyWith({
    String? id,
    String? label,
  }) {
    return TutorSlotOption(
      id: id ?? this.id,
      label: label ?? this.label,
    );
  }
}
