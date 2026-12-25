import '../core/constants/app_assets.dart';
import '../models/cooking_recipe.dart';

/// Playable traditional Kurdish recipes for Phase 4 Cooking Studio.
/// Every step uses gentle, positive interactions with no fail/burn timer so
/// children always enjoy cooking and learning Kurdish dishes.
class CookingRecipes {
  CookingRecipes._();

  static const List<CookingRecipe> all = [
    CookingRecipe(
      dishId: 'dolma',
      name: 'Kurdish Dolma',
      kurdishName: 'دۆڵمە',
      coinReward: 35,
      completedImageAsset: AppAssets.dishDolma,
      steps: [
        CookingStepSpec(
          kind: CookingStepKind.wash,
          title: 'Wash Veggies',
          kurdishTitle: 'شۆردنی سەوزە',
          instruction:
              'Tap each fresh veggie to wash it in sparkling water bubbles!',
          actionLabel: 'Wash Next',
          targetTaps: 4,
          sfx: CookingSfxKind.pour,
          itemLabels: ['Grape Leaves', 'Red Pepper', 'Zucchini', 'Sweet Onion'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.mix,
          title: 'Mix Rice & Herbs',
          kurdishTitle: 'تێکەڵکردنی برنج',
          instruction:
              'Tap Stir to fluff the rice, parsley, dill, and warm spices together!',
          actionLabel: 'Stir Bowl',
          targetTaps: 5,
          sfx: CookingSfxKind.stir,
          itemLabels: ['Fluffy Rice', 'Fresh Dill', 'Parsley', 'Sweet Spice'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.fillPot,
          title: 'Roll & Fill Pot',
          kurdishTitle: 'پێچانەوە و تێکردن',
          instruction:
              'Gently tuck every stuffed piece into the shining copper pot!',
          actionLabel: 'Tuck Piece',
          targetTaps: 4,
          sfx: CookingSfxKind.chop,
          itemLabels: ['Grape Roll', 'Pepper', 'Zucchini', 'Onion'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.simmer,
          title: 'Simmer with Lemon',
          kurdishTitle: 'لێنان بە لیمۆ',
          instruction:
              'Tap Simmer to cook cozy until juicy lemon steam rises!',
          actionLabel: 'Simmer!',
          targetTaps: 4,
          sfx: CookingSfxKind.sizzle,
          itemLabels: ['Squeeze Lemon', 'Gentle Flame', 'Steam Up', 'Ready!'],
        ),
      ],
    ),
    CookingRecipe(
      dishId: 'kurdish_tea',
      name: 'Sweet Kurdish Tea',
      kurdishName: 'چای کوردی',
      coinReward: 15,
      completedImageAsset: AppAssets.dishTea,
      steps: [
        CookingStepSpec(
          kind: CookingStepKind.wash,
          title: 'Fresh Water',
          kurdishTitle: 'ئاوی پاک',
          instruction:
              'Fill the brass samovar with cool mountain water!',
          actionLabel: 'Add Water',
          targetTaps: 3,
          sfx: CookingSfxKind.pour,
          itemLabels: ['Splash 1', 'Splash 2', 'Kettle Full'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.season,
          title: 'Steep Tea Leaves',
          kurdishTitle: 'چای دەمکردن',
          instruction:
              'Sprinkle fragrant black tea leaves so the pot warms gently!',
          actionLabel: 'Add Leaves',
          targetTaps: 3,
          sfx: CookingSfxKind.chop,
          itemLabels: ['Tea Leaf Scoop', 'Cardamom Hint', 'Warm Steep'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.pour,
          title: 'Pour Ruby Çay',
          kurdishTitle: 'تێکردنی چای',
          instruction:
              'Pour glowing ruby-amber tea into the tulip glass!',
          actionLabel: 'Pour Çay',
          targetTaps: 4,
          sfx: CookingSfxKind.pour,
          itemLabels: ['Warm Glass', 'Half Full', 'Glowing Ruby', 'Perfect!'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.plate,
          title: 'Sugar & Saucer',
          kurdishTitle: 'شەکر و ژێرپیاڵە',
          instruction:
              'Place two sparkling sugar cubes and a tiny golden spoon!',
          actionLabel: 'Add Garnish',
          targetTaps: 3,
          sfx: CookingSfxKind.sparkle,
          itemLabels: ['Sugar Cube 1', 'Sugar Cube 2', 'Golden Spoon'],
        ),
      ],
    ),
    CookingRecipe(
      dishId: 'kebab',
      name: 'Kurdish Kebab Platter',
      kurdishName: 'کەبابی کوردی',
      coinReward: 45,
      steps: [
        CookingStepSpec(
          kind: CookingStepKind.season,
          title: 'Season Mix',
          kurdishTitle: 'بەهاراتکردن',
          instruction:
              'Add sweet onion, fresh parsley, sumac, and warm herbs!',
          actionLabel: 'Add Spice',
          targetTaps: 4,
          sfx: CookingSfxKind.chop,
          itemLabels: ['Grated Onion', 'Parsley', 'Sumac', 'Black Pepper'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.skewer,
          title: 'Build Skewers',
          kurdishTitle: 'دانانی شیش',
          instruction:
              'Slide savory kebab, juicy tomato, and green pepper onto skewers!',
          actionLabel: 'Add Piece',
          targetTaps: 4,
          sfx: CookingSfxKind.chop,
          itemLabels: ['Kebab Skewer', 'Tomato', 'Green Pepper', 'Second Skewer'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.grill,
          title: 'Grill to Golden',
          kurdishTitle: 'برژاندن',
          instruction:
              'Tap Flip to grill gently over cozy glowing embers!',
          actionLabel: 'Flip Skewer',
          targetTaps: 4,
          sfx: CookingSfxKind.sizzle,
          itemLabels: ['Warm Embers', 'First Flip', 'Golden Brown', 'Sizzling Hot'],
        ),
        CookingStepSpec(
          kind: CookingStepKind.plate,
          title: 'Plate on Flatbread',
          kurdishTitle: 'نان و پێشکەشکردن',
          instruction:
              'Set warm nan flatbread down and slide sizzling skewers on top!',
          actionLabel: 'Plate Dish',
          targetTaps: 3,
          sfx: CookingSfxKind.sparkle,
          itemLabels: ['Warm Nan', 'Add Skewers', 'Roasted Tomato'],
        ),
      ],
    ),
  ];

  static CookingRecipe? byDishId(String? id) {
    if (id == null) return null;
    for (final recipe in all) {
      if (recipe.dishId == id) return recipe;
    }
    return null;
  }
}
