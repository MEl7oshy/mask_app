import 'package:flutter/material.dart';

class SplashLogo extends StatelessWidget {
  const SplashLogo({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 220,
      height: 160,
      child: Stack(
        alignment: Alignment.center,
        children: [
          Positioned(
            left: 0,
            right: 0,
            child: Row(
              children: [
                Expanded(
                  child: Container(
                    height: 1,
                    color: const Color(0xFF2979CF).withValues(alpha: 0.25),
                  ),
                ),
                const SizedBox(width: 150),
                Expanded(
                  child: Container(
                    height: 1,
                    color: const Color(0xFF2979CF).withValues(alpha: 0.25),
                  ),
                ),
              ],
            ),
          ),
          Container(
            width: 150,
            height: 150,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: Colors.white.withValues(alpha: 0.55),
              border: Border.all(color: Colors.white.withValues(alpha: 0.8), width: 2),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF2979CF).withValues(alpha: 0.08),
                  blurRadius: 24,
                  spreadRadius: 4,
                ),
              ],
            ),
            child: const Center(
              child: Icon(Icons.security, size: 72, color: Color(0xFF1A5FAB)),
            ),
          ),
        ],
      ),
    );
  }
}

