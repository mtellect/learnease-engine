import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:web/web.dart' as web;

/// Saves [content] as [filename] on web via a Blob download.
///
/// On other platforms the CSV is copied to the clipboard instead, so export
/// never silently fails outside the browser (POC ch.13.1).
Future<void> downloadCsv({
  required String filename,
  required String content,
}) async {
  if (kIsWeb) {
    final blob = web.Blob( 
      [content.toJS].toJS,
      web.BlobPropertyBag(type: 'text/csv'),
    );
    final url = web.URL.createObjectURL(blob);
    final anchor = web.HTMLAnchorElement()
      ..href = url
      ..download = filename;
    web.document.body?.append(anchor);
    anchor.click();
    anchor.remove();
    web.URL.revokeObjectURL(url);
    return;
  }
  await Clipboard.setData(ClipboardData(text: content));
}
