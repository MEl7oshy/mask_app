import '../../core/network/dio_factory.dart';
import '../../domain/entities/mask_detection_result.dart';
import '../data_sources/mask_detection_remote_data_source.dart';
import 'mask_detection_repository.dart';

class MaskDetectionRepositoryImpl implements MaskDetectionRepository {
  final MaskDetectionRemoteDataSource _remote;

  MaskDetectionRepositoryImpl({MaskDetectionRemoteDataSource? remote})
      : _remote = remote ?? MaskDetectionRemoteDataSource(DioFactory.create());

  @override
  Future<MaskDetectionResult> detectMask(String imagePath) {
    return _remote.detectMask(imagePath);
  }
}

