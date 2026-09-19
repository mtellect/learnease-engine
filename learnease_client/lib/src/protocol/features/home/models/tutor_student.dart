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

abstract class TutorStudent
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  TutorStudent._({
    required this.name,
    required this.subjects,
    required this.lastActiveAt,
  });

  factory TutorStudent({
    required String name,
    required List<String> subjects,
    required DateTime lastActiveAt,
  }) = _TutorStudentImpl;

  factory TutorStudent.fromJson(Map<String, dynamic> jsonSerialization) {
    return TutorStudent(
      name: jsonSerialization['name'] as String,
      subjects: _iroxbj0d.Protocol().deserialize<List<String>>(
        jsonSerialization['subjects'],
      ),
      lastActiveAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['lastActiveAt'],
      ),
    );
  }

  String name;

  List<String> subjects;

  DateTime lastActiveAt;

  /// Returns a shallow copy of this [TutorStudent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  TutorStudent copyWith({
    String? name,
    List<String>? subjects,
    DateTime? lastActiveAt,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'TutorStudent',
      'name': name,
      'subjects': subjects.toJson(),
      'lastActiveAt': lastActiveAt.toJson(),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'TutorStudent',
      'name': name,
      'subjects': subjects.toJson(),
      'lastActiveAt': lastActiveAt.toJson(),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _TutorStudentImpl extends TutorStudent {
  _TutorStudentImpl({
    required String name,
    required List<String> subjects,
    required DateTime lastActiveAt,
  }) : super._(
         name: name,
         subjects: subjects,
         lastActiveAt: lastActiveAt,
       );

  /// Returns a shallow copy of this [TutorStudent]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  TutorStudent copyWith({
    String? name,
    List<String>? subjects,
    DateTime? lastActiveAt,
  }) {
    return TutorStudent(
      name: name ?? this.name,
      subjects: subjects ?? this.subjects.map((e0) => e0).toList(),
      lastActiveAt: lastActiveAt ?? this.lastActiveAt,
    );
  }
}
