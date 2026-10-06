import 'package:flutter/material.dart';

import 'file_io_native.dart' if (dart.library.js_interop) 'file_io_web.dart'
    as file_io;

void main() {
  runApp(const FileIoApp());
}

class FileIoApp extends StatelessWidget {
  const FileIoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter File I/O',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF176B5B)),
        useMaterial3: true,
      ),
      home: const FileContentPage(),
    );
  }
}

Future<String> loadSampleFile() => file_io.loadSampleFile();

class FileContentPage extends StatefulWidget {
  const FileContentPage({super.key, this.fileContent});

  final Future<String>? fileContent;

  @override
  State<FileContentPage> createState() => _FileContentPageState();
}

class _FileContentPageState extends State<FileContentPage> {
  late Future<String> _fileContent;

  @override
  void initState() {
    super.initState();
    _fileContent = widget.fileContent ?? loadSampleFile();
  }

  void _reloadFile() {
    setState(() {
      _fileContent = loadSampleFile();
    });
  }

  Future<void> _downloadSampleFile() async {
    try {
      await file_io.downloadSampleFile(await _fileContent);
    } catch (error) {
      debugPrint('Could not download sample.txt: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('File I/O'),
        actions: [
          if (file_io.isWebPlatform)
            IconButton(
              onPressed: _downloadSampleFile,
              tooltip: 'Download sample.txt',
              icon: const Icon(Icons.download),
            ),
          IconButton(
            onPressed: _reloadFile,
            tooltip: 'Reload file',
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 560),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: FutureBuilder<String>(
              future: _fileContent,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const CircularProgressIndicator();
                }
                if (snapshot.hasError) {
                  return Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      const Icon(Icons.error_outline, size: 32),
                      const SizedBox(height: 12),
                      Text(
                        snapshot.error.toString(),
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 12),
                      FilledButton.icon(
                        onPressed: _reloadFile,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Try again'),
                      ),
                    ],
                  );
                }

                return Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surfaceContainerLow,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(
                      color: Theme.of(context).colorScheme.outlineVariant,
                    ),
                  ),
                  child: SelectableText(
                    snapshot.data ?? '',
                    style: Theme.of(context).textTheme.bodyLarge,
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
