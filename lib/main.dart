 import 'package:flutter/material.dart';
import 'package:url_strategy/url_strategy.dart';
import 'router/app_router.dart';
import 'theme/app_theme.dart';

void main() {
  setPathUrlStrategy();
  runApp(const SnehaClinicApp());
}

class SnehaClinicApp extends StatelessWidget {
  const SnehaClinicApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: "Dr. Sneha's Homoeopathy Clinic",
      theme: AppTheme.lightTheme,
      routerConfig: appRouter,
    );
  }
}
