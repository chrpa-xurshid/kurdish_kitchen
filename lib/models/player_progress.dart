/// Immutable player progress model persisted locally across sessions.
class PlayerProgress {
  const PlayerProgress({
    this.coins = 120,
    this.stars = 3,
    this.restaurantLevel = 1,
    this.dishesCooked = 0,
    this.selectedOutfitId = 'zagros_turquoise',
    this.unlockedDishIds = const {'dolma', 'kurdish_tea', 'kebab'},
  });

  final int coins;
  final int stars;
  final int restaurantLevel;
  final int dishesCooked;
  final String selectedOutfitId;
  final Set<String> unlockedDishIds;

  PlayerProgress copyWith({
    int? coins,
    int? stars,
    int? restaurantLevel,
    int? dishesCooked,
    String? selectedOutfitId,
    Set<String>? unlockedDishIds,
  }) {
    return PlayerProgress(
      coins: coins ?? this.coins,
      stars: stars ?? this.stars,
      restaurantLevel: restaurantLevel ?? this.restaurantLevel,
      dishesCooked: dishesCooked ?? this.dishesCooked,
      selectedOutfitId: selectedOutfitId ?? this.selectedOutfitId,
      unlockedDishIds: unlockedDishIds ?? this.unlockedDishIds,
    );
  }
}
