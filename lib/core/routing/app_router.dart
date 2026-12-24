import 'package:material_ui/material_ui.dart';
import '../../features/character/wardrobe_preview_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/restaurant/restaurant_hub_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shop/shop_preview_screen.dart';
import '../../services/game_state_service.dart';

/// Centralized named route table with smooth bouncy game transitions.
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String restaurant = '/restaurant';
  static const String wardrobe = '/wardrobe';
  static const String shop = '/shop';
  static const String settings = '/settings';

  static Route<dynamic> onGenerateRoute(
    RouteSettings routeSettings,
    GameStateService gameState,
  ) {
    Widget page;
    switch (routeSettings.name) {
      case restaurant:
        page = RestaurantHubScreen(gameState: gameState);
        break;
      case wardrobe:
        page = WardrobePreviewScreen(gameState: gameState);
        break;
      case shop:
        page = ShopPreviewScreen(gameState: gameState);
        break;
      case settings:
        page = SettingsScreen(gameState: gameState);
        break;
      case home:
      default:
        page = HomeScreen(gameState: gameState);
        break;
    }

    return PageRouteBuilder(
      settings: routeSettings,
      transitionDuration: const Duration(milliseconds: 280),
      reverseTransitionDuration: const Duration(milliseconds: 220),
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeOutCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.96, end: 1.0).animate(curved),
            child: child,
          ),
        );
      },
    );
  }
}
