import "package:flutter/material.dart";
import "../../ui/components/recipe_card.dart";

class RecipesScreen extends StatelessWidget {
  const RecipesScreen({super.key});

  static const _filters = ["Timp", "Dificultate", "Dietă"];

  static const _recipes = [
    ("Sarmale", 120, "Greu", true),
    ("Omeletă cu legume", 12, "Ușor", false),
    ("Supă cremă de dovleac", 30, "Ușor", false),
    ("Tocăniță de vită", 90, "Mediu", false),
    ("Clătite", 25, "Ușor", true),
    ("Salată Caesar", 18, "Ușor", false),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Rețete"),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.search),
            tooltip: "Căutare",
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _filters
                  .map(
                    (f) => FilterChip(
                      label: Text(f),
                      selected: false,
                      onSelected: (_) {},
                    ),
                  )
                  .toList(),
            ),
            const SizedBox(height: 12),
            ..._recipes.map(
              (r) => Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: RecipeCard(
                  title: r.$1,
                  minutes: r.$2,
                  difficulty: r.$3,
                  isFavorite: r.$4,
                  onFavoriteToggle: () {},
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
