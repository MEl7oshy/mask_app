import 'package:flutter/material.dart';

class SplashAnimationController {
  static const Duration splashDuration = Duration(milliseconds: 2400);

  final AnimationController controller;

  SplashAnimationController({required TickerProvider vsync})
      : controller = AnimationController(
          duration: const Duration(milliseconds: 900),
          vsync: vsync,
        );

  Animation<double> get fade => CurvedAnimation(
        parent: controller,
        curve: Curves.easeOut,
      );

  Animation<double> get scale => Tween<double>(begin: 0.85, end: 1).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
      );

  Animation<double> get slideY => Tween<double>(begin: 30, end: 0).animate(
        CurvedAnimation(parent: controller, curve: Curves.easeOutCubic),
      );

  void start() => controller.forward();

  void dispose() => controller.dispose();
}

