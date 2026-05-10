import 'package:flutter/material.dart';

import '../../detection_result/presentation/detection_status.dart';
import '../../../widgets/primary_button.dart';
import '../../detection_result/presentation/detection_result_screen.dart';
import '../../detection_result/presentation/detection_result_view_data.dart';
import '../widgets/camera_preview_frame.dart';
import '../widgets/home_header.dart';
import '../widgets/home_intro.dart';
import '../widgets/take_photo_button.dart';
import '../widgets/upload_photo_button.dart';
import 'home_controller.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final HomeController _controller;

  @override
  void initState() {
    super.initState();
    _controller = HomeController();
    _controller.addListener(_onControllerChanged);
  }

  @override
  void dispose() {
    _controller.removeListener(_onControllerChanged);
    _controller.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    final message = _controller.errorMessage;
    if (message == null || message.isEmpty) return;
    _controller.clearError();
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(message)));
  }

  Future<void> _openResult() async {
    final image = _controller.selectedImage;
    if (image == null || !mounted) return;

    final result = await _controller.detectSelectedImage();
    if (result == null || !mounted) return;

    final status =
        result.wearingMask ? DetectionStatus.verified : DetectionStatus.failed;
    final title = result.wearingMask ? 'Wearing Mask' : 'Not Wearing Mask';
    final subtitle = result.wearingMask
        ? 'You are wearing a mask.'
        : 'Please wear a mask for your safety';

    final viewData = DetectionResultViewData(
      status: status,
      confidence: result.confidence,
      title: title,
      subtitle: subtitle,
    );

    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => DetectionResultScreen(imageFile: image, data: viewData),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF0F2F8),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 16),
                  const HomeHeader(),
                  const SizedBox(height: 28),
                  const HomeIntro(),
                  const SizedBox(height: 24),
                  Expanded(
                    child: CameraPreviewFrame(imageFile: _controller.selectedImage),
                  ),
                  const SizedBox(height: 24),
                  TakePhotoButton(onPressed: _controller.pickFromCamera),
                  const SizedBox(height: 12),
                  UploadPhotoButton(onPressed: _controller.pickFromGallery),
                  const SizedBox(height: 12),
                  PrimaryButton(
                    onPressed: _controller.selectedImage == null || _controller.isDetecting
                        ? null
                        : _openResult,
                    icon: const Icon(Icons.search, color: Colors.white),
                    label: _controller.isDetecting ? 'Checking...' : 'Check Image',
                  ),
                  const SizedBox(height: 24),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}

