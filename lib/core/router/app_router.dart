import 'dart:async';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:iqra_app/features/quran/data/models/surah_model.dart';
import 'package:iqra_app/features/quran/presentation/pages/surah_detail_page.dart';
import '../../features/auth/presentation/bloc/auth_bloc.dart';
import '../../features/welcome/presentation/pages/welcome_page.dart';
import '../../features/auth/presentation/pages/login_page.dart';
import '../../features/auth/presentation/pages/signup_page.dart';
import '../../features/quran/presentation/pages/quran_home_page.dart';
import '../../features/prayer/presentation/pages/prayer_page.dart';
import '../../features/notification/presentation/pages/notification_page.dart';

class AppRouter {
  final AuthBloc authBloc;

  AppRouter({required this.authBloc});

  late final GoRouter router = GoRouter(
    initialLocation: '/',
    routes: <GoRoute>[
      GoRoute(
        path: '/',
        builder: (BuildContext context, GoRouterState state) {
          return const WelcomePage();
        },
      ),
      GoRoute(
        path: '/login',
        builder: (BuildContext context, GoRouterState state) {
          return const LoginPage();
        },
      ),
      GoRoute(
        path: '/signup',
        builder: (BuildContext context, GoRouterState state) {
          return const SignupPage();
        },
      ),
      GoRoute(
        path: '/quran',
        builder: (BuildContext context, GoRouterState state) {
          return const QuranHomePage();
        },
      ),
      GoRoute(
        path: '/quran/:surahNumber',
        builder: (context, state) {
          final surah = state.extra as Surah;
          return SurahDetailPage(surah: surah);
        },
      ),
      GoRoute(
        path: '/prayer',
        builder: (context, state) => const PrayerPage(),
      ),
      GoRoute(
        path: '/notifications',
        builder: (context, state) => const NotificationPage(),
      ),
    ],
    redirect: (BuildContext context, GoRouterState state) {
      final authState = authBloc.state;
      final isAuthenticated = authState.status == AuthStatus.authenticated;

      final isAuthRoute = state.matchedLocation == '/login' || state.matchedLocation == '/signup';

      // If user is not authenticated and trying to access a protected route
      if (!isAuthenticated && !isAuthRoute && state.matchedLocation != '/') {
        return '/'; // Redirect to welcome page
      }

      // If user is authenticated and on an auth route, redirect to quran
      if (isAuthenticated && isAuthRoute) {
        return '/quran';
      }

      return null; // No redirect needed
    },
    refreshListenable: GoRouterRefreshStream(authBloc.stream),
  );
}

// A class to convert a Stream to a Listenable for GoRouter's refreshListenable
class GoRouterRefreshStream extends ChangeNotifier {
  GoRouterRefreshStream(Stream<dynamic> stream) {
    notifyListeners();
    _subscription = stream.asBroadcastStream().listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _subscription;

  @override
  void dispose() {
    _subscription.cancel();
    super.dispose();
  }
}
