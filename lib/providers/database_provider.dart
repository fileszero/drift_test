// Riverpod providers for database and repository
// Database と Repository の Riverpod プロバイダー

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:drift_test/services/database/app_database.dart';
import 'package:drift_test/repositories/image_repository.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase();
  ref.onDispose(() => db.close());
  return db;
});

final imageRepositoryProvider = Provider<ImageRepository>((ref) {
  final db = ref.watch(databaseProvider);
  return ImageRepository(db: db);
});
