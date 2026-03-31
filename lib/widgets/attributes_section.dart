import 'package:flutter/material.dart';

import 'info_chip.dart';

class AttributesSection extends StatelessWidget {
  const AttributesSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 8,
      runSpacing: 8,
      children: const [
        InfoChip('Exploration', Icons.explore, Colors.teal),
        InfoChip('Crafting', Icons.construction, Colors.orange),
        InfoChip('Singleplayer', Icons.person, Colors.purple),
        InfoChip('Story', Icons.book, Colors.blueGrey),
      ],
    );
  }
}
