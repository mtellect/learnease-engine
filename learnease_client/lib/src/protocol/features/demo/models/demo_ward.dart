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

/// A parent's child (ward stub; Sprint 1 provisions from ward profiles).
/// One ward per child profile on the parent account.
abstract class DemoWard
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoWard._({
    required this.id,
    required this.name,
  });

  factory DemoWard({
    required String id,
    required String name,
  }) = _DemoWardImpl;

  factory DemoWard.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoWard(
      id: jsonSerialization['id'] as String,
      name: jsonSerialization['name'] as String,
    );
  }

  /// Stable ward id (stub).
  String id;

  /// Display name, e.g. "Kid 1".
  String name;

  /// Returns a shallow copy of this [DemoWard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoWard copyWith({
    String? id,
    String? name,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoWard',
      'id': id,
      'name': name,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoWard',
      'id': id,
      'name': name,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoWardImpl extends DemoWard {
  _DemoWardImpl({
    required String id,
    required String name,
  }) : super._(
         id: id,
         name: name,
       );

  /// Returns a shallow copy of this [DemoWard]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoWard copyWith({
    String? id,
    String? name,
  }) {
    return DemoWard(
      id: id ?? this.id,
      name: name ?? this.name,
    );
  }
}
