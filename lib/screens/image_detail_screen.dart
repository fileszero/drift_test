import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // GoRouter を使った戻る処理 / back navigation using GoRouter
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:drift_test/providers/database_provider.dart';
import 'package:drift_test/services/database/app_database.dart' as db;
import 'package:drift_test/utils/platform_file.dart' show readFileBytes;

class ImageDetailScreen extends ConsumerStatefulWidget {
  final String imageId;
  const ImageDetailScreen({super.key, required this.imageId});

  @override
  ImageDetailScreenState createState() => ImageDetailScreenState();
}

class ImageDetailScreenState extends ConsumerState<ImageDetailScreen> {
  bool _isDeleting = false;

  Future<db.Image?> _loadImage() async {
    final repo = ref.read(imageRepositoryProvider);
    final all = await repo.getImages();
    try {
      return all.firstWhere((e) => e.id == widget.imageId);
    } catch (_) {
      return null;
    }
  }

  Future<Uint8List?> _resolveImageBytes(db.Image img) async {
    if (img.bytes != null) return img.bytes as Uint8List;
    if (!kIsWeb && img.localPath != null) {
      try {
        return await readFileBytes(img.localPath!);
      } catch (_) {
        return null;
      }
    }
    return null;
  }

  Future<void> _deleteImage() async {
    setState(() => _isDeleting = true);
    final repo = ref.read(imageRepositoryProvider);
    try {
      await repo.deleteImage(widget.imageId);
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(const SnackBar(content: Text('Deleted')));
        context.pop();
      }
    } catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text('Delete failed: $e')));
      }
    } finally {
      if (mounted) setState(() => _isDeleting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Image Detail'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: FutureBuilder<db.Image?>(
        future: _loadImage(),
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }

          final img = snapshot.data;
          if (img == null) {
            return const Center(child: Text('Image not found'));
          }

          return FutureBuilder<Uint8List?>(
            future: _resolveImageBytes(img),
            builder: (context, bytesSnap) {
              Widget imageWidget;
              if (bytesSnap.connectionState == ConnectionState.waiting) {
                imageWidget = const Center(child: CircularProgressIndicator());
              } else if (bytesSnap.hasData && bytesSnap.data != null) {
                imageWidget = Image.memory(
                  bytesSnap.data!,
                  fit: BoxFit.contain,
                );
              } else if (img.localPath != null && !kIsWeb) {
                // Fallback: show icon if we couldn't read bytes
                imageWidget = const Center(child: Icon(Icons.image, size: 200));
              } else {
                imageWidget = const Center(
                  child: Icon(Icons.broken_image, size: 200),
                );
              }

              final uploaded = img.createdAt.toLocal().toString();
              final sizeText = img.size != null ? '${img.size} bytes' : '--';

              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(child: Center(child: imageWidget)),
                    Text('ID: ${img.id}'),
                    const SizedBox(height: 8),
                    Text('Uploaded: $uploaded'),
                    const SizedBox(height: 8),
                    Text('Size: $sizeText'),
                    const SizedBox(height: 16),
                    ElevatedButton.icon(
                      onPressed: _isDeleting ? null : _deleteImage,
                      icon: const Icon(Icons.delete),
                      label: _isDeleting
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(strokeWidth: 2),
                            )
                          : const Text('Delete'),
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
    );
  }
}
