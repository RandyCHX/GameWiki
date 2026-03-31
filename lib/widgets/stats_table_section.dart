import 'package:flutter/material.dart';

class StatsTableSection extends StatelessWidget {
  const StatsTableSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Table(
      columnWidths: const {
        0: FlexColumnWidth(2),
        1: FlexColumnWidth(3),
      },
      children: const [
        TableRow(children: [Padding(padding: EdgeInsets.all(6.0), child: Text('Genre')), Padding(padding: EdgeInsets.all(6.0), child: Text('Survival'))]),
        TableRow(children: [Padding(padding: EdgeInsets.all(6.0), child: Text('Modes')), Padding(padding: EdgeInsets.all(6.0), child: Text('Single'))]),
      ],
    );
  }
}
