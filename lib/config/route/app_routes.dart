import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';
import '../../component/screen/error_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/user/presentation/screen/user_screen.dart';
import '../../features/user/presentation/screen/user_details_screen.dart';
import '../../features/user/data/model/user_model.dart';

class AppRoutes {
  static const String splash = 'splash';
  static const String users = 'users';
  static const String userDetails = 'userDetails';
  static const String errorScreen = 'error_screen.dart';

  static final GoRouter router = GoRouter(
    initialLocation: '/',
    errorBuilder: (context, state) {
      return const UserScreen();
    },

    routes: [
      GoRoute(
        path: '/splash',
        name: splash,
        builder: (context, state) => const SplashScreen(),
      ),

      GoRoute(
        path: '/',
        name: users,
        builder: (context, state) => const UserScreen(),
      ),

      GoRoute(
        path: '/user-details',
        name: userDetails,
        builder: (context, state) {
          final user = state.extra;

          if (user is! UserModel) {
            return Scaffold(
              body: Column(
                children: [
                  const Center(child: Text('Invalid user data')),
                  ElevatedButton(
                    onPressed: () {
                      context.goNamed(users);
                    },
                    child: const Text("Back"),
                  ),
                ],
              ),
            );
          }

          return UserDetailsScreen(user: user);
        },
      ),

      GoRoute(
        path: '/error_screen.dart',
        name: errorScreen,
        builder: (context, state) => ErrorScreen(
          onTap: () {
            context.pushNamed(users);
          },
        ),
      ),
    ],
  );
}
