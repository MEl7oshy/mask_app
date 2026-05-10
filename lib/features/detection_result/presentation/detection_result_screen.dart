import 'dart:io';

import 'package:flutter/material.dart';

import '../../../widgets/primary_button.dart';
import '../widgets/detection_result_image_card.dart';
import '../widgets/detection_result_summary_card.dart';
import 'detection_result_view_data.dart';

class DetectionResultScreen extends StatelessWidget {
  final File imageFile;
  final DetectionResultViewData data;

  const DetectionResultScreen({
    super.key,
    required this.imageFile,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        surfaceTintColor: Colors.transparent,
        title: const Text(
          'Detection Result',
          style: TextStyle(fontSize: 15.5, fontWeight: FontWeight.w700),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: [
              DetectionResultImageCard(imageFile: imageFile, status: data.status),
              const SizedBox(height: 16),
              DetectionResultSummaryCard(
                status: data.status,
                confidence: data.confidence,
                title: data.title,
                subtitle: data.subtitle,
              ),
              const SizedBox(height: 18),
              PrimaryButton(
                onPressed: () => Navigator.of(context).pop(),
                icon: const Icon(Icons.camera_alt_outlined, color: Colors.white),
                label: 'Try Another Image',
              ),
              const Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}

