import "package:flutter/material.dart";

import "../features/home/home_screen.dart";
import "../features/recipes/recipes_screen.dart";
import "../features/shopping/shopping_screen.dart";
import "../features/ai/ai_screen.dart";
import "../features/profile/profile_screen.dart";

class AppRoutes {
  static const home = "/home";
  static const recipes = "/recipes";
  static const shopping = "/shopping";
  static const ai = "/ai";
  static const profile = "/profile";

  static Map<String, WidgetBuilder> routes() {
    return {
      home: (_) => const HomeScreen(),
      recipes: (_) => const RecipesScreen(),
      shopping: (_) => const ShoppingScreen(),
      ai: (_) => const AiScreen(),
      profile: (_) => const ProfileScreen(),
    };
  }
}
