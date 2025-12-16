import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // GoRouter を使った戻る処理 / back navigation using GoRouter

class ImageDetailScreen extends StatelessWidget {
  final String imageId;
  const ImageDetailScreen({super.key, required this.imageId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Image Detail'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(), // GoRouter の pop を使う
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(child: Center(child: Icon(Icons.image, size: 200))),
            Text('ID: $imageId'),
            const SizedBox(height: 8),
            const Text('Uploaded: --'),
            const SizedBox(height: 8),
            const Text('Size: --'),
            const SizedBox(height: 16),
            ElevatedButton.icon(
              onPressed: () {
                // delete action placeholder
                // TODO: implement delete from DB/storage
                context.pop();
              },
              icon: const Icon(Icons.delete),
              label: const Text('Delete'),
            ),
          ],
        ),
      ),
    );
  }
}
