import "package:flutter/material.dart";

class ShoppingScreen extends StatefulWidget {
  const ShoppingScreen({super.key});

  @override
  State<ShoppingScreen> createState() => _ShoppingScreenState();
}

class _ShoppingScreenState extends State<ShoppingScreen> {
  final Map<String, List<_ShopItem>> _items = {
    "Legume": [
      _ShopItem("Roșii", false),
      _ShopItem("Ceapă", true),
      _ShopItem("Usturoi", false),
      _ShopItem("Ardei", false),
    ],
    "Lactate": [
      _ShopItem("Lapte", false),
      _ShopItem("Iaurt", false),
      _ShopItem("Brânză", true),
      _ShopItem("Unt", false),
    ],
  };

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("Cumpărături")),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 92),
          children: [
            ..._items.entries.map(
              (group) => Padding(
                padding: const EdgeInsets.only(bottom: 14),
                child: Card(
                  elevation: 0,
                  color: cs.surface,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(18),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          group.key,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                        const SizedBox(height: 8),
                        ...group.value.asMap().entries.map((e) {
                          final idx = e.key;
                          final item = e.value;
                          return CheckboxListTile(
                            value: item.done,
                            onChanged: (v) {
                              setState(() {
                                group.value[idx] =
                                    _ShopItem(item.name, v ?? false);
                              });
                            },
                            title: Text(item.name),
                            controlAffinity: ListTileControlAffinity.leading,
                            contentPadding: EdgeInsets.zero,
                          );
                        }),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
      bottomSheet: SafeArea(
        child: Container(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 16),
          decoration: BoxDecoration(
            color: cs.surface,
            border: Border(top: BorderSide(color: cs.outlineVariant)),
          ),
          child: FilledButton.icon(
            onPressed: () {},
            icon: const Icon(Icons.add),
            label: const Text("Adaugă articol"),
          ),
        ),
      ),
    );
  }
}

class _ShopItem {
  const _ShopItem(this.name, this.done);
  final String name;
  final bool done;
}
