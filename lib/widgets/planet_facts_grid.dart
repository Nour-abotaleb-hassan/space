import 'package:flutter/material.dart';

import '../constants/app_text.dart';
import '../models/planet.dart';
import 'planet_fact_card.dart';

class PlanetFactsGrid extends StatelessWidget {
  const PlanetFactsGrid({super.key, required this.planet});

  final Planet planet;

  @override
  Widget build(BuildContext context) {
    final facts = <_PlanetFact>[
      _PlanetFact(
        icon: Icons.wb_sunny_outlined,
        label: AppText.distanceFromSun,
        value: planet.distanceFromSun,
      ),
      _PlanetFact(
        icon: Icons.schedule_rounded,
        label: AppText.lengthOfDay,
        value: planet.lengthOfDay,
      ),
      _PlanetFact(
        icon: Icons.calendar_month_outlined,
        label: AppText.orbitalPeriod,
        value: planet.orbitalPeriod,
      ),
      _PlanetFact(
        icon: Icons.circle_outlined,
        label: AppText.radius,
        value: planet.radius,
      ),
      _PlanetFact(
        icon: Icons.scale_outlined,
        label: AppText.mass,
        value: planet.mass,
      ),
      _PlanetFact(
        icon: Icons.speed_rounded,
        label: AppText.gravity,
        value: planet.gravity,
      ),
      _PlanetFact(
        icon: Icons.public_rounded,
        label: AppText.surfaceArea,
        value: planet.surfaceArea,
      ),
    ];

    return GridView.builder(
      itemCount: facts.length,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
        childAspectRatio: 1.55,
      ),
      itemBuilder: (context, index) {
        final fact = facts[index];
        return PlanetFactCard(
          icon: fact.icon,
          label: fact.label,
          value: fact.value,
        );
      },
    );
  }
}

class _PlanetFact {
  const _PlanetFact({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;
}
