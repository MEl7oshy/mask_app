import '../entities/mask_detection_result.dart';
import '../../data/repositories/mask_detection_repository.dart';

class DetectMaskUseCase {
  final MaskDetectionRepository _repository;

  const DetectMaskUseCase(this._repository);

  Future<MaskDetectionResult> call(String imagePath) {
    return _repository.detectMask(imagePath);
  }
}

