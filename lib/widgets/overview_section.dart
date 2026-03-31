import 'package:flutter/material.dart';

class OverviewSection extends StatelessWidget {
  const OverviewSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.0),
          child: Text('Overview', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600)),
        ),
        Text(
          'This War of Mine is a survival video game where players control a group of civilians trying to survive in a war-torn city. Instead of playing soldiers, you manage resources, craft items, make moral choices, and face harsh realities like starvation, illness, and scavenging, emphasizing the human cost of war over combat.',
          style: TextStyle(height: 1.4),
        ),
      ],
    );
  }
}
