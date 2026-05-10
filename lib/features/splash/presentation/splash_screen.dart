import 'package:flutter/material.dart';

import '../../home/presentation/home_screen.dart';
import '../widgets/splash_body.dart';
import 'splash_animation_controller.dart';
import 'splash_navigator.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late final SplashAnimationController _animation;

  @override
  void initState() {
    super.initState();
    _animation = SplashAnimationController(vsync: this)..start();

    SplashNavigator.scheduleToHome(
      duration: SplashAnimationController.splashDuration,
      onNavigate: () {
        if (!mounted) return;
        Navigator.of(context).pushReplacement(
          SplashNavigator.fadeRoute(const HomeScreen()),
        );
      },
    );
  }

  @override
  void dispose() {
    _animation.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SplashBody(animation: _animation.controller),
    );
  }
}

