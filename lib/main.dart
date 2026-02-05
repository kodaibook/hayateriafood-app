import "package:flutter/material.dart";

import "app/app_shell.dart";
import "core/theme/app_theme.dart";

void main() {
  runApp(const HayateriaFoodApp());
}

class HayateriaFoodApp extends StatelessWidget {
  const HayateriaFoodApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: AppTheme.light(),
      home: const AppShell(),
    );
  }
}
