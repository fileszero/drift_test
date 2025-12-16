// Repository for image data operations
// 画像データ操作用リポジトリ

import 'dart:typed_data';

import 'package:drift/drift.dart';
import 'package:flutter/foundation.dart';
import 'package:uuid/uuid.dart';

import 'package:drift_test/services/database/app_database.dart';

class ImageRepository {
  final AppDatabase db;
  final _uuid = const Uuid();

  ImageRepository({required this.db});

  // Get stream of images
  Stream<List<Image>> watchImages() => db.watchAllImages();

  // Get all images once
  Future<List<Image>> getImages() => db.getAllImages();

  // Add image - for web pass bytes, for mobile pass localPath
  Future<void> addImage({
    Uint8List? bytes,
    String? localPath,
    String? title,
    int? size,
  }) async {
    final id = _uuid.v4();
    final entry = ImagesCompanion.insert(
      id: id,
      title: Value(title),
      size: Value(size),
      // createdAt uses default
      bytes: Value(bytes),
      localPath: Value(localPath),
    );

    await db.insertImage(entry);
  }

  // Delete image
  Future<int> deleteImage(String id) => db.deleteImageById(id);
}
