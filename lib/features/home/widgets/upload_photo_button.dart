import 'package:flutter/material.dart';

class UploadPhotoButton extends StatelessWidget {
  final VoidCallback? onPressed;

  const UploadPhotoButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: OutlinedButton.icon(
        onPressed: onPressed,
        icon: const Icon(Icons.image, color: Color(0xFF1A5FAB)),
        label: const Text(
          'Upload Photo',
          style: TextStyle(
            color: Color(0xFF1A5FAB),
            fontSize: 17,
            fontWeight: FontWeight.w600,
          ),
        ),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Color(0xFF1A5FAB), width: 1.5),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
        ),
      ),
    );
  }
}

