/// Configuration for MinIO — open-source S3-compatible object storage.
class MinioConfig {
  final String accessKey;
  final String secretKey;
  final String endpoint;
  final int port;
  final String bucket;
  final bool useSSL;
  final String? publicBaseUrl;

  /// Host usable by external clients (e.g. iOS/Android/physical devices) for
  /// direct uploads via presigned URLs. Falls back to [endpoint] when absent.
  final String? presignEndpoint;
  final int? presignPort;
  final bool? presignUseSSL;

  MinioConfig({
    required this.accessKey,
    required this.secretKey,
    required this.endpoint,
    required this.port,
    required this.bucket,
    this.useSSL = false,
    this.publicBaseUrl,
    this.presignEndpoint,
    this.presignPort,
    this.presignUseSSL,
  });
}
