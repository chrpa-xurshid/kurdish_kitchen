import 'package:material_ui/material_ui.dart';
import 'core/constants/app_strings.dart';
import 'core/routing/app_router.dart';
import 'core/theme/app_theme.dart';
import 'services/game_state_service.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final gameState = GameStateService();
  await gameState.initialize();
  runApp(KurdishKitchenApp(gameState: gameState));
}

class KurdishKitchenApp extends StatefulWidget {
  const KurdishKitchenApp({super.key, required this.gameState});

  final GameStateService gameState;

  @override
  State<KurdishKitchenApp> createState() => _KurdishKitchenAppState();
}

class _KurdishKitchenAppState extends State<KurdishKitchenApp> {
  @override
  void dispose() {
    widget.gameState.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: AppStrings.appTitle,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.buildLightTheme(),
      initialRoute: AppRouter.home,
      onGenerateRoute: (settings) =>
          AppRouter.onGenerateRoute(settings, widget.gameState),
    );
  }
}
