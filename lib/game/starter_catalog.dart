import '../core/constants/app_assets.dart';
import '../core/theme/app_colors.dart';
import '../models/dish_item.dart';
import '../models/outfit_item.dart';
import '../models/shop_item.dart';
import 'game_phase.dart';

/// Read-only curated starter catalog for Phase 1 previews.
/// Later phases will hook interactive cooking and coin purchases directly to these models.
class StarterCatalog {
  StarterCatalog._();

  static const List<DishItem> dishes = [
    DishItem(
      id: 'dolma',
      name: 'Kurdish Dolma',
      kurdishName: 'Dolma',
      description:
          'Colorful grape leaves, peppers, zucchini, and sweet onions filled with herbed rice and lemon.',
      coinReward: 35,
      unlockCost: 0,
      prepSteps: [
        'Wash fresh grape leaves & veggies',
        'Mix fluffy rice, herbs & warm spices',
        'Roll & gently fill each vegetable',
        'Simmer cozy in a copper pot with lemon',
      ],
      unlockPhase: 4,
      imageAsset: AppAssets.dishDolma,
      isStarter: true,
    ),
    DishItem(
      id: 'kurdish_tea',
      name: 'Sweet Kurdish Tea',
      kurdishName: 'Çay',
      description:
          'Fragrant ruby-amber tea served steaming hot in a delicate tulip glass with sugar cubes.',
      coinReward: 15,
      unlockCost: 0,
      prepSteps: [
        'Warm fresh mountain water in the teapot',
        'Steep fragrant black tea leaves gently',
        'Pour ruby-bright çay into tulip glasses',
        'Place neatly on a turquoise saucer with sugar',
      ],
      unlockPhase: 4,
      imageAsset: AppAssets.dishTea,
      isStarter: true,
    ),
    DishItem(
      id: 'kebab',
      name: 'Kurdish Kebab Platter',
      kurdishName: 'Kebab',
      description:
          'Juicy spiced skewers grilled beside sweet tomatoes, peppers, and warm flatbread.',
      coinReward: 45,
      unlockCost: 140,
      prepSteps: [
        'Season minced meat with herbs & onion',
        'Press evenly onto flat metal skewers',
        'Grill until warm and golden with veggies',
        'Serve hot over freshly baked flatbread',
      ],
      unlockPhase: 4,
    ),
    DishItem(
      id: 'kubba',
      name: 'Golden Kubba',
      kurdishName: 'Kutilk / Kubba',
      description:
          'Crisp golden bulgur shells filled with tasty spiced stuffing and served with cool mint yogurt.',
      coinReward: 40,
      unlockCost: 180,
      prepSteps: [
        'Shape soft golden bulgur dough',
        'Fill with savory herb stuffing',
        'Pinch into neat smiling crescents',
        'Cook golden & garnish with fresh mint',
      ],
      unlockPhase: 6,
    ),
  ];

  static const List<OutfitItem> outfits = [
    OutfitItem(
      id: 'zagros_turquoise',
      name: 'Zagros Turquoise',
      kurdishTitle: 'Şînê Zagros',
      description:
          'Embroidered turquoise waistcoat paired with a woven red-gold waist sash and terracotta apron.',
      primaryColor: AppColors.turquoise,
      sashColor: AppColors.pomegranate,
      apronColor: AppColors.terracotta,
      isStarter: true,
    ),
    OutfitItem(
      id: 'newroz_saffron',
      name: 'Newroz Saffron',
      kurdishTitle: 'Zêrê Newrozê',
      description:
          'Sunny saffron-gold vest inspired by spring mountain blossoms and festive celebrations.',
      primaryColor: AppColors.saffron,
      sashColor: AppColors.turquoise,
      apronColor: AppColors.olive,
    ),
    OutfitItem(
      id: 'pomegranate_joy',
      name: 'Pomegranate Joy',
      kurdishTitle: 'Hinarê Şad',
      description:
          'Cheerful coral-red vest celebrating autumn orchards with warm golden trim.',
      primaryColor: AppColors.pomegranate,
      sashColor: AppColors.saffron,
      apronColor: AppColors.skyBlue,
    ),
    OutfitItem(
      id: 'spring_olive',
      name: 'Valley Olive',
      kurdishTitle: 'Keskê Gelî',
      description:
          'Fresh garden-green vest echoing sunlit olive trees across Kurdish hillsides.',
      primaryColor: AppColors.olive,
      sashColor: AppColors.saffron,
      apronColor: AppColors.terracotta,
    ),
  ];

