import 'dart:typed_data';

/// Storage service interface for file uploads (POC ch.14.2).
///
/// Uses presigned URLs to bypass the Serverpod maxRequestSize limit.
/// The server generates the presigned URL; the client uploads directly
/// to MinIO/S3 via HTTP PUT.
abstract class IStorageService {
  /// Uploads multiple files and returns a map of filename to public URL.
  Future<Map<String, String>> uploadFiles(
    Map<String, ByteData> files, {
    String? folder,
  });
}
