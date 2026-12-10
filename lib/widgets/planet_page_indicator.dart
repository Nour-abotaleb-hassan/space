import 'package:flutter/material.dart';

import '../constants/app_colors.dart';

class PlanetPageIndicator extends StatelessWidget {
  const PlanetPageIndicator({
    super.key,
    required this.count,
    required this.selectedIndex,
  });

  final int count;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(
        count,
        (index) => AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          width: selectedIndex == index ? 18 : 6,
          height: 6,
          margin: const EdgeInsets.symmetric(horizontal: 3),
          decoration: BoxDecoration(
            color: selectedIndex == index ? AppColors.red : AppColors.line,
            borderRadius: BorderRadius.circular(8),
          ),
        ),
      ),
    );
  }
}
