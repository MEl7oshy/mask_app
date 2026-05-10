import 'package:flutter/material.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0xFF1A5FAB).withValues(alpha: 0.1),
            borderRadius: BorderRadius.circular(10),
          ),
          child: const Padding(
            padding: EdgeInsets.all(8),
            child: Icon(
              Icons.security,
              color: Color(0xFF1A5FAB),
              size: 28,
            ),
          ),
        ),
        const SizedBox(width: 10),
        const Text(
          'Mask Detector',
          style: TextStyle(
            color: Color(0xFF1A5FAB),
            fontSize: 20,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.2,
          ),
        ),
      ],
    );
  }
}

