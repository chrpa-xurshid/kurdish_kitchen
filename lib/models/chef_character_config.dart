import 'package:material_ui/material_ui.dart';

/// Silhouette styles for traditional Kurdish chef clothing.
enum OutfitStyle {
  rankChoxe('Rank & Çoxe', 'ڕانک و چۆغە'),
  kirasFistan('Kiras & Fîstan', 'کراس و فستان'),
  newrozTunic('Newroz Tunic', 'جلی نەورۆز'),
  bistroVest('Kitchen Vest', 'ئیلەکی چێشتخانە');

  const OutfitStyle(this.label, this.kurdishLabel);
  final String label;
  final String kurdishLabel;
}

/// Hair style options for the child chef avatar.
enum ChefHairStyle {
  curly('Curly Waves'),
  classic('Classic Short'),
  braids('Twin Braids'),
  ponytail('High Ponytail');

  const ChefHairStyle(this.label);
  final String label;
}

/// Joyful child-friendly facial expressions.
enum ChefExpression {
  smile('Happy Smile'),
  wink('Cheerful Wink'),
  grin('Big Chef Grin');

  const ChefExpression(this.label);
  final String label;
}

/// Traditional Kurdish & chef headwear options.
enum HeadwearStyle {
  chefHat('Chef Hat', 'کڵاوی چێشتلێنەر'),
  cemedani('Cemedanî Wrap', 'جەمەدانی'),
  kufikCap('Golden Kûfik', 'کوفیک'),
  bandana('Kilim Bandana', 'سەربەند');

  const HeadwearStyle(this.label, this.kurdishLabel);
  final String label;
  final String kurdishLabel;
}

/// Woven Kurdish waist sash (`Piştwên`) styles.
enum SashStyle {
  kilimDiamond('Kilim Diamond'),
  goldenStripe('Golden Stripe'),
  festiveFringe('Festive Fringe');

  const SashStyle(this.label);
  final String label;
}

/// Kitchen apron styles worn over the traditional outfit.
enum ApronStyle {
  pocket('Cozy Pocket'),
  embroidered('Kilim Border'),
  striped('Cafe Stripes'),
  none('Show Full Outfit');

  const ApronStyle(this.label);
  final String label;
}

/// Interactive cooking tools held by the chef.
enum ChefTool {
  woodenSpoon('Wooden Spoon'),
  copperTeapot('Çay Teapot'),
  flatbreadPaddle('Bread Paddle'),
  goldenWhisk('Golden Whisk');

  const ChefTool(this.label);
  final String label;
}

/// Complete immutable configuration describing the player's customized Kurdish chef.
/// Serialized locally with zero personal data collection.
class ChefCharacterConfig {
  const ChefCharacterConfig({
    this.chefName = 'Little Chef',
    this.skinColor = const Color(0xFFF3C7A1),
    this.hairStyle = ChefHairStyle.classic,
    this.hairColor = const Color(0xFF4F301F),
    this.expression = ChefExpression.smile,
    this.outfitStyle = OutfitStyle.rankChoxe,
    this.outfitColor = const Color(0xFF1FA8A0),
    this.outfitAccentColor = const Color(0xFFF4B942),
    this.headwearStyle = HeadwearStyle.chefHat,
    this.headwearColor = const Color(0xFFFFFFFF),
    this.sashStyle = SashStyle.kilimDiamond,
    this.sashColor = const Color(0xFFE85D4A),
    this.apronStyle = ApronStyle.pocket,
    this.apronColor = const Color(0xFFC96A42),
    this.heldTool = ChefTool.woodenSpoon,
  });

  final String chefName;
  final Color skinColor;
  final ChefHairStyle hairStyle;
  final Color hairColor;
  final ChefExpression expression;
  final OutfitStyle outfitStyle;
  final Color outfitColor;
  final Color outfitAccentColor;
  final HeadwearStyle headwearStyle;
  final Color headwearColor;
  final SashStyle sashStyle;
  final Color sashColor;
  final ApronStyle apronStyle;
  final Color apronColor;
  final ChefTool heldTool;

