import 'dart:typed_data';

/// Abstract interface for file storage.
/// Allows switching between Local, MinIO, or AWS S3 providers transparently.
abstract class IFileStorageService {
  /// Initializes the storage provider (e.g., creates buckets if they don't exist).
  Future<void> init();

  /// Uploads a file and returns the storage path (object key).
  Future<String> uploadFile({
    required String fileName,
    required Uint8List bytes,
    String? folder,
    String? contentType,
  });

  /// Returns a public-facing URL for the given storage path.
  Future<String> getPublicUrl(String path);

  /// Generates a presigned URL for direct client-side uploads.
  Future<String> getPresignedUrl(String path, {int expires = 900});

  /// Deletes a file from storage by its path.
  Future<void> deleteFile(String path);
}
