import 'package:flutter/material.dart';

import '../presentation/detection_status.dart';

class DetectionResultSummaryCard extends StatelessWidget {
  final DetectionStatus status;
  final double confidence;
  final String title;
  final String subtitle;

  const DetectionResultSummaryCard({
    super.key,
    required this.status,
    required this.confidence,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    final isVerified = status == DetectionStatus.verified;
    final bg = isVerified ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2);
    final fg = isVerified ? const Color(0xFF166534) : const Color(0xFF991B1B);
    final icon = isVerified ? Icons.check_circle : Icons.error;
    final confidenceText = 'AI Confidence: ${confidence.toStringAsFixed(1)}%';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: bg.withValues(alpha: 0.55),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: fg.withValues(alpha: 0.12)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Icon(icon, color: fg, size: 28),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Text(
                    title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: fg,
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    confidenceText,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: fg.withValues(alpha: 0.75),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: fg.withValues(alpha: 0.85),
                      fontSize: 12.5,
                      fontWeight: FontWeight.w500,
                      height: 1.25,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

