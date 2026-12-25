import 'package:kurdish_kitchen/main.dart';
import 'package:kurdish_kitchen/models/audio_settings.dart';
import 'package:kurdish_kitchen/models/chef_character_config.dart';
import 'package:kurdish_kitchen/models/restaurant_station.dart';
import 'package:kurdish_kitchen/services/audio_service.dart';
import 'package:kurdish_kitchen/services/game_state_service.dart';
import 'package:kurdish_kitchen/services/storage_service.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class _InMemoryStorageService extends StorageService {
  AudioSettings _settings = const AudioSettings(reducedMotion: true);
  String _outfitId = 'zagros_turquoise';
  ChefCharacterConfig _character = const ChefCharacterConfig();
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
  Future<ChefCharacterConfig> loadCharacterConfig() async => _character;

  @override
  Future<void> saveCharacterConfig(ChefCharacterConfig config) async {
    _character = config;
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

  Future<GameStateService> createReadyState() async {
    final state = GameStateService(
      storage: _InMemoryStorageService(),
      audio: AudioService(enabled: false),
    );
    await state.initialize();
    return state;
  }

  testWidgets('Home screen renders cleanly on desktop without overflow',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    expect(find.text('Kurdish Kitchen'), findsWidgets);
    expect(find.text('Play'), findsOneWidget);
    expect(find.text('Dress Up'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
    expect(find.text('120'), findsOneWidget);
    expect(find.text('Lv.1'), findsOneWidget);
  });

  testWidgets('Home screen renders cleanly on mobile portrait without overflow',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    expect(find.text('Play'), findsOneWidget);
    expect(find.text('Dress Up'), findsOneWidget);
    expect(find.text('Shop'), findsOneWidget);
    expect(find.text('Settings'), findsOneWidget);
  });

  testWidgets('Navigation flows work across all Phase 1 screens',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    // 1. Open Restaurant Hub via Play and switch to Menu Preview tab
    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();
    expect(find.text('My Kurdish Restaurant'), findsOneWidget);
    await tester.tap(find.text('Menu Preview'));
    await tester.pumpAndSettle();
    expect(find.text('Kurdish Dolma'), findsOneWidget);

    // Open Dolma dish sheet
    await tester.ensureVisible(find.text('Kurdish Dolma'));
    await tester.tap(find.text('Kurdish Dolma'));
    await tester.pumpAndSettle();
    expect(find.text('Got It!'), findsOneWidget);
    await tester.tap(find.text('Got It!'));
    await tester.pumpAndSettle();

    // Back home
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 2. Open Phase 2 Chef Wardrobe and select Kiras & Fîstan
    await tester.tap(find.text('Dress Up'));
    await tester.pumpAndSettle();
    expect(find.text('Chef Wardrobe'), findsOneWidget);
    await tester.tap(find.text('Kiras & Fîstan'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save Look'));
    await tester.pumpAndSettle();
    expect(state.characterConfig.outfitStyle.label, 'Kiras & Fîstan');
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 3. Open Shop Preview and filter category
    await tester.tap(find.text('Shop'));
    await tester.pumpAndSettle();
    expect(find.text('Restaurant Shop'), findsOneWidget);
    await tester.tap(find.text('Kitchen Gear').first);
    await tester.pumpAndSettle();
    expect(find.text('Double Clay Oven'), findsOneWidget);
    expect(find.text('Carved Oak Table'), findsNothing);
    await tester.tap(find.byIcon(Icons.arrow_back_rounded));
    await tester.pumpAndSettle();

    // 4. Open Settings and toggle Music
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Child-Safe Promise'), findsOneWidget);
    expect(state.settings.musicEnabled, isTrue);
    await tester.tap(find.byType(Switch).first);
    await tester.pumpAndSettle();
    expect(state.settings.musicEnabled, isFalse);
  });
}
