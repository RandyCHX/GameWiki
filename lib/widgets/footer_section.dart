import 'package:flutter/material.dart';
import 'character_lists_page.dart';

class FooterSection extends StatefulWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const FooterSection({super.key, required this.isDark, required this.onToggleTheme});

  @override
  State<FooterSection> createState() => _FooterSectionState();
}

class _FooterSectionState extends State<FooterSection> {
  bool _navigating = false;

  Future<void> _openCharacterLists(BuildContext context) async {
    if (_navigating) return;
    setState(() => _navigating = true);
    await Navigator.of(context).push(MaterialPageRoute(builder: (c) => CharacterListsPage(isDark: widget.isDark, onToggleTheme: widget.onToggleTheme)));
    if (mounted) setState(() => _navigating = false);
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Row(
          children: [
            Expanded(
              child: ElevatedButton(
                onPressed: _navigating ? null : () => _openCharacterLists(context),
                child: const Text('Character Lists'),
              ),
            ),
          ],
        ),
        const SizedBox(height: 24),
        Align(alignment: Alignment.center, child: Text('Built with Flutter', style: TextStyle(color: Colors.grey[600]))),
      ],
    );
  }
}
