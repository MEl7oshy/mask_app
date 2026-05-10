import 'package:flutter/material.dart';

import 'splash_logo.dart';
import 'splash_title.dart';

class SplashBody extends StatelessWidget {
  final AnimationController animation;

  const SplashBody({super.key, required this.animation});

  @override
  Widget build(BuildContext context) {
    final fadeAnimation = CurvedAnimation(parent: animation, curve: Curves.easeOut);
    final scaleAnimation = Tween<double>(begin: 0.85, end: 1).animate(
      CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
    );
    final slideAnimation = Tween<double>(begin: 30, end: 0).animate(
      CurvedAnimation(parent: animation, curve: Curves.easeOutCubic),
    );

    return DecoratedBox(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            Color(0xFF64C8F0),
            Color(0xFFE8F6FD),
            Color(0xFFE8F6FD),
            Color(0xFF90D8F5),
          ],
          stops: [0.0, 0.35, 0.65, 1.0],
        ),
      ),
      child: SafeArea(
        child: Center(
          child: AnimatedBuilder(
            animation: animation,
            builder: (context, child) {
              return Opacity(
                opacity: fadeAnimation.value,
                child: Transform.translate(
                  offset: Offset(0, slideAnimation.value),
                  child: Transform.scale(scale: scaleAnimation.value, child: child),
                ),
              );
            },
            child: const Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SplashLogo(),
                SizedBox(height: 56),
                SplashTitle(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

