import 'dart:typed_data';
import 'package:minio/minio.dart';
import 'i_file_storage_service.dart';
import '../models/aws_s3_config.dart';

/// Sanitize a string to a URL-safe segment.
String _toSafeSegment(String s) =>
    s.replaceAll(RegExp(r'\s+'), '_').replaceAll(RegExp(r'[^\w.\-]'), '_');

/// [IFileStorageService] implementation backed by AWS S3.
class AWSS3StorageService implements IFileStorageService {
  final AWSS3Config config;
  late final Minio _client;

  AWSS3StorageService(this.config) {
    _client = Minio(
      endPoint: config.endpoint,
      accessKey: config.accessKey,
      secretKey: config.secretKey,
      region: config.region,
      useSSL: config.useSSL,
    );
  }

  @override
  Future<void> init() async {
    final exists = await _client.bucketExists(config.bucket);
    if (!exists) {
      await _client.makeBucket(config.bucket);
    }
  }

  @override
  Future<String> uploadFile({
    required String fileName,
    required Uint8List bytes,
    String? folder,
    String? contentType,
  }) async {
    final safeName = _toSafeSegment(fileName);
    final safeFolder = folder
        ?.split('/')
        .map((s) => _toSafeSegment(s))
        .join('/');
    final path = safeFolder != null ? '$safeFolder/$safeName' : safeName;
    await _client.putObject(
      config.bucket,
      path,
      Stream.value(bytes),
      size: bytes.length,
    );
    return path;
  }

  @override
  Future<String> getPublicUrl(String path) async {
    return 'https://${config.bucket}.s3.${config.region}.amazonaws.com/$path';
  }

  @override
  Future<String> getPresignedUrl(String path, {int expires = 900}) async {
    return await _client.presignedPutObject(
      config.bucket,
      path,
      expires: expires,
    );
  }

  @override
  Future<void> deleteFile(String path) async {
    await _client.removeObject(config.bucket, path);
  }
}
