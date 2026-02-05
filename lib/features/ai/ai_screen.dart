import "package:flutter/material.dart";

class AiScreen extends StatelessWidget {
  const AiScreen({super.key});

  static const _messages = <_Msg>[
    _Msg(false, "Spune-mi ce ai în frigider și îți propun 3 rețete rapide."),
    _Msg(true, "Am ouă, iaurt, roșii, brânză și pâine."),
    _Msg(false, "Perfect. Îți propun: omletă cu brânză, salată cu iaurt, bruschete cu roșii."),
  ];

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text("AI Chef")),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.fromLTRB(16, 12, 16, 12),
                itemCount: _messages.length,
                itemBuilder: (context, i) {
                  final m = _messages[i];
                  final align =
                      m.isUser ? Alignment.centerRight : Alignment.centerLeft;
                  final bg = m.isUser ? cs.primaryContainer : cs.surfaceContainerHighest;
                  final fg = m.isUser ? cs.onPrimaryContainer : cs.onSurface;

                  return Align(
                    alignment: align,
                    child: Container(
                      constraints: const BoxConstraints(maxWidth: 320),
                      margin: const EdgeInsets.only(bottom: 10),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 10,
                      ),
                      decoration: BoxDecoration(
                        color: bg,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(m.text, style: TextStyle(color: fg)),
                    ),
                  );
                },
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(12, 10, 12, 12),
              decoration: BoxDecoration(
                color: cs.surface,
                border: Border(top: BorderSide(color: cs.outlineVariant)),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: TextField(
                      decoration: InputDecoration(
                        hintText: "Scrie un mesaj",
                        filled: true,
                        fillColor: cs.surfaceContainerHighest,
                        border: OutlineInputBorder(
                          borderRadius: BorderRadius.circular(14),
                          borderSide: BorderSide.none,
                        ),
                        contentPadding: const EdgeInsets.symmetric(
                          horizontal: 12,
                          vertical: 12,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton.filled(
                    onPressed: () {},
                    icon: const Icon(Icons.send),
                    tooltip: "Trimite",
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Msg {
  const _Msg(this.isUser, this.text);
  final bool isUser;
  final String text;
}
