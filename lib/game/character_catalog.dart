import 'dart:math' as math;
import 'package:material_ui/material_ui.dart';
import '../core/theme/app_colors.dart';
import '../models/chef_character_config.dart';

/// Named color swatch shown in wardrobe pickers.
class ColorSwatchOption {
  const ColorSwatchOption({required this.label, required this.color});

  final String label;
  final Color color;
}

/// Complete traditional Kurdish chef outfit preset for instant 1-tap dress-up.
class ChefPreset {
  const ChefPreset({
    required this.id,
    required this.name,
    required this.kurdishTitle,
    required this.config,
  });

  final String id;
  final String name;
  final String kurdishTitle;
  final ChefCharacterConfig config;
}

/// Curated Phase 2 catalog for Kurdish clothing customization, safe nicknames,
/// vibrant fabric palettes, and joyful presets.
class CharacterCatalog {
  CharacterCatalog._();

  static const List<ColorSwatchOption> skinTones = [
    ColorSwatchOption(label: 'Porcelain', color: Color(0xFFFBE0C8)),
    ColorSwatchOption(label: 'Warm Peach', color: Color(0xFFF3C7A1)),
    ColorSwatchOption(label: 'Golden Sun', color: Color(0xFFE3A878)),
    ColorSwatchOption(label: 'Honey Olive', color: Color(0xFFC8875A)),
    ColorSwatchOption(label: 'Rich Cocoa', color: Color(0xFF9C603D)),
  ];

  static const List<ColorSwatchOption> hairColors = [
    ColorSwatchOption(label: 'Espresso', color: Color(0xFF2D1B14)),
    ColorSwatchOption(label: 'Chestnut', color: Color(0xFF4F301F)),
    ColorSwatchOption(label: 'Walnut', color: Color(0xFF7B4A2B)),
    ColorSwatchOption(label: 'Auburn', color: Color(0xFF9A462B)),
    ColorSwatchOption(label: 'Honey', color: Color(0xFFC98D3B)),
  ];

  static const List<ColorSwatchOption> fabricColors = [
    ColorSwatchOption(label: 'Zagros Teal', color: AppColors.turquoise),
    ColorSwatchOption(label: 'Newroz Gold', color: AppColors.saffron),
    ColorSwatchOption(label: 'Pomegranate', color: AppColors.pomegranate),
    ColorSwatchOption(label: 'Valley Olive', color: AppColors.olive),
    ColorSwatchOption(label: 'Royal Berry', color: AppColors.berry),
    ColorSwatchOption(label: 'Sky Blue', color: AppColors.skyBlue),
    ColorSwatchOption(label: 'Terracotta', color: AppColors.terracotta),
    ColorSwatchOption(label: 'Warm Cream', color: AppColors.cream),
  ];

  static const List<ColorSwatchOption> headwearColors = [
    ColorSwatchOption(label: 'Crisp White', color: Color(0xFFFFFFFF)),
    ColorSwatchOption(label: 'Zagros Teal', color: AppColors.turquoise),
    ColorSwatchOption(label: 'Pomegranate', color: AppColors.pomegranate),
    ColorSwatchOption(label: 'Newroz Gold', color: AppColors.saffron),
    ColorSwatchOption(label: 'Valley Olive', color: AppColors.olive),
    ColorSwatchOption(label: 'Royal Berry', color: AppColors.berry),
  ];

  /// Safe, positive, child-friendly chef names (no personal info required).
  static const List<String> chefNames = [
    'Little Chef',
    'Zana',
    'Darya',
    'Azad',
    'Hêvî',
    'Shirin',
    'Karwan',
    'Rojîn',
  ];

