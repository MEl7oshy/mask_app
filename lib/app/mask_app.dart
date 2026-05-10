import 'package:flutter/material.dart';

import '../features/splash/presentation/splash_screen.dart';

class MaskApp extends StatelessWidget {
  const MaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Mask',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF415A77)),
        useMaterial3: true,
      ),
      home: const SplashScreen(),
    );
  }
}

