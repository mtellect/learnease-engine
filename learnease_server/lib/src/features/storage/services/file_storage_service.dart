import 'dart:io';
import 'package:serverpod/serverpod.dart';
import 'package:yaml/yaml.dart';
import 'aws_s3_storage_service.dart';
import 'minio_storage_service.dart';
import 'local_storage_service.dart';
import 'i_file_storage_service.dart';
import '../models/aws_s3_config.dart';
import '../models/minio_config.dart';

/// Central factory that selects the correct storage backend based on
/// the `storage:` block in the active Serverpod YAML config file.
///
/// Supported types: `minio` | `aws_s3` | `local` (default)
///
/// Example config/development.yaml:
/// ```yaml
/// storage:
///   type: minio
///   minio:
///     endpoint: localhost
///     port: 9000
///     bucket: learnease
///     useSSL: false
/// ```
///
/// Credentials go in config/passwords.yaml:
/// ```yaml
/// development:
///   minioAccessKey: 'minioadmin'
///   minioSecretKey: 'minioadmin'
/// ```
class FileStorageService {
  static IFileStorageService? _instance;

  /// Initializes the storage provider. Call once during server startup.
  static Future<void> initialize(Serverpod serverpod) async {
    final configPath = 'config/${serverpod.runMode}.yaml';
    final file = File(configPath);

    Map? storageConfig;
    if (file.existsSync()) {
      final yamlString = file.readAsStringSync();
      final yamlMap = loadYaml(yamlString);
      storageConfig = yamlMap['storage'] as Map?;
    }

    if (storageConfig == null) {
      _instance = LocalFileStorageService(
        baseDir: 'uploads',
        baseUrl: 'http://localhost:8080/uploads',
      );
      await _instance!.init();
      return;
    }

    final type = storageConfig['type'] ?? 'local';

    switch (type) {
      case 'minio':
        final minio = storageConfig['minio'] as Map;
        _instance = MinioStorageService(
          MinioConfig(
            accessKey: serverpod.getPassword('minioAccessKey') ?? '',
            secretKey: serverpod.getPassword('minioSecretKey') ?? '',
            endpoint: minio['endpoint'] ?? 'localhost',
            port: (minio['port'] as int?) ?? 9000,
            bucket: minio['bucket'] ?? 'learnease',
            useSSL: minio['useSSL'] == true,
            publicBaseUrl: minio['publicBaseUrl'],
            presignEndpoint: minio['presignEndpoint'] as String?,
            presignPort:
                (minio['presignPort'] as int?) ?? (minio['port'] as int?),
            presignUseSSL: minio['presignUseSSL'] as bool?,
          ),
        );
        break;

      case 'aws_s3':
        final s3 = storageConfig['aws_s3'] as Map;
        _instance = AWSS3StorageService(
          AWSS3Config(
            accessKey: serverpod.getPassword('awsS3AccessKey') ?? '',
            secretKey: serverpod.getPassword('awsS3SecretKey') ?? '',
            bucket: s3['bucket'] ?? '',
            region: s3['region'] ?? 'us-east-1',
            useSSL: s3['useSSL'] != false,
          ),
        );
        break;

      case 'local':
      default:
        final local = storageConfig['local'] as Map?;
        _instance = LocalFileStorageService(
          baseDir: local?['baseDir'] ?? 'uploads',
          baseUrl: local?['baseUrl'] ?? 'http://localhost:8080/uploads',
        );
        break;
    }

    await _instance!.init();
  }

  static IFileStorageService get instance {
    if (_instance == null) {
      throw StateError(
        'FileStorageService must be initialized via FileStorageService.initialize(serverpod) before use.',
      );
    }
    return _instance!;
  }
}
