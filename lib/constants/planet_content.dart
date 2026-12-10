import '../models/planet.dart';
import 'app_assets.dart';
import 'app_text.dart';

class PlanetContent {
  static const sun = Planet(
    name: AppText.sun,
    imageAsset: AppAssets.sun,
    title: "The Sun: Our Solar System's Star",
    about:
        'The Sun is the heart of our solar system, a massive ball of plasma that provides heat, light, and energy to everything within its gravitational pull. Its immense size and temperature are fueled by nuclear fusion, a process that combines hydrogen atoms into helium, releasing vast amounts of energy. The Sun’s magnetic field is constantly changing and can cause sunspots and solar flares.',
    distanceFromSun: '0 km',
    lengthOfDay: AppText.notAvailable,
    orbitalPeriod: AppText.notAvailable,
    radius: '695,700 km',
    mass: '1.989 × 10³⁰ kg',
    gravity: '274 m/s²',
    surfaceArea: '6.09 × 10¹² km²',
    isStar: true,
  );

  static const mercury = Planet(
    name: 'Mercury',
    imageAsset: AppAssets.mercury,
    title: 'Mercury: The Closest Planet',
    about:
        'Mercury is the smallest planet and the closest one to the Sun. Its rocky surface is covered with craters, and temperatures change a lot between day and night.',
    distanceFromSun: '57,909,227 km',
    lengthOfDay: '1,407.6 hours',
    orbitalPeriod: '0.24 Earth years',
    radius: '2,439.7 km',
    mass: '3.301 × 10²³ kg',
    gravity: '3.7 m/s²',
    surfaceArea: '7.48 × 10⁷ km²',
  );

  static const venus = Planet(
    name: 'Venus',
    imageAsset: AppAssets.venus,
    title: "Venus: Earth's Toxic Twin",
    about:
        'Venus is often called Earth’s twin because it is similar in size and composition. Its thick atmosphere traps heat, making it the hottest planet in our solar system. It is also covered by clouds of sulfuric acid.',
    distanceFromSun: '108,209,072 km',
    lengthOfDay: '5,832.2 hours',
    orbitalPeriod: '0.62 Earth years',
    radius: '6,051.8 km',
    mass: '4.867 × 10²⁴ kg',
    gravity: '8.87 m/s²',
    surfaceArea: '4.60 × 10⁸ km²',
  );

  static const earth = Planet(
    name: 'Earth',
    imageAsset: AppAssets.earth,
    title: 'Earth: Our Blue Marble',
    about:
        'Earth is the only known planet that supports life. Liquid water, a breathable atmosphere, and the right distance from the Sun make it a home for many forms of life. Its magnetic field helps protect it from solar radiation.',
    distanceFromSun: '149,598,026 km',
    lengthOfDay: '23.93 hours',
    orbitalPeriod: '1 Earth year',
    radius: '6,371 km',
    mass: '5.972 × 10²⁴ kg',
    gravity: '9.81 m/s²',
    surfaceArea: '5.10 × 10⁸ km²',
  );

  static const mars = Planet(
    name: 'Mars',
    imageAsset: AppAssets.mars,
    title: 'Mars: The Red Planet',
    about:
        'Mars is a cold, rocky world with a thin atmosphere. Iron oxide gives it its red color. It has polar ice caps, ancient riverbeds, and large volcanoes, so it is one of the main places scientists explore for signs of past life.',
    distanceFromSun: '227,943,824 km',
    lengthOfDay: '24.62 hours',
    orbitalPeriod: '1.88 Earth years',
    radius: '3,389.5 km',
    mass: '6.39 × 10²³ kg',
    gravity: '3.71 m/s²',
    surfaceArea: '1.45 × 10⁸ km²',
  );

  static const jupiter = Planet(
    name: 'Jupiter',
    imageAsset: AppAssets.jupiter,
    title: 'Jupiter: The Gas Giant',
    about:
        'Jupiter is the largest planet in our solar system. It is a gas giant made mostly of hydrogen and helium. Its Great Red Spot is a huge storm, and the planet has many moons, including Europa.',
    distanceFromSun: '778,547,669 km',
    lengthOfDay: '9.92 hours',
    orbitalPeriod: '11.86 Earth years',
    radius: '69,911 km',
    mass: '1.898 × 10²⁷ kg',
    gravity: '24.79 m/s²',
    surfaceArea: '6.21 × 10¹⁵ km²',
  );

  static const saturn = Planet(
    name: 'Saturn',
    imageAsset: AppAssets.saturn,
    title: 'Saturn: The Ringed Planet',
    about:
        'Saturn is famous for its bright rings, made from countless pieces of ice and rock. It is a gas giant, and its largest moon, Titan, has a thick atmosphere and lakes of liquid on its surface.',
    distanceFromSun: '1,426,666,422 km',
    lengthOfDay: '10.66 hours',
    orbitalPeriod: '29.46 Earth years',
    radius: '58,232 km',
    mass: '5.683 × 10²⁶ kg',
    gravity: '10.44 m/s²',
    surfaceArea: '4.27 × 10¹⁵ km²',
  );

  static const uranus = Planet(
    name: 'Uranus',
    imageAsset: AppAssets.uranus,
    title: 'Uranus: The Tilted Planet',
    about:
        'Uranus is an ice giant with a very unusual tilt, which gives it extreme seasons. It has faint rings and a pale blue color caused by methane in its atmosphere.',
    distanceFromSun: '2,870,990,000 km',
    lengthOfDay: '17.24 hours',
    orbitalPeriod: '84.01 Earth years',
    radius: '25,362 km',
    mass: '8.681 × 10²⁵ kg',
    gravity: '8.69 m/s²',
    surfaceArea: '8.1 × 10¹⁵ km²',
  );

  static const neptune = Planet(
    name: 'Neptune',
    imageAsset: AppAssets.neptune,
    title: 'Neptune: The Distant World',
    about:
        'Neptune is the farthest planet from the Sun and another ice giant. It has a deep blue color and strong winds. Its moon Triton travels around the planet in the opposite direction from most large moons.',
    distanceFromSun: '4,498,252,900 km',
    lengthOfDay: '16.11 hours',
    orbitalPeriod: '164.8 Earth years',
    radius: '24,622 km',
    mass: '1.024 × 10²⁶ kg',
    gravity: '11.15 m/s²',
    surfaceArea: '7.65 × 10¹⁵ km²',
  );
}
