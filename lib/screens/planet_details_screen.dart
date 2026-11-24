import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../widgets/planet_fact_card.dart';
import '../widgets/planet_image.dart';

class PlanetDetailsScreen extends StatelessWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Map<String, String> planet;

  List<Map<String, Object>> _facts() {
    return [
      {
        'icon': Icons.wb_sunny_outlined,
        'label': AppText.distanceFromSun,
        'value': planet['distance']!,
      },
      {
        'icon': Icons.schedule_rounded,
        'label': AppText.lengthOfDay,
        'value': planet['day']!,
      },
      {
        'icon': Icons.calendar_month_outlined,
        'label': AppText.orbitalPeriod,
        'value': planet['year']!,
      },
      {
        'icon': Icons.circle_outlined,
        'label': AppText.radius,
        'value': planet['radius']!,
      },
      {
        'icon': Icons.scale_outlined,
        'label': AppText.mass,
        'value': planet['mass']!,
      },
      {
        'icon': Icons.speed_rounded,
        'label': AppText.gravity,
        'value': planet['gravity']!,
      },
      {
        'icon': Icons.public_rounded,
        'label': AppText.surfaceArea,
        'value': planet['surface']!,
      },
    ];
  }

  @override
  Widget build(BuildContext context) {
    final facts = _facts();
    final isSun = planet['name'] == AppText.sun;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 220,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      planet['image']!,
                      fit: BoxFit.cover,
                      alignment: Alignment.centerRight,
                    ),
                    DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            AppColors.background.withValues(alpha: 0.25),
                            AppColors.background.withValues(alpha: 0.5),
                            AppColors.background,
                          ],
                        ),
                      ),
                    ),
                    Positioned(
                      top: 12,
                      left: 16,
                      child: Material(
                        color: AppColors.red,
                        shape: const CircleBorder(),
                        child: InkWell(
                          customBorder: const CircleBorder(),
                          onTap: () => Navigator.of(context).pop(),
                          child: const SizedBox(
                            width: 40,
                            height: 40,
                            child: Icon(
                              Icons.arrow_back_rounded,
                              color: AppColors.white,
                            ),
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 24,
                      right: 24,
                      bottom: 18,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            isSun ? AppText.sunProfile : AppText.planetProfile,
                            style: const TextStyle(
                              color: AppColors.gray,
                              fontSize: 11,
                              letterSpacing: 1.6,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                          const SizedBox(height: 5),
                          Text(
                            planet['name']!,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 30,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          Text(
                            planet['title']!,
                            style: const TextStyle(
                              color: AppColors.white,
                              fontSize: 13,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Center(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: PlanetImage(path: planet['image']!, size: 270),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 8, 22, 24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      AppText.about,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 10),
                    Text(
                      planet['about']!,
                      style: const TextStyle(
                        color: AppColors.gray,
                        height: 1.55,
                        fontSize: 14,
                      ),
                    ),
                    const SizedBox(height: 26),
                    const Text(
                      AppText.quickFacts,
                      style: TextStyle(
                        color: AppColors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 14),
                    GridView.builder(
                      itemCount: facts.length,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 12,
                            crossAxisSpacing: 12,
                            childAspectRatio: 1.55,
                          ),
                      itemBuilder: (context, index) {
                        final fact = facts[index];
                        return PlanetFactCard(
                          icon: fact['icon'] as IconData,
                          label: fact['label'] as String,
                          value: fact['value'] as String,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
