class Planet {
  const Planet({
    required this.name,
    required this.imageAsset,
    required this.modelAsset,
    required this.title,
    required this.about,
    required this.distanceFromSun,
    required this.lengthOfDay,
    required this.orbitalPeriod,
    required this.radius,
    required this.mass,
    required this.gravity,
    required this.surfaceArea,
    this.isStar = false,
  });

  final String name;
  final String imageAsset;
  final String modelAsset;
  final String title;
  final String about;
  final String distanceFromSun;
  final String lengthOfDay;
  final String orbitalPeriod;
  final String radius;
  final String mass;
  final String gravity;
  final String surfaceArea;
  final bool isStar;
}