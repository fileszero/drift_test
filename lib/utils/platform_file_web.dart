import 'dart:typed_data';

Future<Uint8List> readFileBytes(String path) =>
    Future.error(UnsupportedError('readFileBytes is not supported on web'));
