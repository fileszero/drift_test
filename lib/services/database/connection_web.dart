// Web implementation for opening a Drift QueryExecutor
import 'package:drift/drift.dart';
import 'package:drift/wasm.dart';
import 'package:logger/logger.dart';

final _log = Logger();

// sqlite3.wasm は　同じバージョンの組み合わせを使うことが重要
// "$env:LOCALAPPDATA\Pub\Cache\hosted\pub.dev"　から取得したものを
// プロジェクトの web フォルダにコピーして使います。
// githubからのダウンロードだとバージョンが合わずに動作しないことがあります。
// It is important to use the same version combination of drift and sqlite3.wasm.
// Copy sqlite3.wasm from "$env:LOCALAPPDATA\Pub\Cache\hosted\pub.dev" to the project's web folder.
// Downloading from GitHub may not work due to version mismatch.
Future<QueryExecutor> openPlatformConnection() async {
  final result = await WasmDatabase.open(
    databaseName: 'decks_db',
    sqlite3Uri: Uri.parse('sqlite3.wasm'),
    driftWorkerUri: Uri.parse('drift_worker.js'),
  );
  _log.i('Wasm chosenImplementation: ${result.chosenImplementation}');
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
