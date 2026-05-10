import 'dart:io';

import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';

import '../../../data/repositories/mask_detection_repository_impl.dart';
import '../../../domain/entities/mask_detection_result.dart';
import '../../../domain/use_cases/detect_mask_use_case.dart';
import '../../image_input/data/image_picker_service.dart';

class HomeController extends ChangeNotifier {
  final ImagePickerService _imagePickerService;
  final DetectMaskUseCase _detectMaskUseCase;

  File? _selectedImage;
  String? _errorMessage;
  bool _isDetecting = false;
  MaskDetectionResult? _lastResult;

  HomeController({
    ImagePickerService? imagePickerService,
    DetectMaskUseCase? detectMaskUseCase,
  })  : _imagePickerService = imagePickerService ?? ImagePickerService(),
        _detectMaskUseCase = detectMaskUseCase ??
            DetectMaskUseCase(MaskDetectionRepositoryImpl());

  File? get selectedImage => _selectedImage;
  String? get errorMessage => _errorMessage;
  bool get isDetecting => _isDetecting;
  MaskDetectionResult? get lastResult => _lastResult;

  void clearError() {
    _errorMessage = null;
    notifyListeners();
  }

  Future<MaskDetectionResult?> detectSelectedImage() async {
    final image = _selectedImage;
    if (image == null) return null;

    _errorMessage = null;
    _isDetecting = true;
    notifyListeners();

    try {
      final result = await _detectMaskUseCase(image.path);
      _lastResult = result;
      return result;
    } catch (e) {
      _errorMessage = e.toString();
      return null;
    } finally {
      _isDetecting = false;
      notifyListeners();
    }
  }

  Future<void> pickFromCamera() async {
    await _pick(_imagePickerService.pickFromCamera);
  }

  Future<void> pickFromGallery() async {
    await _pick(_imagePickerService.pickFromGallery);
  }

  Future<void> _pick(Future<XFile?> Function() pickFn) async {
    _errorMessage = null;
    notifyListeners();

    try {
      final file = await pickFn();
      if (file == null) return;

      _selectedImage = File(file.path);
      _lastResult = null;
      notifyListeners();
    } catch (e) {
      _errorMessage = e.toString();
      notifyListeners();
    }
  }
}

