// Conditional export to read file bytes on non-web platforms.
export 'platform_file_io.dart' if (dart.library.html) 'platform_file_web.dart';
