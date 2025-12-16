// Drift database setup
// Drift データベースの設定（テーブル定義と DB クラス）

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift/web.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart'; // generated file (build_runner で生成されます)

// Images table - 画像メタデータと（Web 用の）BLOB を保持します。
// Stores image metadata and (for web) the image bytes (BLOB).
class Images extends Table {
  TextColumn get id => text()(); // UUID primary key / 主キー（UUID）
  TextColumn get title => text().nullable()(); // optional title / 任意のタイトル
  IntColumn get size => integer().nullable()(); // size in bytes / サイズ（バイト）
  DateTimeColumn get createdAt =>
      dateTime().withDefault(currentDateAndTime)(); // upload time / アップロード日時
  BlobColumn get bytes =>
      blob().nullable()(); // image bytes (web) / 画像バイト（web 用）
  TextColumn get localPath =>
      text().nullable()(); // local file path (mobile) / ローカル保存パス（モバイル）

  @override
  Set<Column> get primaryKey => {id};
}

@DriftDatabase(tables: [Images])
class AppDatabase extends _$AppDatabase {
  // コンストラクタ / Constructor
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  // Watch all images (リアクティブ) / 全画像を監視するストリーム
  Stream<List<Image>> watchAllImages() => select(images).watch();

  // Get all images once / 全画像を一度だけ取得
  Future<List<Image>> getAllImages() => select(images).get();

  // Insert an image record / 画像レコードを挿入
  Future<void> insertImage(ImagesCompanion entry) => into(images).insert(entry);

  // Delete by id / ID で削除
  Future<int> deleteImageById(String id) =>
      (delete(images)..where((t) => t.id.equals(id))).go();
}

// Platform-aware connection opener
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    if (kIsWeb) {
      // For web we use an in-browser database stored using IndexedDB via drift's WebDatabase
      // Web では IndexedDB を使った WebDatabase を利用する
      return WebDatabase('drift_test_db');
    } else {
      // For mobile/desktop we store a sqlite file in application documents directory
      final docs = await getApplicationDocumentsDirectory();
      final file = File(p.join(docs.path, 'drift_test.sqlite'));
      return NativeDatabase(file);
    }
  });
}
