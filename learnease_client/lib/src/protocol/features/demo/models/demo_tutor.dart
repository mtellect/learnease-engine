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
import '../../../features/demo/models/demo_tutor_reason.dart' as _ifc0b4fo;

/// A ranked tutor candidate for a demo slot.
abstract class DemoTutor
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  DemoTutor._({
    required this.id,
    required this.name,
    required this.subjectCodes,
    required this.rating,
    required this.reasons,
  });

  factory DemoTutor({
    required String id,
    required String name,
    required List<String> subjectCodes,
    required double rating,
    required List<_ifc0b4fo.DemoTutorReason> reasons,
  }) = _DemoTutorImpl;

  factory DemoTutor.fromJson(Map<String, dynamic> jsonSerialization) {
    return DemoTutor(
      id: jsonSerialization['id'] as String,
      name: jsonSerialization['name'] as String,
      subjectCodes: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['subjectCodes'],
      ),
      rating: (jsonSerialization['rating'] as num).toDouble(),
      reasons: _iroxbj0d.Protocol()
          .deserialize<List<_ifc0b4fo.DemoTutorReason>>(
            jsonSerialization['reasons'],
          ),
    );
  }

  /// Stable tutor id (stub).
  String id;

  /// Display name, e.g. "Jane".
  String name;

  /// Subjects this tutor teaches, by subject code.
  List<String> subjectCodes;

  /// Aggregate rating, e.g. 4.8 (Q18 aggregates only).
  double rating;

  /// Transparent ranking breakdown, highest first.
  List<_ifc0b4fo.DemoTutorReason> reasons;

  /// Returns a shallow copy of this [DemoTutor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  DemoTutor copyWith({
    String? id,
    String? name,
    List<String>? subjectCodes,
    double? rating,
    List<_ifc0b4fo.DemoTutorReason>? reasons,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'DemoTutor',
      'id': id,
      'name': name,
      'subjectCodes': subjectCodes.toJson(),
      'rating': rating,
      'reasons': reasons.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'DemoTutor',
      'id': id,
      'name': name,
      'subjectCodes': subjectCodes.toJson(),
      'rating': rating,
      'reasons': reasons.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _DemoTutorImpl extends DemoTutor {
  _DemoTutorImpl({
    required String id,
    required String name,
    required List<String> subjectCodes,
    required double rating,
    required List<_ifc0b4fo.DemoTutorReason> reasons,
  }) : super._(
         id: id,
         name: name,
         subjectCodes: subjectCodes,
         rating: rating,
         reasons: reasons,
       );

  /// Returns a shallow copy of this [DemoTutor]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  DemoTutor copyWith({
    String? id,
    String? name,
    List<String>? subjectCodes,
    double? rating,
    List<_ifc0b4fo.DemoTutorReason>? reasons,
  }) {
    return DemoTutor(
      id: id ?? this.id,
      name: name ?? this.name,
      subjectCodes: subjectCodes ?? this.subjectCodes.map((e0) => e0).toList(),
      rating: rating ?? this.rating,
      reasons: reasons ?? this.reasons.map((e0) => e0.copyWith()).toList(),
    );
  }
}
