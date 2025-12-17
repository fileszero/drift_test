import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // GoRouter を使ったナビゲーション / navigation using GoRouter
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:drift_test/providers/database_provider.dart';
import 'package:drift_test/services/database/app_database.dart' as db;

class ImageListScreen extends ConsumerWidget {
  const ImageListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final repo = ref.read(imageRepositoryProvider);

    return Scaffold(
      appBar: AppBar(title: const Text('Images')),
      body: StreamBuilder<List<db.Image>>(
        stream: repo.watchImages(),
        builder:
            (BuildContext context, AsyncSnapshot<List<db.Image>> snapshot) {
              if (snapshot.connectionState == ConnectionState.waiting) {
                return const Center(child: CircularProgressIndicator());
              }

              final images = snapshot.data ?? <db.Image>[];
              if (images.isEmpty) {
                return const Center(child: Text('No images yet'));
              }

              return ListView.builder(
                itemCount: images.length,
                itemBuilder: (context, index) {
                  final img = images[index];
                  final title = img.title ?? img.id;
                  final subtitle = img.size != null
                      ? '${img.size} bytes • ${img.createdAt}'
                      : '${img.createdAt}';

                  return ListTile(
                    leading: const Icon(Icons.image),
                    title: Text(title),
                    subtitle: Text(subtitle),
                    onTap: () => context.pushNamed(
                      'detail',
                      pathParameters: {'id': img.id},
                    ),
                  );
                },
              );
            },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed('upload'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
