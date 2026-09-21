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
import '../../../features/ledger/models/ledger_posting.dart' as _izr7z1tc;

abstract class LedgerEntry
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  LedgerEntry._({
    required this.id,
    required this.description,
    this.sourceTag,
    required this.createdAt,
    required this.postings,
  });

  factory LedgerEntry({
    required String id,
    required String description,
    String? sourceTag,
    required DateTime createdAt,
    required List<_izr7z1tc.LedgerPosting> postings,
  }) = _LedgerEntryImpl;

  factory LedgerEntry.fromJson(Map<String, dynamic> jsonSerialization) {
    return LedgerEntry(
      id: jsonSerialization['id'] as String,
      description: jsonSerialization['description'] as String,
      sourceTag: jsonSerialization['sourceTag'] as String?,
      createdAt: _isc.DateTimeJsonExtension.fromJson(
        jsonSerialization['createdAt'],
      ),
      postings: _iroxbj0d.Protocol().deserialize<List<_izr7z1tc.LedgerPosting>>(
        jsonSerialization['postings'],
      ),
    );
  }

  String id;

  String description;

  String? sourceTag;

  DateTime createdAt;

  List<_izr7z1tc.LedgerPosting> postings;

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  LedgerEntry copyWith({
    String? id,
    String? description,
    String? sourceTag,
    DateTime? createdAt,
    List<_izr7z1tc.LedgerPosting>? postings,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'LedgerEntry',
      'id': id,
      'description': description,
      if (sourceTag != null) 'sourceTag': sourceTag,
      'createdAt': createdAt.toJson(),
      'postings': postings.toJson(valueToJson: (v) => v.toJson()),
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'LedgerEntry',
      'id': id,
      'description': description,
      if (sourceTag != null) 'sourceTag': sourceTag,
      'createdAt': createdAt.toJson(),
      'postings': postings.toJson(valueToJson: (v) => v.toJsonForProtocol()),
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _Undefined {}

class _LedgerEntryImpl extends LedgerEntry {
  _LedgerEntryImpl({
    required String id,
    required String description,
    String? sourceTag,
    required DateTime createdAt,
    required List<_izr7z1tc.LedgerPosting> postings,
  }) : super._(
         id: id,
         description: description,
         sourceTag: sourceTag,
         createdAt: createdAt,
         postings: postings,
       );

  /// Returns a shallow copy of this [LedgerEntry]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  LedgerEntry copyWith({
    String? id,
    String? description,
    Object? sourceTag = _Undefined,
    DateTime? createdAt,
    List<_izr7z1tc.LedgerPosting>? postings,
  }) {
    return LedgerEntry(
      id: id ?? this.id,
      description: description ?? this.description,
      sourceTag: sourceTag is String? ? sourceTag : this.sourceTag,
      createdAt: createdAt ?? this.createdAt,
      postings: postings ?? this.postings.map((e0) => e0.copyWith()).toList(),
    );
  }
}
