import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'pages/screen1.dart';
import 'pages/screen2.dart';
import 'pages/screen3.dart';
import '/submitt.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final router = GoRouter(
      routes: [
        GoRoute(
          path: '/',
          builder: (_, __) => const ScreenA(),
        ),
        GoRoute(
          path: '/b',
          builder: (_, state) => ScreenB(data: state.extra as SubmitData?),
        ),
        GoRoute(
          path: '/c',
          builder: (_, __) => const ScreenC(),
        ),
      ],
    );

    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      routerConfig: router,
    );
  }
}
