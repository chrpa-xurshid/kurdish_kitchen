/// Categories for the coin-based restaurant upgrade shop (unlocked in Phase 6).
enum ShopCategory {
  tables('Tables & Chairs'),
  decor('Decor'),
  equipment('Kitchen Gear'),
  dishes('Kurdish Dishes'),
  exterior('Exterior');

  const ShopCategory(this.label);
  final String label;
}

/// Data model for any purchasable restaurant upgrade item.
class ShopItem {
  const ShopItem({
    required this.id,
    required this.name,
    required this.category,
    required this.cost,
    required this.description,
    required this.previewIconKey,
    this.imageAsset,
    this.requiredLevel = 1,
  });

  final String id;
  final String name;
  final ShopCategory category;
  final int cost;
  final String description;
  final String previewIconKey;
  final String? imageAsset;
  final int requiredLevel;
}
