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

abstract class AgentSubjectOption
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentSubjectOption._({
    required this.code,
    required this.name,
  });

  factory AgentSubjectOption({
    required String code,
    required String name,
  }) = _AgentSubjectOptionImpl;

  factory AgentSubjectOption.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentSubjectOption(
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
    );
  }

  String code;

  String name;

  /// Returns a shallow copy of this [AgentSubjectOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentSubjectOption copyWith({
    String? code,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentSubjectOption',
      'code': code,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentSubjectOption',
      'code': code,
      'name': name,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AgentSubjectOptionImpl extends AgentSubjectOption {
  _AgentSubjectOptionImpl({
    required String code,
    required String name,
  }) : super._(
         code: code,
         name: name,
       );

  /// Returns a shallow copy of this [AgentSubjectOption]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentSubjectOption copyWith({
    String? code,
    String? name,
  }) {
    return AgentSubjectOption(
      code: code ?? this.code,
      name: name ?? this.name,
    );
  }
}
