import 'package:flutter/material.dart';

class ImageListScreen extends StatelessWidget {
  const ImageListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Images')),
      body: const Center(child: Text('Image list screen - to be implemented')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.of(context).pushNamed('/upload'),
        child: const Icon(Icons.add),
      ),
    );
  }
}
