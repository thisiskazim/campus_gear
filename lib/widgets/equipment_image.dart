import 'package:flutter/material.dart';

class EquipmentImage extends StatelessWidget {
  final String imagePath;

  const EquipmentImage({super.key, required this.imagePath});

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(12),
      child: Container(
        width: double.infinity,
        height: double.infinity,
        color: Colors.white,
        padding: const EdgeInsets.all(8),
        child: Image.asset(
          imagePath,
          fit: BoxFit.contain,
          errorBuilder: (context, error, stackTrace) {
            return const Center(
              child: Icon(
                Icons.image_not_supported_outlined,
                size: 36,
                color: Colors.grey,
              ),
            );
          },
        ),
      ),
    );
  }
}
