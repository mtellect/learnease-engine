import 'dart:typed_data';
import 'package:mime/mime.dart';
import 'package:minio/minio.dart';
import 'i_file_storage_service.dart';
import '../models/minio_config.dart';

/// Sanitize a string to a URL-safe segment (letters, digits, `.`, `-`, `_`).
String _toSafeSegment(String s) =>
    s.replaceAll(RegExp(r'\s+'), '_').replaceAll(RegExp(r'[^\w.\-]'), '_');

/// [IFileStorageService] implementation backed by MinIO.
class MinioStorageService implements IFileStorageService {
  final MinioConfig config;
  late final Minio _client;
  late final Minio _presignClient;

  MinioStorageService(this.config) {
    _client = Minio(
      endPoint: config.endpoint,
      port: config.port,
      accessKey: config.accessKey,
      secretKey: config.secretKey,
      useSSL: config.useSSL,
    );

    // Presigned URLs are returned directly to mobile devices, which cannot
    // reach the internal Docker service name ([config.endpoint]). Sign against
    // an externally reachable host so client uploads resolve correctly.
    _presignClient = Minio(
      endPoint: config.presignEndpoint ?? config.endpoint,
      port: config.presignPort ?? config.port,
      accessKey: config.accessKey,
      secretKey: config.secretKey,
      useSSL: config.presignUseSSL ?? config.useSSL,
    );
  }

  @override
  Future<void> init() async {
    try {
      final exists = await _client.bucketExists(config.bucket);
      if (!exists) {
        await _client.makeBucket(config.bucket);
      }

      // Ensure the bucket has public read access so public URLs work.
      final policy = {
        "Version": "2012-10-17",
        "Statement": [
          {
            "Effect": "Allow",
            "Principal": {
              "AWS": ["*"],
            },
            "Action": ["s3:GetObject"],
            "Resource": ["arn:aws:s3:::${config.bucket}/*"],
          },
        ],
      };
      await _client.setBucketPolicy(config.bucket, policy);
    } catch (e) {
      throw Exception('Failed to initialize storage: $e');
    }
  }

  @override
  Future<String> uploadFile({
    required String fileName,
    required Uint8List bytes,
    String? folder,
    String? contentType,
  }) async {
    try {
      final safeName = _toSafeSegment(fileName);
      final safeFolder = folder
          ?.split('/')
          .map((s) => _toSafeSegment(s))
          .join('/');
      final path = safeFolder != null ? '$safeFolder/$safeName' : safeName;

      final resolvedType = contentType ?? lookupMimeType(safeName);

      await _client.putObject(
        config.bucket,
        path,
        Stream.value(bytes),
        size: bytes.length,
        metadata: resolvedType == null ? null : {'Content-Type': resolvedType},
      );
      return path;
    } catch (e) {
      throw Exception('Failed to upload file: $e');
    }
  }

  @override
  Future<String> getPublicUrl(String path) async {
    if (config.publicBaseUrl != null) {
      return '${config.publicBaseUrl}/$path';
    }
    final protocol = config.useSSL ? 'https' : 'http';
    final portPart = (config.port == 80 || config.port == 443)
        ? ''
        : ':${config.port}';
    return '$protocol://${config.endpoint}$portPart/${config.bucket}/$path';
  }

  @override
  Future<String> getPresignedUrl(String path, {int expires = 900}) async {
    try {
      return await _presignClient.presignedPutObject(
        config.bucket,
        path,
        expires: expires,
      );
    } catch (e) {
      throw Exception('Failed to generate presigned URL: $e');
    }
  }

  @override
  Future<void> deleteFile(String path) async {
    try {
      await _client.removeObject(config.bucket, path);
    } catch (e) {
      throw Exception('Failed to delete file: $e');
    }
  }
}
