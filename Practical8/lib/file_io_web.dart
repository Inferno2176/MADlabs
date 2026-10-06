import 'dart:js_interop';

import 'package:flutter/foundation.dart';
import 'package:web/web.dart' as web;

const bool isWebPlatform = true;
const String _sampleFileKey = 'madl_file_io.sample.txt';

Future<String> loadSampleFile() async {
  try {
    debugPrint('Browser storage: localStorage');
    final storedContent = web.window.localStorage.getItem(_sampleFileKey);
    if (storedContent != null) {
      return storedContent;
    }

    const sampleContent = 'Hello Flutter!';
    web.window.localStorage.setItem(_sampleFileKey, sampleContent);
    return sampleContent;
  } catch (error) {
    throw Exception('Could not access sample.txt in browser storage: $error');
  }
}

Future<void> downloadSampleFile(String content) async {
  final blob = web.Blob(
    [content.toJS].toJS,
    web.BlobPropertyBag(type: 'text/plain'),
  );
  final downloadUrl = web.URL.createObjectURL(blob);
  final link = web.HTMLAnchorElement()
    ..href = downloadUrl
    ..download = 'sample.txt';

  link.click();
  web.URL.revokeObjectURL(downloadUrl);
}
