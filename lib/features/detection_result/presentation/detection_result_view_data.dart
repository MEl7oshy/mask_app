import 'detection_status.dart';

class DetectionResultViewData {
  final DetectionStatus status;
  final double confidence; // 0..100
  final String title;
  final String subtitle;

  const DetectionResultViewData({
    required this.status,
    required this.confidence,
    required this.title,
    required this.subtitle,
  });
}

