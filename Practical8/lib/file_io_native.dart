import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:path_provider/path_provider.dart';

const bool isWebPlatform = false;

Future<String> loadSampleFile() async {
  try {
    final directory = await getApplicationDocumentsDirectory();
    debugPrint('Application documents directory: ${directory.path}');

    final file = File('${directory.path}/sample.txt');
    if (!await file.exists()) {
      await file.create(recursive: true);
      await file.writeAsString('Hello Flutter!');
    }

    return await file.readAsString();
  } on FileSystemException catch (error) {
    throw Exception('Could not access sample.txt: ${error.message}');
  } catch (error) {
    throw Exception('Could not load sample.txt: $error');
  }
}

Future<void> downloadSampleFile(String content) async {}
