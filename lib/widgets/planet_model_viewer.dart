import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../constants/app_colors.dart';

class PlanetModelViewer extends StatelessWidget {
  const PlanetModelViewer({
    super.key,
    required this.assetPath,
    required this.planetName,
  });

  final String assetPath;
  final String planetName;

  @override
  Widget build(BuildContext context) {
    return ModelViewer(
      src: assetPath,
      alt: 'Interactive 3D model of $planetName',
      backgroundColor: AppColors.surface,
      cameraControls: true,
      autoRotate: true,
      shadowIntensity: 0.5,
    );
  }
}