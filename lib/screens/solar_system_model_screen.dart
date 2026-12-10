import 'package:flutter/material.dart';
import 'package:model_viewer_plus/model_viewer_plus.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_text.dart';

class SolarSystemModelScreen extends StatelessWidget {
  const SolarSystemModelScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.white,
        title: const Text(AppText.solarSystemModelTitle),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(18, 10, 18, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                AppText.solarSystemModelHint,
                style: TextStyle(color: AppColors.gray, fontSize: 14),
              ),
              const SizedBox(height: 14),
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: ModelViewer(
                    src: AppAssets.solarSystemModel,
                    alt: 'Interactive 3D model of the solar system',
                    backgroundColor: AppColors.surface,
                    cameraControls: true,
                    autoRotate: true,
                    shadowIntensity: 0.5,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}