import '../models/planet.dart';

/// All planets in order from the Sun.
const List<Planet> planets = [
  Planet(
    name: 'Mercury',
    tagline: 'The Swift Messenger',
    description:
        'Mercury is the smallest planet in the solar system and the closest one to the Sun. It is not the hottest planet, as it has almost no atmosphere to retain heat. Its cratered surface resembles our Moon, and it experiences extreme temperature swings between day and night. Mercury races around the Sun faster than any other planet, completing one orbit in just 88 Earth days.',
    imageAsset: 'assets/images/planets/mercury.png',
    modelAsset: 'assets/models/mercury.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '57909050'),
      PlanetStat('Length of Day (hours)', '4222.6'),
      PlanetStat('Orbital Period (Earth years)', '0.24'),
      PlanetStat('Radius (km)', '2439.7'),
      PlanetStat('Mass (kg)', '3.30 × 10²³'),
      PlanetStat('Gravity (m/s²)', '3.7'),
      PlanetStat('Surface Area (km²)', '7.48 × 10⁷'),
    ],
  ),
  Planet(
    name: 'Venus',
    tagline: "Earth's Twin",
    description:
        "Venus is the second planet from the Sun and is often called Earth's twin because of its similar size and mass. However, it has a thick, toxic atmosphere filled with carbon dioxide that traps heat in a runaway greenhouse effect, making it the hottest planet in our solar system. Its surface is hidden beneath dense clouds of sulfuric acid, and it spins in the opposite direction to most planets.",
    imageAsset: 'assets/images/planets/venus.png',
    modelAsset: 'assets/models/venus.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '108209475'),
      PlanetStat('Length of Day (hours)', '2802'),
      PlanetStat('Orbital Period (Earth years)', '0.62'),
      PlanetStat('Radius (km)', '6051.8'),
      PlanetStat('Mass (kg)', '4.87 × 10²⁴'),
      PlanetStat('Gravity (m/s²)', '8.87'),
      PlanetStat('Surface Area (km²)', '4.60 × 10⁸'),
    ],
  ),
  Planet(
    name: 'Earth',
    tagline: 'Our Blue Marble',
    description:
        "Earth is the only known planet in the universe that supports life. Its unique combination of factors, including liquid water, a breathable atmosphere, and a suitable distance from the Sun, has created the ideal conditions for the development of complex organisms. Earth's magnetic field protects it from harmful solar radiation, and its atmosphere helps to regulate temperature and weather patterns.",
    imageAsset: 'assets/images/planets/earth.png',
    modelAsset: 'assets/models/earth.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '149598026'),
      PlanetStat('Length of Day (hours)', '23.93'),
      PlanetStat('Orbital Period (Earth years)', '1'),
      PlanetStat('Radius (km)', '6371'),
      PlanetStat('Mass (kg)', '5.972 × 10²⁴'),
      PlanetStat('Gravity (m/s²)', '9.81'),
      PlanetStat('Surface Area (km²)', '5.10 × 10⁸'),
    ],
  ),
  Planet(
    name: 'Mars',
    tagline: 'The Red Planet',
    description:
        'Mars is the fourth planet from the Sun and is known as the Red Planet because of the iron oxide, or rust, that covers its surface. It has a thin atmosphere, polar ice caps, and the largest volcano and canyon in the solar system. Scientists have found evidence that liquid water once flowed across Mars, making it a prime candidate in the search for past life beyond Earth.',
    imageAsset: 'assets/images/planets/mars.png',
    modelAsset: 'assets/models/mars.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '227943824'),
      PlanetStat('Length of Day (hours)', '24.66'),
      PlanetStat('Orbital Period (Earth years)', '1.88'),
      PlanetStat('Radius (km)', '3389.5'),
      PlanetStat('Mass (kg)', '6.42 × 10²³'),
      PlanetStat('Gravity (m/s²)', '3.71'),
      PlanetStat('Surface Area (km²)', '1.44 × 10⁸'),
    ],
  ),
  Planet(
    name: 'Jupiter',
    tagline: 'The Giant Planet',
    description:
        "Jupiter is the largest planet in our solar system, a gas giant with a mass more than twice that of all the other planets combined. Its iconic Great Red Spot is a giant storm that has raged for hundreds of years, and it is surrounded by dozens of moons. Jupiter's strong magnetic field and rapid rotation make it one of the most dynamic and fascinating worlds to study.",
    imageAsset: 'assets/images/planets/jupiter.png',
    modelAsset: 'assets/models/jupiter.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '778340821'),
      PlanetStat('Length of Day (hours)', '9.93'),
      PlanetStat('Orbital Period (Earth years)', '11.86'),
      PlanetStat('Radius (km)', '69911'),
      PlanetStat('Mass (kg)', '1.898 × 10²⁷'),
      PlanetStat('Gravity (m/s²)', '24.79'),
      PlanetStat('Surface Area (km²)', '6.14 × 10¹⁰'),
    ],
  ),
  Planet(
    name: 'Saturn',
    tagline: 'The Ringed Giant',
    description:
        'Saturn is the sixth planet from the Sun and is famous for its spectacular ring system made of ice and rock. It is a gas giant composed mostly of hydrogen and helium, and it is the least dense planet in the solar system. Saturn has dozens of confirmed moons, including Titan, which has a thick atmosphere and lakes of liquid methane on its surface.',
    imageAsset: 'assets/images/planets/saturn.png',
    modelAsset: 'assets/models/saturn.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '1426666422'),
      PlanetStat('Length of Day (hours)', '10.7'),
      PlanetStat('Orbital Period (Earth years)', '29.46'),
      PlanetStat('Radius (km)', '58232'),
      PlanetStat('Mass (kg)', '5.683 × 10²⁶'),
      PlanetStat('Gravity (m/s²)', '10.44'),
      PlanetStat('Surface Area (km²)', '4.27 × 10¹⁰'),
    ],
  ),
  Planet(
    name: 'Uranus',
    tagline: 'The Ice Giant',
    description:
        'Uranus is the seventh planet from the Sun and is an ice giant with a pale blue-green color caused by methane in its atmosphere. It is unique among the planets because it rotates on its side, likely due to a collision in its early history. Uranus experiences extreme seasons that last for decades and is surrounded by faint rings and many small moons.',
    imageAsset: 'assets/images/planets/uranus.png',
    modelAsset: 'assets/models/uranus.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '2870658186'),
      PlanetStat('Length of Day (hours)', '17.24'),
      PlanetStat('Orbital Period (Earth years)', '84.01'),
      PlanetStat('Radius (km)', '25362'),
      PlanetStat('Mass (kg)', '8.681 × 10²⁵'),
      PlanetStat('Gravity (m/s²)', '8.87'),
      PlanetStat('Surface Area (km²)', '8.08 × 10⁹'),
    ],
  ),
  Planet(
    name: 'Neptune',
    tagline: 'The Windy Planet',
    description:
        'Neptune is the eighth and farthest known planet from the Sun and is an ice giant with a deep blue color. It has the strongest winds in the solar system, reaching speeds of more than 2,000 kilometers per hour. Neptune was the first planet located through mathematical predictions rather than observations, and it is orbited by Triton, the largest of its many moons.',
    imageAsset: 'assets/images/planets/neptune.png',
    modelAsset: 'assets/models/neptune.glb',
    stats: [
      PlanetStat('Distance from Sun (km)', '4498396441'),
      PlanetStat('Length of Day (hours)', '16.11'),
      PlanetStat('Orbital Period (Earth years)', '164.8'),
      PlanetStat('Radius (km)', '24622'),
      PlanetStat('Mass (kg)', '1.024 × 10²⁶'),
      PlanetStat('Gravity (m/s²)', '11.15'),
      PlanetStat('Surface Area (km²)', '7.62 × 10⁹'),
    ],
  ),
];

/// Earth is the planet shown first on the Home screen.
const int initialPlanetIndex = 2;
