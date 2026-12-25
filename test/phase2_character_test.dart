import 'dart:math' as math;
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kurdish_kitchen/game/character_catalog.dart';
import 'package:kurdish_kitchen/main.dart';
import 'package:kurdish_kitchen/models/audio_settings.dart';
import 'package:kurdish_kitchen/models/chef_character_config.dart';
import 'package:kurdish_kitchen/models/restaurant_station.dart';
import 'package:kurdish_kitchen/services/audio_service.dart';
import 'package:kurdish_kitchen/services/game_state_service.dart';
import 'package:kurdish_kitchen/services/storage_service.dart';
import 'package:material_ui/material_ui.dart';

class _InMemoryStorage extends StorageService {
  AudioSettings _settings = const AudioSettings(reducedMotion: true);
  String _outfitId = 'zagros_turquoise';
  ChefCharacterConfig _config = const ChefCharacterConfig();
  bool _useCustom = false;
  RestaurantLighting _lighting = RestaurantLighting.morning;

  @override
  Future<AudioSettings> loadAudioSettings() async => _settings;

  @override
  Future<void> saveAudioSettings(AudioSettings settings) async {
    _settings = settings;
  }

  @override
  Future<String> loadSelectedOutfitId() async => _outfitId;

  @override
  Future<void> saveSelectedOutfitId(String outfitId) async {
    _outfitId = outfitId;
  }

  @override
  Future<ChefCharacterConfig> loadCharacterConfig() async => _config;

  @override
  Future<void> saveCharacterConfig(ChefCharacterConfig config) async {
    _config = config;
  }

  @override
  Future<bool> loadUseCustomAvatar() async => _useCustom;

  @override
  Future<void> saveUseCustomAvatar(bool value) async {
    _useCustom = value;
  }

  @override
  Future<RestaurantLighting> loadRestaurantLighting() async => _lighting;

  @override
  Future<void> saveRestaurantLighting(RestaurantLighting lighting) async {
    _lighting = lighting;
  }

  int _coins = 120;
  int _stars = 3;
  int _dishesCooked = 0;

  @override
  Future<({int coins, int stars, int dishesCooked})> loadProgressCounters() async =>
      (coins: _coins, stars: _stars, dishesCooked: _dishesCooked);

  @override
  Future<void> saveProgressCounters({
    required int coins,
    required int stars,
    required int dishesCooked,
  }) async {
    _coins = coins;
    _stars = stars;
    _dishesCooked = dishesCooked;
  }
}

void main() {
  setUp(() {
    GoogleFonts.config.allowRuntimeFetching = false;
  });

  group('ChefCharacterConfig & Catalog', () {
    test('JSON serialization roundtrips every customization field', () {
      const original = ChefCharacterConfig(
        chefName: 'Darya',
        skinColor: Color(0xFFE3A878),
        hairStyle: ChefHairStyle.braids,
        hairColor: Color(0xFF2D1B14),
        expression: ChefExpression.grin,
        outfitStyle: OutfitStyle.kirasFistan,
        outfitColor: Color(0xFFE85D4A),
        outfitAccentColor: Color(0xFFF4B942),
        headwearStyle: HeadwearStyle.kufikCap,
        headwearColor: Color(0xFFF4B942),
        sashStyle: SashStyle.festiveFringe,
        sashColor: Color(0xFF1FA8A0),
        apronStyle: ApronStyle.embroidered,
        apronColor: Color(0xFFFFF8EC),
        heldTool: ChefTool.copperTeapot,
      );

      final decoded = ChefCharacterConfig.fromJson(original.toJson());
      expect(decoded, equals(original));
    });

    test('randomize produces harmonious non-matching outfit and sash colors', () {
      const base = ChefCharacterConfig();
      final result = CharacterCatalog.randomize(base, math.Random(7));
      expect(result.outfitColor, isNot(equals(result.sashColor)));
    });
  });

  Future<GameStateService> createReadyState() async {
    final state = GameStateService(
      storage: _InMemoryStorage(),
      audio: AudioService(enabled: false),
    );
    await state.initialize();
    return state;
  }

  testWidgets('Phase 2 Wardrobe customizes, saves, and updates Home Screen',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    // Open Dress Up
    await tester.tap(find.text('Dress Up'));
    await tester.pumpAndSettle();
    expect(find.text('Chef Wardrobe'), findsOneWidget);

    // Apply a traditional Kurdish preset (Newroz Star / Rojîn)
    await tester.tap(find.text('Presets'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Newroz Star'));
    await tester.pumpAndSettle();
    expect(find.text('Rojîn'), findsOneWidget);

    // Change tool to Bread Paddle
    await tester.tap(find.text('Tool'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Bread Paddle'));
    await tester.pumpAndSettle();

    // Save Look
    await tester.tap(find.text('Save Look'));
    await tester.pumpAndSettle();
    expect(state.characterConfig.chefName, 'Rojîn');
    expect(state.characterConfig.outfitStyle, OutfitStyle.kirasFistan);
    expect(state.characterConfig.heldTool, ChefTool.flatbreadPaddle);
    expect(state.useCustomAvatarOnHome, isTrue);

    // Navigate back Home and confirm custom chef greeting appears live
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();
    expect(find.text('Bi xêr hatî! Welcome, Rojîn!'), findsOneWidget);
  });

  testWidgets('Phase 2 Wardrobe renders cleanly on mobile portrait',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Dress Up'));
    await tester.pumpAndSettle();

    expect(find.text('Surprise!'), findsOneWidget);
    expect(find.text('Saved!'), findsOneWidget);
    expect(find.text('Show on Home Screen'), findsOneWidget);
  });
}
