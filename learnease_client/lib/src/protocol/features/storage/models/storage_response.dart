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

abstract class StorageResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  StorageResponse._({
    required this.path,
    required this.publicUrl,
  });

  factory StorageResponse({
    required String path,
    required String publicUrl,
  }) = _StorageResponseImpl;

  factory StorageResponse.fromJson(Map<String, dynamic> jsonSerialization) {
    return StorageResponse(
      path: jsonSerialization['path'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String,
    );
  }

  String path;

  String publicUrl;

  /// Returns a shallow copy of this [StorageResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  StorageResponse copyWith({
    String? path,
    String? publicUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'StorageResponse',
      'path': path,
      'publicUrl': publicUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'StorageResponse',
      'path': path,
      'publicUrl': publicUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _StorageResponseImpl extends StorageResponse {
  _StorageResponseImpl({
    required String path,
    required String publicUrl,
  }) : super._(
         path: path,
         publicUrl: publicUrl,
       );

  /// Returns a shallow copy of this [StorageResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  StorageResponse copyWith({
    String? path,
    String? publicUrl,
  }) {
    return StorageResponse(
      path: path ?? this.path,
      publicUrl: publicUrl ?? this.publicUrl,
    );
  }
}
