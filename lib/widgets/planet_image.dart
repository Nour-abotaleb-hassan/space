import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';

class PlanetImage extends StatelessWidget {
  const PlanetImage({
    super.key,
    required this.assetPath,
    required this.semanticLabel,
    required this.size,
  });

  final String assetPath;
  final String semanticLabel;
  final double size;

  @override
  Widget build(BuildContext context) {
    return Image.asset(
      assetPath,
      width: size,
      height: size,
      fit: BoxFit.contain,
      semanticLabel: semanticLabel,
      errorBuilder: (context, error, stackTrace) {
        return SizedBox(
          width: size,
          height: size,
          child: const Center(
            child: Icon(
              Icons.public_off_outlined,
              color: AppColors.gray,
              size: 42,
              semanticLabel: AppText.imageUnavailable,
            ),
          ),
        );
      },
    );
  }
}
