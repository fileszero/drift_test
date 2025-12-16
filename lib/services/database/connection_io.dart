// IO (mobile/desktop) implementation for opening a Drift QueryExecutor
import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

Future<QueryExecutor> openPlatformConnection() async {
  final docs = await getApplicationDocumentsDirectory();
  final file = File(p.join(docs.path, 'drift_test.sqlite'));
  return NativeDatabase(file);
}

QueryExecutor memoryExecutor() => NativeDatabase.memory();
