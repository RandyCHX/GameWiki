import 'package:flutter/material.dart';

class CharacterListsPage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const CharacterListsPage({super.key, required this.isDark, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    final names = ['Marko', 'Bruno', 'Roman', 'Pavle', 'Katia'];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.wb_sunny),
          onPressed: onToggleTheme,
        ),
        title: const Text('Character Lists'),
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.arrow_forward),
            onPressed: () {
              final navigator = Navigator.of(context);
              Future.microtask(() => navigator.pop());
            },
          ),
        ],
      ),
      body: SafeArea(
        child: ListView.builder(
          padding: const EdgeInsets.all(16.0),
          itemCount: names.length,
          itemBuilder: (context, index) {
            final name = names[index];
            return Padding(
              padding: const EdgeInsets.only(bottom: 12.0),
              child: CharacterItem(
                name: name,
                skill: _sampleSkill(name),
                story: _sampleStory(name),
              ),
            );
          },
        ),
      ),
    );
  }

  static String _sampleSkill(String name) {
    switch (name) {
      case 'Marko':
        return 'Fast scavenging';
      case 'Pavle':
        return 'Fast running';
      case 'Bruno':
        return 'Cooking efficiency';
      case 'Katia':
        return 'Bargaining';
      case 'Roman':
        return 'Combat';
      default:
        return 'Survivor';
    }
  }

  static String _sampleStory(String name) {
    switch (name) {
      case 'Marko':
        return 'A former fireman who can gather supplies efficiently.';
      case 'Pavle':
        return 'A former football player who relies on speed to survive.';
      case 'Bruno':
        return 'A former chef who uses less fuel when preparing food.';
      case 'Katia':
        return 'A former journalist who trades items more effectively.';
      case 'Roman':
        return 'A former soldier who is strong in fighting but emotionally unstable.';
      default:
        return 'A survivor with untold stories.';
    }
  }
}

class CharacterItem extends StatefulWidget {
  final String name;
  final String skill;
  final String story;

  const CharacterItem({super.key, required this.name, required this.skill, required this.story});

  @override
  State<CharacterItem> createState() => _CharacterItemState();
}

class _CharacterItemState extends State<CharacterItem> {
  bool _loaded = false;

  void _onExpansionChanged(bool expanded) {
    if (expanded && !_loaded) {
      // Defer building the expanded content to the next frame.
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() => _loaded = true);
      });
    }
  }

  String _initials(String name) => name.isNotEmpty ? name[0].toUpperCase() : '?';

  @override
  Widget build(BuildContext context) {
    final name = widget.name;
    final dpr = MediaQuery.of(context).devicePixelRatio;
    final size = (64 * dpr).round();

    return Card(
      child: ExpansionTile(
        onExpansionChanged: _onExpansionChanged,
        tilePadding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        leading: SizedBox(
          width: 64,
          height: 64,
          child: ClipRRect(
            borderRadius: BorderRadius.circular(8),
            child: Image.asset(
              'assets/${widget.name}.jpg',
              fit: BoxFit.cover,
              cacheWidth: size,
              cacheHeight: size,
              errorBuilder: (c, e, s) => Container(
                color: Colors.grey[300],
                child: Center(
                  child: Text(_initials(name), style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w600)),
                ),
              ),
            ),
          ),
        ),
        title: Text(name, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w600)),
        children: _loaded
            ? [
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Skill: ${widget.skill}', style: const TextStyle(fontWeight: FontWeight.w600)),
                      const SizedBox(height: 8),
                      Text(widget.story),
                    ],
                  ),
                ),
              ]
            : const [],
      ),
    );
  }
}
