import 'dart:io';

import 'package:flutter/material.dart';

import '../presentation/detection_status.dart';
import 'detection_status_badge.dart';

class DetectionResultImageCard extends StatelessWidget {
  final File imageFile;
  final DetectionStatus status;

  const DetectionResultImageCard({
    super.key,
    required this.imageFile,
    required this.status,
  });

  @override
  Widget build(BuildContext context) {
    final borderColor =
        status == DetectionStatus.verified ? const Color(0xFF10B981) : const Color(0xFFEF4444);

    return ClipRRect(
      borderRadius: BorderRadius.circular(18),
      child: Stack(
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Image.file(imageFile, fit: BoxFit.cover),
          ),
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.10),
                    Colors.transparent,
                    Colors.black.withValues(alpha: 0.06),
                  ],
                ),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: borderColor, width: 2),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned.fill(
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.white.withValues(alpha: 0.55), width: 1.2),
                ),
                child: const SizedBox.expand(),
              ),
            ),
          ),
          Positioned(
            top: 14,
            right: 14,
            child: DetectionStatusBadge(status: status),
          ),
        ],
      ),
    );
  }
}

