import 'package:flutter/material.dart';

import '../constants/app_assets.dart';
import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/space_button.dart';
import 'home_screen.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: LayoutBuilder(
        builder: (context, size) {
          return Stack(
            children: [
              Positioned(
                top: size.maxHeight * 0.12,
                right: -size.maxWidth * 0.38,
                child: Image.asset(
                  AppAssets.splashPlanet,
                  width: size.maxWidth * 1.18,
                  height: size.maxWidth * 1.18,
                  fit: BoxFit.contain,
                  semanticLabel: AppText.marsLabel,
                ),
              ),
              Positioned.fill(
                child: DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        AppColors.background.withValues(alpha: 0.12),
                        AppColors.background.withValues(alpha: 0.28),
                        AppColors.background,
                      ],
                      stops: const [0.1, 0.48, 0.92],
                    ),
                  ),
                ),
              ),
              SafeArea(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 18, 24, 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const Icon(
                            Icons.auto_awesome,
                            color: AppColors.red,
                            size: 22,
                          ),
                          const SizedBox(width: 8),
                          Text(
                            AppText.appName.toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 13,
                              letterSpacing: 2,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                      const Spacer(),
                      Text(
                        AppText.explore,
                        style: TextStyle(
                          color: AppColors.white.withValues(alpha: 0.8),
                          fontSize: 20,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      const SizedBox(height: 2),
                      Text(
                        AppText.universe,
                        style: const TextStyle(
                          color: AppColors.white,
                          fontSize: 48,
                          height: 1.04,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 12),
                      const Text(
                        AppText.splashDescription,
                        style: TextStyle(
                          color: AppColors.gray,
                          fontSize: 15,
                        ),
                      ),
                      const SizedBox(height: 28),
                      SpaceButton(
                        label: AppText.explore,
                        onPressed: () {
                          Navigator.of(context).pushReplacement(
                            MaterialPageRoute<void>(
                              builder: (_) => const HomeScreen(),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
