// Conditional export bridge: re-exports the IO or Web implementation at compile time.
// This makes `openPlatformConnection` available to callers that import this file.
export 'package:drift_test/services/database/connection_io.dart'
    if (dart.library.html) 'package:drift_test/services/database/connection_web.dart';
