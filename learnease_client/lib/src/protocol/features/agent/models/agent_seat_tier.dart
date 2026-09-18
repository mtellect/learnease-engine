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

abstract class AgentSeatTier
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  AgentSeatTier._({
    required this.id,
    required this.name,
    required this.price,
    required this.maxStudents,
    required this.maxTutors,
    required this.features,
  });

  factory AgentSeatTier({
    required String id,
    required String name,
    required int price,
    required int maxStudents,
    required int maxTutors,
    required List<String> features,
  }) = _AgentSeatTierImpl;

  factory AgentSeatTier.fromJson(Map<String, dynamic> jsonSerialization) {
    return AgentSeatTier(
      id: jsonSerialization['id'] as String,
      name: jsonSerialization['name'] as String,
      price: jsonSerialization['price'] as int,
      maxStudents: jsonSerialization['maxStudents'] as int,
      maxTutors: jsonSerialization['maxTutors'] as int,
      features: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['features'],
      ),
    );
  }

  String id;

  String name;

  int price;

  int maxStudents;

  int maxTutors;

  List<String> features;

  /// Returns a shallow copy of this [AgentSeatTier]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  AgentSeatTier copyWith({
    String? id,
    String? name,
    int? price,
    int? maxStudents,
    int? maxTutors,
    List<String>? features,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'AgentSeatTier',
      'id': id,
      'name': name,
      'price': price,
      'maxStudents': maxStudents,
      'maxTutors': maxTutors,
      'features': features.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'AgentSeatTier',
      'id': id,
      'name': name,
      'price': price,
      'maxStudents': maxStudents,
      'maxTutors': maxTutors,
      'features': features.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _AgentSeatTierImpl extends AgentSeatTier {
  _AgentSeatTierImpl({
    required String id,
    required String name,
    required int price,
    required int maxStudents,
    required int maxTutors,
    required List<String> features,
  }) : super._(
         id: id,
         name: name,
         price: price,
         maxStudents: maxStudents,
         maxTutors: maxTutors,
         features: features,
       );

  /// Returns a shallow copy of this [AgentSeatTier]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  AgentSeatTier copyWith({
    String? id,
    String? name,
    int? price,
    int? maxStudents,
    int? maxTutors,
    List<String>? features,
  }) {
    return AgentSeatTier(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      maxStudents: maxStudents ?? this.maxStudents,
      maxTutors: maxTutors ?? this.maxTutors,
      features: features ?? this.features.map((e0) => e0).toList(),
    );
  }
}
