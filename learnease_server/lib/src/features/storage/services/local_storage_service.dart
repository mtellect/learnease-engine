import 'dart:io';
import 'dart:typed_data';
import 'package:path/path.dart' as p;
import 'i_file_storage_service.dart';

/// Sanitize a string to a URL-safe segment.
String _toSafeSegment(String s) =>
    s.replaceAll(RegExp(r'\s+'), '_').replaceAll(RegExp(r'[^\w.\-]'), '_');

/// [IFileStorageService] implementation that saves files to the local disk.
/// Useful for development or on-premise deployments without object storage.
class LocalFileStorageService implements IFileStorageService {
  final String baseDir;
  final String baseUrl;

  LocalFileStorageService({
    required this.baseDir,
    required this.baseUrl,
  });

  @override
  Future<void> init() async {
    final dir = Directory(baseDir);
    if (!dir.existsSync()) {
      await dir.create(recursive: true);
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
    final subPath = safeFolder != null
        ? p.join(safeFolder, safeName)
        : safeName;
    final fullPath = p.join(baseDir, subPath);

    final file = File(fullPath);
    if (!file.parent.existsSync()) {
      file.parent.createSync(recursive: true);
    }

    await file.writeAsBytes(bytes);
    return subPath;
  }

  @override
  Future<String> getPublicUrl(String path) async {
    return '$baseUrl/$path';
  }

  @override
  Future<String> getPresignedUrl(String path, {int expires = 900}) async {
    // Local storage has no bucket auth/signing — the upload target is the
    // public URL. Files are uploaded server-side via [uploadFile] in local mode.
    return '$baseUrl/$path';
  }

  @override
  Future<void> deleteFile(String path) async {
    final fullPath = p.join(baseDir, path);
    final file = File(fullPath);
    if (file.existsSync()) {
      await file.delete();
    }
  }
}
