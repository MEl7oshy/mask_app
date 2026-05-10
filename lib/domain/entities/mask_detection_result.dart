class MaskDetectionResult {
  final bool wearingMask;
  final double confidence; // 0..100

  const MaskDetectionResult({
    required this.wearingMask,
    required this.confidence,
  });
}

