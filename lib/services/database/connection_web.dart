// Web implementation for opening a Drift QueryExecutor
import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:logger/logger.dart';

final _log = Logger();
Future<QueryExecutor> openPlatformConnection() async {
  final result = await WasmDatabase.open(
    databaseName: 'decks_db',
    sqlite3Uri: Uri.parse('sqlite3.wasm'),
    driftWorkerUri: Uri.parse('drift_worker.js'),
  );
  if (result.missingFeatures.isNotEmpty) {
    _log.w(
      'Using ${result.chosenImplementation} due to missing browser '
      'features: ${result.missingFeatures}',
    );
  }
  return result.resolvedExecutor;
}

QueryExecutor memoryExecutor() =>
    throw UnsupportedError('memoryExecutor is not supported on web');
