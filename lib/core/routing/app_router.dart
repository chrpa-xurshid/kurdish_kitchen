import 'package:material_ui/material_ui.dart';
import '../../features/character/wardrobe_screen.dart';
import '../../features/cooking/cooking_screen.dart';
import '../../features/home/home_screen.dart';
import '../../features/restaurant/restaurant_hub_screen.dart';
import '../../features/settings/settings_screen.dart';
import '../../features/shop/shop_preview_screen.dart';
import '../../game/cooking_recipes.dart';
import '../../models/cooking_recipe.dart';
import '../../services/game_state_service.dart';

/// Centralized named route table with smooth bouncy game transitions.
class AppRouter {
  AppRouter._();

  static const String home = '/';
  static const String restaurant = '/restaurant';
  static const String wardrobe = '/wardrobe';
  static const String shop = '/shop';
  static const String settings = '/settings';
  static const String cooking = '/cooking';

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
        page = WardrobeScreen(gameState: gameState);
        break;
      case shop:
        page = ShopPreviewScreen(gameState: gameState);
        break;
      case settings:
        page = SettingsScreen(gameState: gameState);
        break;
      case cooking:
        final arg = routeSettings.arguments;
        final recipe = arg is CookingRecipe ? arg : CookingRecipes.all.first;
        page = CookingScreen(gameState: gameState, recipe: recipe);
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
