// This is a basic Flutter widget test.
//
// To perform an interaction with a widget in your test, use the WidgetTester
// utility in the flutter_test package. For example, you can send tap and scroll
// gestures. You can also use WidgetTester to find child widgets in the widget
// tree, read text, and verify that the values of widget properties are correct.

import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:madl_file_io/main.dart';

const _pathProviderChannel = MethodChannel('plugins.flutter.io/path_provider');

void main() {
  late Directory documentsDirectory;

  setUp(() async {
    documentsDirectory = await Directory.systemTemp.createTemp('madl_file_io_');
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProviderChannel, (call) async {
      expect(call.method, 'getApplicationDocumentsDirectory');
      return documentsDirectory.path;
    });
  });

  tearDown(() async {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(_pathProviderChannel, null);
    await documentsDirectory.delete(recursive: true);
  });

  testWidgets('creates and displays sample.txt', (tester) async {
    final content = await tester.runAsync(loadSampleFile);
    final file = File('${documentsDirectory.path}/sample.txt');

    expect(await tester.runAsync(file.readAsString), 'Hello Flutter!');

    await tester.pumpWidget(
      MaterialApp(home: FileContentPage(fileContent: Future.value(content))),
    );
    await tester.pump();
    await tester.pump();

    expect(find.text('Hello Flutter!'), findsOneWidget);
  });
}
