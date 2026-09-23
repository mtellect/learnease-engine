import 'dart:typed_data';
import 'package:mime/mime.dart';
import 'package:serverpod/serverpod.dart';
import '../../../generated/protocol.dart';
import '../services/file_storage_service.dart';

/// RPC Endpoint for file storage operations.
/// Supports upload via server-side put or direct client-side presigned URLs.
class StorageEndpoint extends Endpoint {
  @override
  bool get requireLogin => true;

  /// Uploads a file to the configured storage provider and returns
  /// both the internal path and the public-facing URL.
  Future<StorageResponse> uploadFile(
    Session session,
    String fileName,
    ByteData bytes, {
    String? folder,
    String? contentType,
  }) async {
    final uint8List = bytes.buffer.asUint8List();
    final path = await FileStorageService.instance.uploadFile(
      fileName: fileName,
      bytes: uint8List,
      folder: folder,
      contentType: contentType,
    );
    final publicUrl = await FileStorageService.instance.getPublicUrl(path);
    return StorageResponse(path: path, publicUrl: publicUrl);
  }

  /// Returns a public URL for a given storage path.
  Future<String> getPublicUrl(Session session, String path) async {
    return await FileStorageService.instance.getPublicUrl(path);
  }

  /// Deletes a file from storage by its path key.
  Future<bool> deleteFile(Session session, String path) async {
    await FileStorageService.instance.deleteFile(path);
    return true;
  }

  /// Batch uploads files by key, returning key → url mapping.
  Future<Map<String, String>> uploadFiles(
    Session session,
    Map<String, ByteData> files, {
    String? folder,
  }) async {
    final urls = <String, String>{};
    for (final entry in files.entries) {
      final bytes = entry.value.buffer.asUint8List();
      final path = await FileStorageService.instance.uploadFile(
        fileName: entry.key,
        bytes: bytes,
        folder: folder,
        contentType: lookupMimeType(entry.key),
      );
      urls[entry.key] = await FileStorageService.instance.getPublicUrl(path);
    }
    return urls;
  }

  /// Returns presigned URLs for direct client-side uploads.
  Future<Map<String, PresignedUrlResponse>> getUploadUrls(
    Session session,
    List<String> fileNames, {
    String? folder,
  }) async {
    final result = <String, PresignedUrlResponse>{};
    for (final fileName in fileNames) {
      final path = folder != null ? '$folder/$fileName' : fileName;
      final uploadUrl = await FileStorageService.instance.getPresignedUrl(path);
      final publicUrl = await FileStorageService.instance.getPublicUrl(path);
      result[fileName] = PresignedUrlResponse(
        path: path,
        uploadUrl: uploadUrl,
        publicUrl: publicUrl,
      );
    }
    return result;
  }
}
