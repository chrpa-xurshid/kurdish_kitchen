import '../models/restaurant_station.dart';

/// Curated coordinates and cultural metadata for the Phase 3 Kurdish restaurant scene.
/// Positions align naturally with our custom `restaurant_interior.jpg` illustration:
/// kitchen stations on the sunlit left side, dining tables & decor on the cozy right side.
class RestaurantLayout {
  RestaurantLayout._();

  static const List<RestaurantStation> stations = [
    // --- Kitchen Zone (Left side) ---
    RestaurantStation(
      id: 'clay_oven',
      name: 'Clay Oven',
      kurdishName: 'تەندوور',
      zone: StationZone.kitchen,
      kind: StationKind.clayOven,
      normX: 0.11,
      normY: 0.43,
      chefStandX: 0.21,
      chefStandY: 0.66,
      description:
          'Traditional warm clay oven for baking golden Kurdish flatbread right before serving!',
      readyBadge: 'Flatbread Baking • Phase 4',
      unlockPhase: 4,
      hasWarmGlow: true,
      hasSteam: true,
    ),
    RestaurantStation(
      id: 'copper_pot',
      name: 'Dolma Stove',
      kurdishName: 'مەنجەڵی دۆڵمە',
      zone: StationZone.kitchen,
      kind: StationKind.copperPot,
      normX: 0.21,
      normY: 0.40,
      chefStandX: 0.28,
      chefStandY: 0.66,
      description:
          'Gleaming copper pot simmering colorful grape leaves, zucchini, peppers, and sweet onions.',
      readyBadge: 'Dolma Simmering • Phase 4',
      unlockPhase: 4,
      linkedDishId: 'dolma',
      hasSteam: true,
      hasWarmGlow: true,
    ),
    RestaurantStation(
      id: 'tea_samovar',
      name: 'Çay Station',
      kurdishName: 'چایخانە و سەماوەر',
      zone: StationZone.kitchen,
      kind: StationKind.teaSamovar,
      normX: 0.39,
      normY: 0.39,
      chefStandX: 0.41,
      chefStandY: 0.66,
      description:
          'Steaming brass teapot pouring fragrant ruby-amber Kurdish çay into tulip glasses.',
      readyBadge: 'Tea Pouring • Phase 4',
      unlockPhase: 4,
      linkedDishId: 'kurdish_tea',
      hasSteam: true,
    ),
    RestaurantStation(
      id: 'prep_board',
      name: 'Herb & Prep Counter',
      kurdishName: 'مێزی ئامادەکاری',
      zone: StationZone.kitchen,
      kind: StationKind.prepBoard,
      normX: 0.24,
      normY: 0.58,
      chefStandX: 0.34,
      chefStandY: 0.72,
      description:
          'Fresh parsley, dill, lemons, and golden flatbread baskets ready for happy little chefs!',
      readyBadge: 'Chopping & Rolling • Phase 4',
      unlockPhase: 4,
      linkedDishId: 'dolma',
    ),
    RestaurantStation(
      id: 'kebab_grill',
      name: 'Spice & Grill Corner',
      kurdishName: 'مەنقەڵ و بەهارات',
      zone: StationZone.kitchen,
      kind: StationKind.kebabGrill,
      normX: 0.33,
      normY: 0.52,
      chefStandX: 0.39,
      chefStandY: 0.70,
      description:
          'Aromatic Kurdish spice jars and cozy grill corner prepared for juicy skewers & tomatoes.',
      readyBadge: 'Kebab Grilling • Phase 4',
      unlockPhase: 4,
      linkedDishId: 'kebab',
      hasWarmGlow: true,
    ),

    // --- Dining Hall Zone (Right side) ---
    RestaurantStation(
      id: 'serving_counter',
      name: 'Serving Counter',
      kurdishName: 'پێشکەشگەی خواردن',
      zone: StationZone.dining,
      kind: StationKind.servingCounter,
      normX: 0.52,
      normY: 0.57,
      chefStandX: 0.50,
      chefStandY: 0.72,
      description:
          'Ring the golden service bell when warm Kurdish dishes are ready for smiling guests!',
      readyBadge: 'Serving Orders • Phase 5',
      unlockPhase: 5,
    ),
    RestaurantStation(
      id: 'window_table',
      name: 'Window Table',
      kurdishName: 'مێزی پەنجەرە',
      zone: StationZone.dining,
      kind: StationKind.diningTable,
      normX: 0.74,
      normY: 0.53,
      chefStandX: 0.63,
      chefStandY: 0.68,
      description:
          'Sunlit family booth overlooking the green Zagros hills with patterned kilim cushions.',
      readyBadge: 'Guest Seating • Phase 5',
      unlockPhase: 5,
    ),
    RestaurantStation(
      id: 'courtyard_table',
      name: 'Cozy Family Table',
      kurdishName: 'مێزی خێزان',
      zone: StationZone.dining,
      kind: StationKind.diningTable,
      normX: 0.84,
      normY: 0.69,
      chefStandX: 0.70,
      chefStandY: 0.74,
      description:
          'Inviting carved oak table set with turquoise ceramic plates and fresh wildflowers.',
      readyBadge: 'Upgradeable Seats • Phase 6',
      unlockPhase: 6,
    ),
    RestaurantStation(
      id: 'decor_corner',
      name: 'Lantern & Rug Decor',
      kurdishName: 'چرا و فەرشی کوردی',
      zone: StationZone.dining,
      kind: StationKind.lanternDecor,
      normX: 0.79,
      normY: 0.25,
      chefStandX: 0.61,
      chefStandY: 0.66,
      description:
          'Ornate brass lanterns and colorful woven rugs giving the restaurant its warm Kurdish charm!',
      readyBadge: 'Decor Upgrades • Phase 6',
      unlockPhase: 6,
      hasWarmGlow: true,
    ),
  ];

  /// Normalized positions of overhead brass lanterns for glowing evening halos.
  static const List<(double x, double y, double radius)> lanternGlows = [
    (0.21, 0.14, 72),
    (0.30, 0.18, 60),
    (0.37, 0.22, 50),
    (0.76, 0.23, 62),
    (0.87, 0.16, 78),
  ];

  static List<RestaurantStation> byZone(StationZone zone) =>
      stations.where((s) => s.zone == zone).toList();
}
