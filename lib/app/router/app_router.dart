import 'package:fieldgrid_mobile/features/auth/views/login_page.dart';
import 'package:fieldgrid_mobile/features/home/presentation/pages/home_page.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../features/home/data/datasources/auth_local_data_storage.dart';

part 'app_router.g.dart';

@riverpod
GoRouter appRouter(AppRouterRef ref) {
  return GoRouter(
    initialLocation: '/home',

    redirect: (context, state) async {
      final authStorage = ref.read(authLocalDataStorageProvider);
       final token = await authStorage.getToken();

        final isLoggingIn = state.matchedLocation == '/login';

      if (token != null && token.isNotEmpty && isLoggingIn) {
        return '/home';
      } if ((token == null || token.isEmpty) && !isLoggingIn) {
         return '/login';
       }
       return null;
   },
    routes: [
      GoRoute(path: '/login', builder: (context, state) => const LoginPage()),
      GoRoute(path: '/home', builder: (context, state) => const HomePage()),
    ],
  );
}