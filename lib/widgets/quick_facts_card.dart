import 'package:flutter/material.dart';

import 'info_column.dart';

class QuickFactsCard extends StatelessWidget {
  const QuickFactsCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: const [
            InfoColumn(Icons.calendar_today, 'Release', '2014'),
            InfoColumn(Icons.person, 'Developer', '11 bit studios'),
            InfoColumn(Icons.language, 'Platform', 'All'),
          ],
        ),
      ),
    );
  }
}
