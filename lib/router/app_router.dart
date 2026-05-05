import 'package:go_router/go_router.dart';
import 'package:flutter/material.dart';

import '../pages/home_page.dart';
import '../pages/about_page.dart';
import '../pages/services_page.dart';
import '../pages/contact_page.dart';
import '../widgets/main_layout.dart';

final appRouter = GoRouter(
  initialLocation: '/',
  routes: [
    ShellRoute(
      builder: (context, state, child) {
        return MainLayout(child: child);
      },
      routes: [
        GoRoute(
          path: '/',
          pageBuilder: (context, state) => const NoTransitionPage(child: HomePage()),
        ),
        GoRoute(
          path: '/about',
          pageBuilder: (context, state) => const NoTransitionPage(child: AboutPage()),
        ),
        GoRoute(
          path: '/services',
          pageBuilder: (context, state) => const NoTransitionPage(child: ServicesPage()),
        ),
        GoRoute(
          path: '/contact',
          pageBuilder: (context, state) => const NoTransitionPage(child: ContactPage()),
        ),
      ],
    ),
  ],
);
