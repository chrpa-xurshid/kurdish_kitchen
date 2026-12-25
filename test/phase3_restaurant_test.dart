import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:kurdish_kitchen/game/restaurant_layout.dart';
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
  ChefCharacterConfig _config = const ChefCharacterConfig(chefName: 'Darya');
  bool _useCustom = true;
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

  group('RestaurantLayout & Lighting', () {
    test('all stations have unique IDs and normalized scene bounds', () {
      final ids = RestaurantLayout.stations.map((s) => s.id).toSet();
      expect(ids.length, RestaurantLayout.stations.length);
      expect(RestaurantLayout.byZone(StationZone.kitchen), isNotEmpty);
      expect(RestaurantLayout.byZone(StationZone.dining), isNotEmpty);
      for (final s in RestaurantLayout.stations) {
        expect(s.normX, inInclusiveRange(0.0, 1.0));
        expect(s.normY, inInclusiveRange(0.0, 1.0));
        expect(s.chefStandX, inInclusiveRange(0.0, 1.0));
        expect(s.chefStandY, inInclusiveRange(0.0, 1.0));
      }
    });

    test('lighting mode cycles morning -> sunset -> evening -> morning', () {
      expect(RestaurantLighting.morning.next, RestaurantLighting.sunset);
      expect(RestaurantLighting.sunset.next, RestaurantLighting.evening);
      expect(RestaurantLighting.evening.next, RestaurantLighting.morning);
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

  testWidgets('Phase 3 restaurant scene supports stations, zones, and lighting',
      (tester) async {
    tester.view.physicalSize = const Size(1280, 800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    // Custom chef name appears inside the restaurant scene
    expect(find.text('Darya'), findsOneWidget);

    // Cycle ambiance lighting
    expect(find.text('Morning Sun'), findsOneWidget);
    await tester.tap(find.text('Morning Sun'));
    await tester.pumpAndSettle();
    expect(state.lighting, RestaurantLighting.sunset);
    expect(find.text('Golden Sunset'), findsOneWidget);

    // Filter to Dining Hall only
    await tester.tap(find.text('Dining Hall').first);
    await tester.pumpAndSettle();
    expect(find.text('Explore Every Corner (4)'), findsOneWidget);

    // Open Serving Counter sheet and ring service bell
    await tester.tap(find.text('Serving Counter').first);
    await tester.pumpAndSettle();
    expect(find.text('پێشکەشگەی خواردن'), findsOneWidget);
    expect(find.text('Ring Service Bell!'), findsOneWidget);
    await tester.tap(find.text('Ring Service Bell!'));
    await tester.pumpAndSettle();
    expect(
      find.text('Ding-ding! Order bell is ready for Phase 5 guests!'),
      findsOneWidget,
    );

    // Switch to Roadmap tab and verify Phases 1-3 are DONE and Phase 4 is CURRENT
    await tester.tap(find.text('Roadmap'));
    await tester.pumpAndSettle();
    expect(find.text('Adventure Roadmap'), findsOneWidget);
    expect(find.text('DONE'), findsNWidgets(3));
    expect(find.text('CURRENT'), findsOneWidget);
  });

  testWidgets('Phase 3 restaurant renders cleanly on mobile portrait',
      (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final state = await createReadyState();
    await tester.pumpWidget(KurdishKitchenApp(gameState: state));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Play'));
    await tester.pumpAndSettle();

    expect(find.text('All Areas'), findsOneWidget);
    expect(find.text('Morning Sun'), findsOneWidget);
    expect(find.text('Explore Every Corner (9)'), findsOneWidget);
  });
}