  static const List<ChefPreset> presets = [
    ChefPreset(
      id: 'zagros_classic',
      name: 'Zagros Classic',
      kurdishTitle: 'شێفی زاگرۆس',
      config: ChefCharacterConfig(
        chefName: 'Little Chef',
        outfitStyle: OutfitStyle.rankChoxe,
        outfitColor: AppColors.turquoise,
        outfitAccentColor: AppColors.saffron,
        headwearStyle: HeadwearStyle.chefHat,
        headwearColor: AppColors.white,
        sashStyle: SashStyle.kilimDiamond,
        sashColor: AppColors.pomegranate,
        apronStyle: ApronStyle.pocket,
        apronColor: AppColors.terracotta,
        heldTool: ChefTool.woodenSpoon,
      ),
    ),
    ChefPreset(
      id: 'newroz_star',
      name: 'Newroz Star',
      kurdishTitle: 'ئەستێرەی نەورۆز',
      config: ChefCharacterConfig(
        chefName: 'Rojîn',
        hairStyle: ChefHairStyle.braids,
        hairColor: Color(0xFF2D1B14),
        expression: ChefExpression.grin,
        outfitStyle: OutfitStyle.kirasFistan,
        outfitColor: AppColors.pomegranate,
        outfitAccentColor: AppColors.saffronLight,
        headwearStyle: HeadwearStyle.kufikCap,
        headwearColor: AppColors.saffron,
        sashStyle: SashStyle.festiveFringe,
        sashColor: AppColors.turquoise,
        apronStyle: ApronStyle.none,
        apronColor: AppColors.cream,
        heldTool: ChefTool.copperTeapot,
      ),
    ),
    ChefPreset(
      id: 'tea_master',
      name: 'Çay Master',
      kurdishTitle: 'وەستای چای',
      config: ChefCharacterConfig(
        chefName: 'Karwan',
        skinColor: Color(0xFFE3A878),
        hairStyle: ChefHairStyle.curly,
        hairColor: Color(0xFF4F301F),
        expression: ChefExpression.wink,
        outfitStyle: OutfitStyle.newrozTunic,
        outfitColor: AppColors.olive,
        outfitAccentColor: AppColors.saffron,
        headwearStyle: HeadwearStyle.cemedani,
        headwearColor: AppColors.pomegranate,
        sashStyle: SashStyle.goldenStripe,
        sashColor: AppColors.saffron,
        apronStyle: ApronStyle.embroidered,
        apronColor: AppColors.cream,
        heldTool: ChefTool.copperTeapot,
      ),
    ),
    ChefPreset(
      id: 'mountain_baker',
      name: 'Mountain Baker',
      kurdishTitle: 'نانەوای شاخ',
      config: ChefCharacterConfig(
        chefName: 'Darya',
        skinColor: Color(0xFFFBE0C8),
        hairStyle: ChefHairStyle.ponytail,
        hairColor: Color(0xFF7B4A2B),
        expression: ChefExpression.smile,
        outfitStyle: OutfitStyle.bistroVest,
        outfitColor: AppColors.skyBlue,
        outfitAccentColor: AppColors.saffronLight,
        headwearStyle: HeadwearStyle.bandana,
        headwearColor: AppColors.saffron,
        sashStyle: SashStyle.kilimDiamond,
        sashColor: AppColors.berry,
        apronStyle: ApronStyle.striped,
        apronColor: AppColors.cream,
        heldTool: ChefTool.flatbreadPaddle,
      ),
    ),
  ];

  /// Creates a playful random Kurdish chef outfit while keeping colors harmonious.
  static ChefCharacterConfig randomize(ChefCharacterConfig current,
      [math.Random? rng]) {
    final r = rng ?? math.Random();
    T pick<T>(List<T> items) => items[r.nextInt(items.length)];

    final outfitColor = pick(fabricColors.sublist(0, 6)).color;
    final sashCandidates =
        fabricColors.where((c) => c.color != outfitColor).toList();
    final sashColor = pick(sashCandidates).color;
    final apronColor = pick(fabricColors).color;

    return current.copyWith(
      hairStyle: pick(ChefHairStyle.values),
      expression: pick(ChefExpression.values),
      outfitStyle: pick(OutfitStyle.values),
      outfitColor: outfitColor,
      headwearStyle: pick(HeadwearStyle.values),
      headwearColor: pick(headwearColors).color,
      sashStyle: pick(SashStyle.values),
      sashColor: sashColor,
      apronStyle: pick(ApronStyle.values),
      apronColor: apronColor,
      heldTool: pick(ChefTool.values),
    );
  }
}
