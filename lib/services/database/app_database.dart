// Drift database setup
// Drift データベースの設定（テーブル定義と DB クラス）

import 'dart:io';
import 'package:flutter/foundation.dart';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:drift_test/services/database/connection.dart';
import 'package:logger/logger.dart';
import 'package:path_provider/path_provider.dart'; //for web //https://zenn.dev/kou7273/articles/drift-flutter-on-web
import 'package:path/path.dart' as path;

part 'app_database.g.dart'; // generated file (build_runner で生成されます)

final _log = Logger();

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
  AppDatabase._(super.e);

  factory AppDatabase() {
    return AppDatabase._(_openConnection());
  }
  // テスト用に QueryExecutor を直接受け取るコンストラクタを追加します。
  // Adds a constructor that accepts a QueryExecutor so tests can use an in-memory DB.
  factory AppDatabase.memory() {
    return AppDatabase._(NativeDatabase.memory());
  }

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
    return await openPlatformConnection();
  });
}
