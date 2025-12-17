import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:image_picker/image_picker.dart';

import 'package:drift_test/providers/database_provider.dart';
import 'package:logger/logger.dart';

final _log = Logger(); // Logger インスタンスの作成

// Upload screen with image picker and upload logic
// 画像選択とアップロードの UI / ロジック
class UploadImageScreen extends ConsumerStatefulWidget {
  const UploadImageScreen({super.key});

  @override
  UploadImageScreenState createState() => UploadImageScreenState();
}

class UploadImageScreenState extends ConsumerState<UploadImageScreen> {
  bool _isUploading = false;

  Future<void> _pickAndUpload(ImageSource source) async {
    setState(() => _isUploading = true);

    final picker = ImagePicker();
    try {
      final XFile? picked = await picker.pickImage(source: source);
      if (picked == null) {
        setState(() => _isUploading = false);
        return;
      }

      final repo = ref.read(imageRepositoryProvider);

      // Use XFile.length() and XFile.readAsBytes() which work across platforms
      final int size = await picked.length();

      if (kIsWeb) {
        // On web we store bytes in the DB
        final Uint8List bytes = await picked.readAsBytes();
        await repo.addImage(bytes: bytes, title: picked.name, size: size);
      } else {
        // On mobile we store local path and metadata
        final String localPath = picked.path;
        await repo.addImage(
          localPath: localPath,
          title: picked.name,
          size: size,
        );
      }

      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Upload successful')));
      }
    } catch (e) {
      _log.e('Upload failed', error: e);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Upload failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _isUploading = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Upload Image')),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (_isUploading) ...[
              const CircularProgressIndicator(),
              const SizedBox(height: 16),
              const Text('Uploading...'),
            ] else ...[
              ElevatedButton.icon(
                icon: const Icon(Icons.photo_library),
                label: const Text('Pick from Gallery'),
                onPressed: () => _pickAndUpload(ImageSource.gallery),
              ),
              const SizedBox(height: 12),
              ElevatedButton.icon(
                icon: const Icon(Icons.camera_alt),
                label: const Text('Take Photo'),
                onPressed: () => _pickAndUpload(ImageSource.camera),
              ),
            ],
          ],
        ),
      ),
    );
  }
}
