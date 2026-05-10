import 'package:flutter/material.dart';

class HomeIntro extends StatelessWidget {
  const HomeIntro({super.key});

  @override
  Widget build(BuildContext context) {
    return const Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Check Mask Detection',
          style: TextStyle(
            color: Color(0xFF1A1A2E),
            fontSize: 26,
            fontWeight: FontWeight.w800,
            letterSpacing: 0.1,
          ),
        ),
        SizedBox(height: 6),
        Text(
          'AI-powered face mask analysis',
          style: TextStyle(
            color: Color(0xFF6B7280),
            fontSize: 15,
            fontWeight: FontWeight.w400,
          ),
        ),
      ],
    );
  }
}

