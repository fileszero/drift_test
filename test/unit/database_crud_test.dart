// Unit tests for AppDatabase CRUD
// AppDatabase の CRUD 操作に対するユニットテスト

import 'package:drift/drift.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:drift_test/services/database/app_database.dart';

void main() {
  late AppDatabase db;

  setUp(() {
    // Use an in-memory database for tests
    db = AppDatabase.memory();
  });

  tearDown(() async {
    await db.close();
  });

  test('insert and read image', () async {
    final id = 'test-id-1';
    final bytes = Uint8List.fromList([1, 2, 3]);

    final entry = ImagesCompanion.insert(
      id: id,
      title: Value('Test Image'),
      size: Value(bytes.length),
      bytes: Value(bytes),
      localPath: Value(null),
    );

    await db.insertImage(entry);

    final all = await db.getAllImages();
    expect(all.length, 1);
    final got = all.first;
    expect(got.id, id);
    expect(got.title, 'Test Image');
    expect(got.size, bytes.length);
    expect(got.bytes, bytes);
  });

  test('watch images stream emits updates', () async {
    final bytes = Uint8List.fromList([8, 9]);
    final entry = ImagesCompanion.insert(
      id: 'stream-id',
      title: Value('Stream Image'),
      size: Value(bytes.length),
      bytes: Value(bytes),
      localPath: Value(null),
    );

    final stream = db.watchAllImages();
    final events = <List<Image>>[];
    final sub = stream.listen((e) => events.add(e));

    // Insert after subscribing
    await db.insertImage(entry);
    // give a microtask for stream to emit
    await Future.delayed(Duration(milliseconds: 50));

    expect(events.isNotEmpty, true);
    expect(events.last.any((i) => i.id == 'stream-id'), true);

    await sub.cancel();
  });

  test('delete image', () async {
    final id = 'to-delete';
    final entry = ImagesCompanion.insert(
      id: id,
      title: Value('To Delete'),
      size: Value(0),
      bytes: Value(null),
      localPath: Value(null),
    );

    await db.insertImage(entry);
    var all = await db.getAllImages();
    expect(all.any((i) => i.id == id), true);

    final deleted = await db.deleteImageById(id);
    expect(deleted, 1);

    all = await db.getAllImages();
    expect(all.any((i) => i.id == id), false);
  });
}