  static const List<ShopItem> shopItems = [
    ShopItem(
      id: 'table_oak',
      name: 'Carved Oak Table',
      category: ShopCategory.tables,
      cost: 80,
      description: 'Adds cozy seating for 2 extra happy guests.',
      previewIconKey: 'table',
    ),
    ShopItem(
      id: 'chair_cushions',
      name: 'Kilim Chair Cushions',
      category: ShopCategory.tables,
      cost: 65,
      description: 'Soft patterned cushions that make guests smile longer.',
      previewIconKey: 'chair',
    ),
    ShopItem(
      id: 'decor_lanterns',
      name: 'Brass Hanging Lanterns',
      category: ShopCategory.decor,
      cost: 95,
      description: 'Warm glowing lanterns overhead for cozy charm.',
      previewIconKey: 'lantern',
    ),
    ShopItem(
      id: 'decor_rug',
      name: 'Heritage Woven Rug',
      category: ShopCategory.decor,
      cost: 110,
      description: 'Vibrant diamond-pattern rug across the dining floor.',
      previewIconKey: 'rug',
    ),
    ShopItem(
      id: 'gear_clay_oven',
      name: 'Double Clay Oven',
      category: ShopCategory.equipment,
      cost: 150,
      description: 'Bake warm flatbread twice as fast!',
      previewIconKey: 'oven',
      requiredLevel: 2,
    ),
    ShopItem(
      id: 'gear_copper_pot',
      name: 'Shining Copper Dolma Pot',
      category: ShopCategory.equipment,
      cost: 120,
      description: 'Cooks hearty Kurdish Dolma with extra sparkle.',
      previewIconKey: 'pot',
    ),
    ShopItem(
      id: 'dish_kebab_unlock',
      name: 'Kurdish Kebab Recipe',
      category: ShopCategory.dishes,
      cost: 140,
      description: 'Unlock grilled skewers on flatbread for your menu.',
      previewIconKey: 'kebab',
    ),
    ShopItem(
      id: 'dish_kubba_unlock',
      name: 'Golden Kubba Recipe',
      category: ShopCategory.dishes,
      cost: 180,
      description: 'Unlock crispy spiced kubba with cool mint yogurt.',
      previewIconKey: 'kubba',
      imageAsset: AppAssets.dishDolma,
    ),
    ShopItem(
      id: 'ext_pomegranate_arch',
      name: 'Pomegranate Garden Arch',
      category: ShopCategory.exterior,
      cost: 200,
      description: 'Flowering balcony arch welcoming guests from the valley.',
      previewIconKey: 'arch',
      requiredLevel: 3,
    ),
    ShopItem(
      id: 'ext_bunting',
      name: 'Festive Kilim Bunting',
      category: ShopCategory.exterior,
      cost: 75,
      description: 'Colorful pennants fluttering in the Zagros breeze.',
      previewIconKey: 'bunting',
    ),
  ];

  static const List<GamePhase> roadmap = [
    GamePhase(
      number: 1,
      title: 'Foundation & Home Screen',
      summary: 'Architecture, theme, custom art, audio, and responsive UI.',
      status: PhaseStatus.completed,
    ),
    GamePhase(
      number: 2,
      title: 'Chef Character & Wardrobe',
      summary: 'Interactive Kurdish clothing customization and animations.',
      status: PhaseStatus.completed,
    ),
    GamePhase(
      number: 3,
      title: 'Restaurant & Kitchen',
      summary: 'Playable 2D dining hall, stations, and interactive counters.',
      status: PhaseStatus.completed,
    ),
    GamePhase(
      number: 4,
      title: 'Kurdish Cooking Mechanics',
      summary: 'Step-by-step chopping, rolling, grilling, and pouring games.',
      status: PhaseStatus.active,
    ),
    GamePhase(
      number: 5,
      title: 'Customers & Rewards',
      summary: 'Friendly guests, dish orders, reactions, and coin tips.',
      status: PhaseStatus.upcoming,
    ),
    GamePhase(
      number: 6,
      title: 'Upgrades & Progression',
      summary: 'Buy tables, rugs, ovens, exterior upgrades, and new recipes.',
      status: PhaseStatus.upcoming,
    ),
    GamePhase(
      number: 7,
      title: 'Polish & Web Deployment',
      summary: 'Performance tuning, QA testing, and live web release.',
      status: PhaseStatus.upcoming,
    ),
    GamePhase(
      number: 8,
      title: 'Android & iOS Launch',
      summary: 'Mobile icons, store builds, and device polish.',
      status: PhaseStatus.upcoming,
    ),
  ];
}
