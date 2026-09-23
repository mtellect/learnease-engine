import 'dart:typed_data';
import 'package:http/http.dart' as http;
import 'package:learnease_client/learnease_client.dart';

import 'i_storage_service.dart';

/// Storage service wrapping the generated [EndpointStorage].
///
/// Uploads files via presigned URLs (HTTP PUT) to bypass the Serverpod
/// maxRequestSize limit.
class StorageService implements IStorageService {
  final EndpointStorage _storage;

  StorageService({required EndpointStorage storage}) : _storage = storage;

  @override
  Future<Map<String, String>> uploadFiles(
    Map<String, ByteData> files, {
    String? folder,
  }) async {
    if (files.isEmpty) return {};

    // 1. Ask server for presigned URLs for all filenames.
    final presignedMap = await _storage.getUploadUrls(
      files.keys.toList(),
      folder: folder,
    );

    final publicUrls = <String, String>{};

    // 2. Perform direct HTTP PUT for each file.
    for (final entry in files.entries) {
      final fileName = entry.key;
      final bytes = entry.value.buffer.asUint8List();
      final urlInfo = presignedMap[fileName];

      if (urlInfo == null) {
        throw Exception('Failed to get presigned URL for $fileName');
      }

      final response = await http.put(
        Uri.parse(urlInfo.uploadUrl),
        body: bytes,
        headers: {'Content-Type': 'application/octet-stream'},
      );

      if (response.statusCode >= 200 && response.statusCode < 300) {
        publicUrls[fileName] = urlInfo.publicUrl;
      } else {
        throw Exception(
          'Failed to upload $fileName: ${response.statusCode} - ${response.body}',
        );
      }
    }

    return publicUrls;
  }
}
