/// Model describing a traditional Kurdish dish in the game menu.
class DishItem {
  const DishItem({
    required this.id,
    required this.name,
    required this.kurdishName,
    required this.description,
    required this.coinReward,
    required this.unlockCost,
    required this.prepSteps,
    required this.unlockPhase,
    this.imageAsset,
    this.isStarter = false,
  });

  final String id;
  final String name;
  final String kurdishName;
  final String description;
  final int coinReward;
  final int unlockCost;
  final List<String> prepSteps;
  final int unlockPhase;
  final String? imageAsset;
  final bool isStarter;
}
