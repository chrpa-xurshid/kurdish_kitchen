import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kurdish_kitchen/game/cooking_recipes.dart';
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
  ChefCharacterConfig _config = const ChefCharacterConfig(chefName: 'Zana');
  bool _useCustom = true;
  RestaurantLighting _lighting = RestaurantLighting.morning;
  int _coins = 120;
  int _stars = 3;
  int _dishesCooked = 0;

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

  @override
  Future<({int coins, int stars, int dishesCooked})>
      loadProgressCounters() async =>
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

  Future<GameStateService> createReadyState() async {
    final state = GameStateService(
      storage: _InMemoryStorage(),
      audio: AudioService(enabled: false),
    );
    await state.initialize();
    return state;
  }

  group('CookingRecipes & Rewards', () {
    test('all playable Kurdish recipes have 4 valid interactive steps', () {
      expect(CookingRecipes.all.length, 3);
      for (final recipe in CookingRecipes.all) {
        expect(recipe.steps.length, 4);
        expect(recipe.coinReward, greaterThan(0));
        for (final step in recipe.steps) {
          expect(step.targetTaps, greaterThan(0));
          expect(step.itemLabels, isNotEmpty);
        }
      }
    });

    test('completing 3 dishes awards coins and 1 bonus star', () async {
      final state = await createReadyState();
      final tea = CookingRecipes.byDishId('kurdish_tea')!;
      final r1 = await state.recordDishCooked(tea);
      final r2 = await state.recordDishCooked(tea);
      final r3 = await state.recordDishCooked(tea);

      expect(r1.starsEarned, 0);
      expect(r2.starsEarned, 0);
      expect(r3.starsEarned, 1);
      expect(state.progress.coins, 120 + 45);
      expect(state.progress.stars, 4);
      expect(state.progress.dishesCooked, 3);
    });
  });

  testWidgets('End-to-end Kurdish Dolma cooking flow awards coins',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    // Open Dolma Stove station sheet and launch Cooking Studio
    await tester.tap(find.text('Dolma Stove').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cook Kurdish Dolma!'));
    await tester.pumpAndSettle();

    // Complete all 4 steps of Kurdish Dolma
    final dolma = CookingRecipes.byDishId('dolma')!;
    for (final step in dolma.steps) {
      for (int i = 0; i < step.targetTaps; i++) {
        await tester.ensureVisible(find.text(step.actionLabel));
        await tester.tap(find.text(step.actionLabel));
        await tester.pumpAndSettle();
      }
    }

    expect(find.text('Bêjî! Delicious!'), findsOneWidget);
    expect(find.text('+35 Coins'), findsOneWidget);
    expect(state.progress.coins, 155);
    expect(state.progress.dishesCooked, 1);

    await tester.tap(find.text('Back to Kitchen'));
    await tester.pumpAndSettle();
    expect(find.text('My Kurdish Restaurant'), findsOneWidget);
  });

  testWidgets('Sweet Kurdish Tea cooking studio fits cleanly on mobile',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Menu Preview'));
    await tester.pumpAndSettle();
    await tester.ensureVisible(find.text('Sweet Kurdish Tea'));
    await tester.tap(find.text('Sweet Kurdish Tea'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Cook Now!'));
    await tester.pumpAndSettle();

    expect(find.text('Fresh Water'), findsWidgets);
    expect(find.text('Add Water'), findsOneWidget);
  });
}
