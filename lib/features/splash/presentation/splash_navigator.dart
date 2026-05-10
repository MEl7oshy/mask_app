import 'package:flutter/material.dart';

class SplashNavigator {
  SplashNavigator._();

  static void scheduleToHome({
    required Duration duration,
    required VoidCallback onNavigate,
  }) {
    Future<void>(() async {
      await Future<void>.delayed(duration);
      onNavigate();
    });
  }

  static PageRoute<T> fadeRoute<T>(Widget page) {
    return PageRouteBuilder<T>(
      pageBuilder: (_, __, ___) => page,
      transitionsBuilder: (_, animation, __, child) =>
          FadeTransition(opacity: animation, child: child),
      transitionDuration: const Duration(milliseconds: 400),
    );
  }
}

