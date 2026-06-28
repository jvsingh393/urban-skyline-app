import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../screens/splash/splash_screen.dart';
import '../screens/main_screen.dart';
import '../screens/properties/property_detail_screen.dart';
import '../models/property.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',
  routes: [
    GoRoute(
      path: '/splash',
      builder: (context, state) => const SplashScreen(),
    ),
    ShellRoute(
      builder: (context, state, child) => MainScreen(child: child),
      routes: [
        GoRoute(
          path: '/home',
          builder: (context, state) => const SizedBox(),
        ),
        GoRoute(
          path: '/properties',
          builder: (context, state) => const SizedBox(),
        ),
        GoRoute(
          path: '/about',
          builder: (context, state) => const SizedBox(),
        ),
        GoRoute(
          path: '/contact',
          builder: (context, state) => const SizedBox(),
        ),
      ],
    ),
    GoRoute(
      path: '/property/:id',
      builder: (context, state) {
        final property = state.extra as Property;
        return PropertyDetailScreen(property: property);
      },
    ),
  ],
);
