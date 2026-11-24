import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../data/planet_data.dart';
import '../widgets/planet_image.dart';
import '../widgets/round_arrow_button.dart';
import '../widgets/space_button.dart';
import 'planet_details_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  late final PageController _pageController;
  int _currentIndex = 3;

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

  @override
  Widget build(BuildContext context) {
    final planet = PlanetData.items[_currentIndex];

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
                  builder: (context, size) {
                    final imageSize = math
                        .min(340.0, math.max(190.0, size.maxHeight * 0.78))
                        .toDouble();

                    return Stack(
                      alignment: Alignment.center,
                      children: [
                        PageView.builder(
                          controller: _pageController,
                          itemCount: PlanetData.items.length,
                          onPageChanged: (index) {
                            setState(() {
                              _currentIndex = index;
                            });
                          },
                          itemBuilder: (context, index) {
                            final item = PlanetData.items[index];
                            return Center(
                              child: PlanetImage(
                                path: item['image']!,
                                size: imageSize,
                              ),
                            );
                          },
                        ),
                        Positioned(
                          left: 0,
                          child: RoundArrowButton(
                            icon: Icons.arrow_back_rounded,
                            onPressed: () => _movePage(-1),
                          ),
                        ),
                        Positioned(
                          right: 0,
                          child: RoundArrowButton(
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
                      planet['name']!,
                      style: const TextStyle(
                        color: AppColors.white,
                        fontSize: 26,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      planet['title']!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppColors.gray,
                        fontSize: 13,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: List.generate(
                        PlanetData.items.length,
                        (index) => AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          width: _currentIndex == index ? 18 : 6,
                          height: 6,
                          margin: const EdgeInsets.symmetric(horizontal: 3),
                          decoration: BoxDecoration(
                            color: _currentIndex == index
                                ? AppColors.red
                                : AppColors.line,
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 20),
              SpaceButton(
                label: '${AppText.explore} ${planet['name']!}',
                onPressed: () {
                  Navigator.of(context).push(
                    MaterialPageRoute(
                      builder: (context) => PlanetDetailsScreen(planet: planet),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
