import 'dart:io';

import 'package:flutter/material.dart';

class CameraPreviewFrame extends StatelessWidget {
  final File? imageFile;

  const CameraPreviewFrame({super.key, required this.imageFile});

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        color: const Color(0xFFD6DCE8).withValues(alpha: 0.45),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFB0BBC8),
          width: 1.5,
          strokeAlign: BorderSide.strokeAlignInside,
        ),
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: imageFile == null
            ? const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_a_photo_outlined,
                      color: Color(0xFF1A5FAB),
                      size: 40,
                    ),
                    SizedBox(height: 16),
                    Text(
                      'Take a photo or upload\nan existing image',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFF4B5563),
                        fontSize: 14,
                        height: 1.6,
                      ),
                    ),
                  ],
                ),
              )
            : Image.file(imageFile!, fit: BoxFit.cover, width: double.infinity),
      ),
    );
  }
}