  ChefCharacterConfig copyWith({
    String? chefName,
    Color? skinColor,
    ChefHairStyle? hairStyle,
    Color? hairColor,
    ChefExpression? expression,
    OutfitStyle? outfitStyle,
    Color? outfitColor,
    Color? outfitAccentColor,
    HeadwearStyle? headwearStyle,
    Color? headwearColor,
    SashStyle? sashStyle,
    Color? sashColor,
    ApronStyle? apronStyle,
    Color? apronColor,
    ChefTool? heldTool,
  }) {
    return ChefCharacterConfig(
      chefName: chefName ?? this.chefName,
      skinColor: skinColor ?? this.skinColor,
      hairStyle: hairStyle ?? this.hairStyle,
      hairColor: hairColor ?? this.hairColor,
      expression: expression ?? this.expression,
      outfitStyle: outfitStyle ?? this.outfitStyle,
      outfitColor: outfitColor ?? this.outfitColor,
      outfitAccentColor: outfitAccentColor ?? this.outfitAccentColor,
      headwearStyle: headwearStyle ?? this.headwearStyle,
      headwearColor: headwearColor ?? this.headwearColor,
      sashStyle: sashStyle ?? this.sashStyle,
      sashColor: sashColor ?? this.sashColor,
      apronStyle: apronStyle ?? this.apronStyle,
      apronColor: apronColor ?? this.apronColor,
      heldTool: heldTool ?? this.heldTool,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'chefName': chefName,
      'skinColor': skinColor.toARGB32(),
      'hairStyle': hairStyle.name,
      'hairColor': hairColor.toARGB32(),
      'expression': expression.name,
      'outfitStyle': outfitStyle.name,
      'outfitColor': outfitColor.toARGB32(),
      'outfitAccentColor': outfitAccentColor.toARGB32(),
      'headwearStyle': headwearStyle.name,
      'headwearColor': headwearColor.toARGB32(),
      'sashStyle': sashStyle.name,
      'sashColor': sashColor.toARGB32(),
      'apronStyle': apronStyle.name,
      'apronColor': apronColor.toARGB32(),
      'heldTool': heldTool.name,
    };
  }

  factory ChefCharacterConfig.fromJson(Map<String, dynamic> json) {
    T enumByName<T extends Enum>(List<T> values, Object? raw, T fallback) {
      if (raw is String) {
        for (final value in values) {
          if (value.name == raw) return value;
        }
      }
      return fallback;
    }

    Color colorFrom(Object? raw, Color fallback) {
      if (raw is int) return Color(raw);
      return fallback;
    }

    const d = ChefCharacterConfig();
    final nameRaw = json['chefName'];
    return ChefCharacterConfig(
      chefName: (nameRaw is String && nameRaw.trim().isNotEmpty)
          ? nameRaw.trim()
          : d.chefName,
      skinColor: colorFrom(json['skinColor'], d.skinColor),
      hairStyle: enumByName(ChefHairStyle.values, json['hairStyle'], d.hairStyle),
      hairColor: colorFrom(json['hairColor'], d.hairColor),
      expression:
          enumByName(ChefExpression.values, json['expression'], d.expression),
      outfitStyle:
          enumByName(OutfitStyle.values, json['outfitStyle'], d.outfitStyle),
      outfitColor: colorFrom(json['outfitColor'], d.outfitColor),
      outfitAccentColor:
          colorFrom(json['outfitAccentColor'], d.outfitAccentColor),
      headwearStyle: enumByName(
        HeadwearStyle.values,
        json['headwearStyle'],
        d.headwearStyle,
      ),
      headwearColor: colorFrom(json['headwearColor'], d.headwearColor),
      sashStyle: enumByName(SashStyle.values, json['sashStyle'], d.sashStyle),
      sashColor: colorFrom(json['sashColor'], d.sashColor),
      apronStyle:
          enumByName(ApronStyle.values, json['apronStyle'], d.apronStyle),
      apronColor: colorFrom(json['apronColor'], d.apronColor),
      heldTool: enumByName(ChefTool.values, json['heldTool'], d.heldTool),
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is ChefCharacterConfig &&
        other.chefName == chefName &&
        other.skinColor == skinColor &&
        other.hairStyle == hairStyle &&
        other.hairColor == hairColor &&
        other.expression == expression &&
        other.outfitStyle == outfitStyle &&
        other.outfitColor == outfitColor &&
        other.outfitAccentColor == outfitAccentColor &&
        other.headwearStyle == headwearStyle &&
        other.headwearColor == headwearColor &&
        other.sashStyle == sashStyle &&
        other.sashColor == sashColor &&
        other.apronStyle == apronStyle &&
        other.apronColor == apronColor &&
        other.heldTool == heldTool;
  }

  @override
  int get hashCode => Object.hash(
        chefName,
        skinColor,
        hairStyle,
        hairColor,
        expression,
        outfitStyle,
        outfitColor,
        outfitAccentColor,
        headwearStyle,
        headwearColor,
        sashStyle,
        sashColor,
        apronStyle,
        apronColor,
        heldTool,
      );
}
