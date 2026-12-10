import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../data/planet_data.dart';
import '../models/planet.dart';
import '../widgets/planet_image.dart';
import '../widgets/planet_page_indicator.dart';
import '../widgets/round_arrow_button.dart';
import '../widgets/space_button.dart';
import 'planet_details_screen.dart';
import 'solar_system_model_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  int _currentIndex = 3;

  Planet get _currentPlanet => PlanetData.items[_currentIndex];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(initialPage: _currentIndex);
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _movePage(int step) {
    final nextIndex =
        (_currentIndex + step + PlanetData.items.length) %
        PlanetData.items.length;
    _pageController.animateToPage(
      nextIndex,
      duration: const Duration(milliseconds: 350),
      curve: Curves.easeInOut,
    );
  }

  void _openDetails(Planet planet) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PlanetDetailsScreen(planet: planet),
      ),
    );
  }

  void _openSolarSystem() {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => const SolarSystemModelScreen(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final planet = _currentPlanet;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(22, 12, 22, 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  const Icon(
                    Icons.auto_awesome,
                    color: AppColors.red,
                    size: 21,
                  ),
                  const SizedBox(width: 8),
                  Text(
                    AppText.appName.toUpperCase(),
                    style: const TextStyle(
                      color: AppColors.gray,
                      letterSpacing: 1.6,
                      fontSize: 12,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    AppText.swipeHint,
                    style: const TextStyle(color: AppColors.gray, fontSize: 12),
                  ),
                  IconButton(
                    tooltip: AppText.solarSystem3d,
                    onPressed: _openSolarSystem,
                    icon: const Icon(
                      Icons.public_rounded,
                      color: AppColors.white,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 28),
              Text(
                AppText.homeTitle,
                style: const TextStyle(
                  color: AppColors.white,
                  fontSize: 34,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 3),
              const Text(
                AppText.homeDescription,
                style: TextStyle(color: AppColors.gray, fontSize: 14),
              ),
              Expanded(
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final imageSize = math
                        .min(
                          340.0,
                          math.max(190.0, constraints.maxHeight * 0.78),
                        )
                        .toDouble();

                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: PlanetData.items.length,
                          onPageChanged: (index) {
                            setState(() => _currentIndex = index);
                          },
                          itemBuilder: (context, index) {
                            final item = PlanetData.items[index];
                            return Center(
                              child: PlanetImage(
                                assetPath: item.imageAsset,
                                semanticLabel: item.name,
                                size: imageSize,
                              ),
                            );
                          },
                        ),
                        Positioned(
                          left: 0,
                          child: RoundArrowButton(
                            tooltip: AppText.previousPlanet,
                            icon: Icons.arrow_back_rounded,
                            onPressed: () => _movePage(-1),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: RoundArrowButton(
                            tooltip: AppText.nextPlanet,
                            icon: Icons.arrow_forward_rounded,
                            onPressed: () => _movePage(1),
                          ),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Center(
                child: Column(
                  children: [
                    Text(
                      planet.name,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      planet.title,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.gray,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 14),
                    PlanetPageIndicator(
                      count: PlanetData.items.length,
                      selectedIndex: _currentIndex,
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SpaceButton(
                label: '${AppText.explore} ${planet.name}',
                onPressed: () => _openDetails(planet),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
