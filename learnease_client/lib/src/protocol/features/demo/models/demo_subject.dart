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

/// A teachable subject offered for free demos.
abstract class DemoSubject
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoSubject._({
    required this.code,
    required this.name,
    required this.demosUsed,
    required this.demosMax,
  });

  factory DemoSubject({
    required String code,
    required String name,
    required int demosUsed,
    required int demosMax,
  }) = _DemoSubjectImpl;

  factory DemoSubject.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoSubject(
      code: jsonSerialization['code'] as String,
      name: jsonSerialization['name'] as String,
      demosUsed: jsonSerialization['demosUsed'] as int,
      demosMax: jsonSerialization['demosMax'] as int,
    );
  }

  /// Stable subject code, e.g. "maths".
  String code;

  /// Display name, e.g. "Mathematics".
  String name;

  /// How many demos the selected child already used for this subject.
  int demosUsed;

  /// Max free demos per child per subject (Q6: 3).
  int demosMax;

  /// Returns a shallow copy of this [DemoSubject]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoSubject copyWith({
    String? code,
    String? name,
    int? demosUsed,
    int? demosMax,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoSubject',
      'code': code,
      'name': name,
      'demosUsed': demosUsed,
      'demosMax': demosMax,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoSubject',
      'code': code,
      'name': name,
      'demosUsed': demosUsed,
      'demosMax': demosMax,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoSubjectImpl extends DemoSubject {
  _DemoSubjectImpl({
    required String code,
    required String name,
    required int demosUsed,
    required int demosMax,
  }) : super._(
         code: code,
         name: name,
         demosUsed: demosUsed,
         demosMax: demosMax,
       );

  /// Returns a shallow copy of this [DemoSubject]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoSubject copyWith({
    String? code,
    String? name,
    int? demosUsed,
    int? demosMax,
  }) {
    return DemoSubject(
      code: code ?? this.code,
      name: name ?? this.name,
      demosUsed: demosUsed ?? this.demosUsed,
      demosMax: demosMax ?? this.demosMax,
    );
  }
}
