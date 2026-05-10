import '../../domain/entities/mask_detection_result.dart';

abstract class MaskDetectionRepository {
  Future<MaskDetectionResult> detectMask(String imagePath);
}

