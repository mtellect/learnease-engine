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

abstract class TakeHomeQuestion
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TakeHomeQuestion._({
    required this.id,
    required this.prompt,
    required this.options,
  });

  factory TakeHomeQuestion({
    required String id,
    required String prompt,
    required List<String> options,
  }) = _TakeHomeQuestionImpl;

  factory TakeHomeQuestion.fromJson(Map<String, dynamic> jsonSerialization) {
    return TakeHomeQuestion(
      id: jsonSerialization['id'] as String,
      prompt: jsonSerialization['prompt'] as String,
      options: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['options'],
      ),
    );
  }

  String id;

  String prompt;

  List<String> options;

  /// Returns a shallow copy of this [TakeHomeQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TakeHomeQuestion copyWith({
    String? id,
    String? prompt,
    List<String>? options,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TakeHomeQuestion',
      'id': id,
      'prompt': prompt,
      'options': options.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TakeHomeQuestion',
      'id': id,
      'prompt': prompt,
      'options': options.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TakeHomeQuestionImpl extends TakeHomeQuestion {
  _TakeHomeQuestionImpl({
    required String id,
    required String prompt,
    required List<String> options,
  }) : super._(
         id: id,
         prompt: prompt,
         options: options,
       );

  /// Returns a shallow copy of this [TakeHomeQuestion]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TakeHomeQuestion copyWith({
    String? id,
    String? prompt,
    List<String>? options,
  }) {
    return TakeHomeQuestion(
      id: id ?? this.id,
      prompt: prompt ?? this.prompt,
      options: options ?? this.options.map((e0) => e0).toList(),
    );
  }
}
