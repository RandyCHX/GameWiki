import 'package:flutter/material.dart';

class InfoChip extends StatelessWidget {
  final String label;
  final IconData icon;
  final Color color;

  const InfoChip(this.label, this.icon, this.color, {super.key});

  @override
  Widget build(BuildContext context) {
    // Extract RGB components using the non-deprecated `toARGB32()`
    // conversion which returns a 32-bit ARGB integer.
    final int v = color.toARGB32();
    final int r = (v >> 16) & 0xFF;
    final int g = (v >> 8) & 0xFF;
    final int b = v & 0xFF;

    return Chip(
      avatar: CircleAvatar(
        backgroundColor: Color.fromRGBO(r, g, b, 0.2),
        child: Icon(icon, size: 16, color: color),
      ),
      label: Text(label),
    );
  }
}
