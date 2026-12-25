/// Visual & interactive mini-game action for each cooking step.
enum CookingStepKind {
  wash,
  mix,
  fillPot,
  simmer,
  pour,
  season,
  skewer,
  grill,
  plate,
}

/// Tactile sound cue played on each interaction inside a cooking step.
enum CookingSfxKind {
  chop,
  stir,
  sizzle,
  pour,
  sparkle,
}

/// Single step specification inside a traditional Kurdish cooking recipe.
class CookingStepSpec {
  const CookingStepSpec({
    required this.kind,
    required this.title,
    required this.kurdishTitle,
    required this.instruction,
    required this.actionLabel,
    required this.targetTaps,
    required this.sfx,
    required this.itemLabels,
  });

  final CookingStepKind kind;
  final String title;
  final String kurdishTitle;
  final String instruction;
  final String actionLabel;
  final int targetTaps;
  final CookingSfxKind sfx;
  final List<String> itemLabels;
}

/// Complete playable multi-step Kurdish recipe for Phase 4 Cooking Studio.
class CookingRecipe {
  const CookingRecipe({
    required this.dishId,
    required this.name,
    required this.kurdishName,
    required this.coinReward,
    required this.steps,
    this.completedImageAsset,
  });

  final String dishId;
  final String name;
  final String kurdishName;
  final int coinReward;
  final List<CookingStepSpec> steps;
  final String? completedImageAsset;
}
