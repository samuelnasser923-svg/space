/// A planet of our solar system with everything the screens need to show.
class Planet {
  const Planet({
    required this.name,
    required this.tagline,
    required this.description,
    required this.imageAsset,
    required this.modelAsset,
    required this.stats,
  });

  final String name;

  /// Short subtitle shown on the details screen, e.g. "Our Blue Marble".
  final String tagline;

  final String description;

  /// 2D artwork shown in the planets carousel.
  final String imageAsset;

  /// GLB model rendered on the details screen.
  final String modelAsset;

  /// Facts listed at the bottom of the details screen.
  final List<PlanetStat> stats;

  /// Details screen heading, e.g. "Earth: Our Blue Marble".
  String get title => '$name: $tagline';
}

/// A single "label : value" fact row.
class PlanetStat {
  const PlanetStat(this.label, this.value);

  final String label;
  final String value;

  String get text => '$label : $value';
}
