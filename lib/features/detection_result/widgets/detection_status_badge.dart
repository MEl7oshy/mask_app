import 'package:flutter/material.dart';

import '../presentation/detection_status.dart';

class DetectionStatusBadge extends StatelessWidget {
  final DetectionStatus status;

  const DetectionStatusBadge({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isVerified = status == DetectionStatus.verified;
    final bg = isVerified ? const Color(0xFFDCFCE7) : const Color(0xFFFEE2E2);
    final fg = isVerified ? const Color(0xFF166534) : const Color(0xFF991B1B);
    final icon = isVerified ? Icons.verified : Icons.error;
    final text = isVerified ? 'VERIFIED' : 'DETECTION FAILS';

    return DecoratedBox(
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: fg.withValues(alpha: 0.25)),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 16, color: fg),
            const SizedBox(width: 6),
            Text(
              text,
              style: TextStyle(
                color: fg,
                fontSize: 11,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.3,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

