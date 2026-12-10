import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../constants/app_text.dart';
import '../models/planet.dart';
import '../widgets/planet_facts_grid.dart';
import '../widgets/planet_image.dart';
import '../widgets/planet_model_viewer.dart';
import '../widgets/planet_profile_header.dart';

enum _PlanetDisplay { model, image }

class PlanetDetailsScreen extends StatefulWidget {
  const PlanetDetailsScreen({super.key, required this.planet});

  final Planet planet;

  @override
  State<PlanetDetailsScreen> createState() => _PlanetDetailsScreenState();
}

class _PlanetDetailsScreenState extends State<PlanetDetailsScreen> {
  _PlanetDisplay _display = _PlanetDisplay.model;

  Planet get planet => widget.planet;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              PlanetProfileHeader(planet: planet),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 8, 22, 0),
                child: SegmentedButton<_PlanetDisplay>(
                  showSelectedIcon: false,
                  segments: const [
                    ButtonSegment(
                      value: _PlanetDisplay.model,
                      icon: Icon(Icons.view_in_ar_outlined),
                      label: Text(AppText.threeDView),
                    ),
                    ButtonSegment(
                      value: _PlanetDisplay.image,
                      icon: Icon(Icons.image_outlined),
                      label: Text(AppText.imageView),
                    ),
                  ],
                  selected: {_display},
                  onSelectionChanged: (selection) {
                    setState(() => _display = selection.first);
                  },
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 12, 22, 0),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(24),
                  child: SizedBox(
                    height: 290,
                    width: double.infinity,
                    child: _display == _PlanetDisplay.model
                        ? PlanetModelViewer(
                            key: ValueKey(planet.modelAsset),
                            assetPath: planet.modelAsset,
                            planetName: planet.name,
                          )
                        : ColoredBox(
                            color: AppColors.surface,
                            child: Center(
                              child: PlanetImage(
                                assetPath: planet.imageAsset,
                                semanticLabel: planet.name,
                                size: 270,
                              ),
                            ),
                          ),
                  ),
                ),
              ),
              if (_display == _PlanetDisplay.model)
                const Padding(
                  padding: EdgeInsets.only(top: 8),
                  child: Center(
                    child: Text(
                      AppText.modelInteractionHint,
                      style: TextStyle(color: AppColors.gray, fontSize: 12),
                    ),
                  ),
                ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 24, 22, 24),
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
                      planet.about,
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
                    PlanetFactsGrid(planet: planet),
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