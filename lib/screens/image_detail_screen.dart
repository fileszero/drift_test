import 'package:flutter/material.dart';

class ImageDetailScreen extends StatelessWidget {
  final String imageId;
  const ImageDetailScreen({super.key, required this.imageId});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Image Detail')),
      body: Center(child: Text('Detail for image: $imageId')),
    );
  }
}
