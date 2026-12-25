/// Which part of the Kurdish restaurant a station belongs to.
enum StationZone {
  kitchen('Kitchen', 'چێشتخانە'),
  dining('Dining Hall', 'ساڵۆن');

  const StationZone(this.label, this.kurdishLabel);
  final String label;
  final String kurdishLabel;
}

/// Specific interactive prop rendered in the restaurant environment.
enum StationKind {
  clayOven,
  copperPot,
  teaSamovar,
  prepBoard,
  kebabGrill,
  diningTable,
  servingCounter,
  lanternDecor,
}

/// Cozy time-of-day lighting mood inside the restaurant scene.
enum RestaurantLighting {
  morning('Morning Sun', 'بەیانی'),
  sunset('Golden Sunset', 'ئێوارە'),
  evening('Lantern Night', 'شەو');

  const RestaurantLighting(this.label, this.kurdishLabel);
  final String label;
  final String kurdishLabel;

  RestaurantLighting get next {
    final idx = (index + 1) % values.length;
    return values[idx];
  }
}

/// Immutable descriptor for an interactive station or area inside the Phase 3 scene.
class RestaurantStation {
  const RestaurantStation({
    required this.id,
    required this.name,
    required this.kurdishName,
    required this.zone,
    required this.kind,
    required this.normX,
    required this.normY,
    required this.chefStandX,
    required this.chefStandY,
    required this.description,
    required this.readyBadge,
    required this.unlockPhase,
    this.linkedDishId,
    this.hasSteam = false,
    this.hasWarmGlow = false,
  });

  final String id;
  final String name;
  final String kurdishName;
  final StationZone zone;
  final StationKind kind;

  /// Normalized (0..1) anchor inside the scene canvas.
  final double normX;
  final double normY;

  /// Where the player's custom chef stands when inspecting this station.
  final double chefStandX;
  final double chefStandY;

  final String description;
  final String readyBadge;
  final int unlockPhase;
  final String? linkedDishId;
  final bool hasSteam;
  final bool hasWarmGlow;
}
