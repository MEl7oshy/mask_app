import 'package:flutter/material.dart';

class SplashTitle extends StatelessWidget {
  const SplashTitle({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Mask Detector',
          style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: const Color(0xFF1A1A2E),
                fontWeight: FontWeight.w800,
                fontSize: 32,
                letterSpacing: 0.2,
              ),
        ),
        const SizedBox(height: 12),
        Text(
          'Precision AI for safety and collective wellbeing.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: const Color(0xFF6B7280),
                fontSize: 15,
                height: 1.5,
              ),
        ),
      ],
    );
  }
}

