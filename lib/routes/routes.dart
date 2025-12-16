import 'package:go_router/go_router.dart';

import 'package:drift_test/screens/image_list_screen.dart';
import 'package:drift_test/screens/upload_image_screen.dart';
import 'package:drift_test/screens/image_detail_screen.dart';

// ルート定義 / App routes
final router = GoRouter(
  routes: [
    GoRoute(
      path: '/',
      name: 'image_list',
      builder: (context, state) => const ImageListScreen(),
    ),
    GoRoute(
      path: '/upload',
      name: 'upload',
      builder: (context, state) => const UploadImageScreen(),
    ),
    GoRoute(
      path: '/detail/:id',
      name: 'detail',
      builder: (context, state) {
        final id = state.pathParameters['id']!;
        return ImageDetailScreen(imageId: id);
      },
    ),
  ],
);
