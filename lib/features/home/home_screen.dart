import "package:flutter/material.dart";
import "../../ui/components/recipe_card.dart";

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const _recommendations = [
    ("Ciorbă de pui a la grec", 45, "Mediu", true),
    ("Paste cu sos de roșii", 20, "Ușor", false),
    ("Cheesecake la cuptor", 60, "Mediu", false),
  ];

  static const _categories = [
    "Mic dejun",
    "Prânz",
    "Cină",
    "Desert",
    "Rapid",
    "Vegetarian",
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(
        title: const Text("HayateriaFood"),
        centerTitle: false,
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
            tooltip: "Notificări",
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 24),
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              decoration: BoxDecoration(
                color: cs.surfaceContainerHighest,
                borderRadius: BorderRadius.circular(16),
              ),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Caută rețete, ingrediente, chef",
                  prefixIcon: const Icon(Icons.search),
                  border: InputBorder.none,
                  isDense: true,
                  suffixIcon: IconButton(
                    onPressed: () {},
                    icon: const Icon(Icons.tune),
                    tooltip: "Filtre",
                  ),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Text(
              "Recomandări azi",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            ..._recommendations.map(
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
            const SizedBox(height: 10),
            Text(
              "Categorii",
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              children: _categories
                  .map(
                    (c) => ActionChip(
                      onPressed: () {},
                      label: Text(c),
                      avatar: const Icon(Icons.local_dining, size: 18),
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }
}
