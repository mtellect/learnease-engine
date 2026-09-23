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

abstract class PresignedUrlResponse
    implements _isc.SerializableModel, _isc.ProtocolSerialization {
  PresignedUrlResponse._({
    required this.path,
    required this.uploadUrl,
    required this.publicUrl,
  });

  factory PresignedUrlResponse({
    required String path,
    required String uploadUrl,
    required String publicUrl,
  }) = _PresignedUrlResponseImpl;

  factory PresignedUrlResponse.fromJson(
    Map<String, dynamic> jsonSerialization,
  ) {
    return PresignedUrlResponse(
      path: jsonSerialization['path'] as String,
      uploadUrl: jsonSerialization['uploadUrl'] as String,
      publicUrl: jsonSerialization['publicUrl'] as String,
    );
  }

  String path;

  String uploadUrl;

  String publicUrl;

  /// Returns a shallow copy of this [PresignedUrlResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  PresignedUrlResponse copyWith({
    String? path,
    String? uploadUrl,
    String? publicUrl,
  });
  @override
  Map<String, dynamic> toJson() {
    return {
      '__className__': 'PresignedUrlResponse',
      'path': path,
      'uploadUrl': uploadUrl,
      'publicUrl': publicUrl,
    };
  }

  @override
  Map<String, dynamic> toJsonForProtocol() {
    return {
      '__className__': 'PresignedUrlResponse',
      'path': path,
      'uploadUrl': uploadUrl,
      'publicUrl': publicUrl,
    };
  }

  @override
  String toString() {
    return _isc.SerializationManager.encode(this);
  }
}

class _PresignedUrlResponseImpl extends PresignedUrlResponse {
  _PresignedUrlResponseImpl({
    required String path,
    required String uploadUrl,
    required String publicUrl,
  }) : super._(
         path: path,
         uploadUrl: uploadUrl,
         publicUrl: publicUrl,
       );

  /// Returns a shallow copy of this [PresignedUrlResponse]
  /// with some or all fields replaced by the given arguments.
  @_isc.useResult
  @override
  PresignedUrlResponse copyWith({
    String? path,
    String? uploadUrl,
    String? publicUrl,
  }) {
    return PresignedUrlResponse(
      path: path ?? this.path,
      uploadUrl: uploadUrl ?? this.uploadUrl,
      publicUrl: publicUrl ?? this.publicUrl,
    );
  }
}
