import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart'; // GoRouter を使ったナビゲーション / navigation using GoRouter

class ImageListScreen extends StatelessWidget {
  const ImageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // sample list of image IDs for navigation demo
    final items = List.generate(5, (i) => 'image-${i + 1}');

    return Scaffold(
      appBar: AppBar(title: const Text('Images')),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          final id = items[index];
          return ListTile(
            leading: const Icon(Icons.image),
            title: Text(id),
            subtitle: const Text('Tap to view detail'),
            onTap: () => context.pushNamed(
              'detail',
              pathParameters: {'id': id},
            ), // navigate to detail using GoRouter
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => context.pushNamed(
          'upload',
        ), // use GoRouter navigation / GoRouterで遷移
        child: const Icon(Icons.add),
      ),
    );
  }
}
