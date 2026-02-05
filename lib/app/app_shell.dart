import "package:flutter/material.dart";

import "../features/home/home_screen.dart";
import "../features/recipes/recipes_screen.dart";
import "../features/shopping/shopping_screen.dart";
import "../features/ai/ai_screen.dart";
import "../features/profile/profile_screen.dart";

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  final _tabs = const [
    HomeScreen(),
    RecipesScreen(),
    ShoppingScreen(),
    AiScreen(),
    ProfileScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _tabs[_index],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Acasă"),
          BottomNavigationBarItem(icon: Icon(Icons.menu_book), label: "Rețete"),
          BottomNavigationBarItem(icon: Icon(Icons.shopping_cart), label: "Cumpărături"),
          BottomNavigationBarItem(icon: Icon(Icons.smart_toy), label: "AI Chef"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profil"),
        ],
      ),
    );
  }
}
