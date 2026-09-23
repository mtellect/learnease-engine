/// Configuration for AWS S3 object storage.
class AWSS3Config {
  final String accessKey;
  final String secretKey;
  final String bucket;
  final String region;
  final bool useSSL;

  AWSS3Config({
    required this.accessKey,
    required this.secretKey,
    required this.bucket,
    this.region = 'us-east-1',
    this.useSSL = true,
  });

  /// AWS S3 endpoint follows a standard pattern.
  String get endpoint => 's3.$region.amazonaws.com';
}
