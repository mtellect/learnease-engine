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

abstract class CsvExport
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  CsvExport._({
    required this.filename,
    required this.content,
    required this.rowCount,
  });

  factory CsvExport({
    required String filename,
    required String content,
    required int rowCount,
  }) = _CsvExportImpl;

  factory CsvExport.fromJson(Map<String, dynamic> jsonSerialization) {
    return CsvExport(
      filename: jsonSerialization['filename'] as String,
      content: jsonSerialization['content'] as String,
      rowCount: jsonSerialization['rowCount'] as int,
    );
  }

  String filename;

  String content;

  int rowCount;

  /// Returns a shallow copy of this [CsvExport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  CsvExport copyWith({
    String? filename,
    String? content,
    int? rowCount,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'CsvExport',
      'filename': filename,
      'content': content,
      'rowCount': rowCount,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'CsvExport',
      'filename': filename,
      'content': content,
      'rowCount': rowCount,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _CsvExportImpl extends CsvExport {
  _CsvExportImpl({
    required String filename,
    required String content,
    required int rowCount,
  }) : super._(
         filename: filename,
         content: content,
         rowCount: rowCount,
       );

  /// Returns a shallow copy of this [CsvExport]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  CsvExport copyWith({
    String? filename,
    String? content,
    int? rowCount,
  }) {
    return CsvExport(
      filename: filename ?? this.filename,
      content: content ?? this.content,
      rowCount: rowCount ?? this.rowCount,
    );
  }
}
