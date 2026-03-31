import 'dart:ui' show FrameTiming;
import 'package:flutter/material.dart';
import 'widgets/widgets.dart';

void main() => runApp(const MyApp());

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  bool _isDark = false;

  void _toggleTheme() => setState(() => _isDark = !_isDark);

  void _frameTimingsHandler(List<FrameTiming> timings) {
    for (final t in timings) {
      final total = t.totalSpan.inMilliseconds;
      if (total > 50) {
        // Log long frames to help diagnose freezes
        debugPrint('Long frame: ${total}ms  build:${t.buildDuration.inMilliseconds}ms raster:${t.rasterDuration.inMilliseconds}ms');
      }
    }
  }

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addTimingsCallback(_frameTimingsHandler);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeTimingsCallback(_frameTimingsHandler);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Game Wiki - About',
      theme: ThemeData.light().copyWith(primaryColor: Colors.indigo),
      darkTheme: ThemeData.dark().copyWith(primaryColor: Colors.indigo),
      themeMode: _isDark ? ThemeMode.dark : ThemeMode.light,
      home: AboutPage(isDark: _isDark, onToggleTheme: _toggleTheme),
    );
  }
}

class AboutPage extends StatelessWidget {
  final bool isDark;
  final VoidCallback onToggleTheme;

  const AboutPage({super.key, required this.isDark, required this.onToggleTheme});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.wb_sunny),
          onPressed: onToggleTheme,
        ),
        title: const Text('Game Wiki — About'),
        centerTitle: true,
        
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const HeaderSection(),
              const SizedBox(height: 56),
              const QuickFactsCard(),
              const SizedBox(height: 12),
              const OverviewSection(),
              const SizedBox(height: 12),
              const GallerySection(),
              const SizedBox(height: 12),
              const AttributesSection(),
              const SizedBox(height: 16),
              const Divider(),
              const SizedBox(height: 8),
              const StatsTableSection(),
              const SizedBox(height: 16),
              FooterSection(isDark: isDark, onToggleTheme: onToggleTheme),
            ],
          ),
        ),
      ),
    );
  }
}
