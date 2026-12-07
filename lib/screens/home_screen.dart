import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'quran_screen.dart';
import 'reciters_screen.dart';
import 'azkar_screen.dart';
import 'ruqyah_screen.dart';
import 'settings_screen.dart';
import 'about_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('القرآن الكريم'),
        actions: [
          IconButton(
            icon: const Icon(Icons.settings),
            onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const SettingsScreen())),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: GridView.count(
          crossAxisCount: 2,
          crossAxisSpacing: 12,
          mainAxisSpacing: 12,
          children: [
            _card(context, 'المصحف الشريف', Icons.menu_book, Colors.green.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranScreen()));
            }).animate().fadeIn(duration: 400.ms).slideY(begin: 0.1),
            _card(context, 'الختمة', Icons.auto_stories, Colors.teal.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const QuranScreen(startKhatma: true)));
            }).animate().fadeIn(delay: 100.ms, duration: 400.ms).slideY(begin: 0.1),
            _card(context, 'القراء', Icons.headphones, Colors.indigo.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const RecitersScreen()));
            }).animate().fadeIn(delay: 200.ms, duration: 400.ms).slideY(begin: 0.1),
            _card(context, 'أذكار الصباح والمساء', Icons.wb_sunny, Colors.orange.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AzkarScreen()));
            }).animate().fadeIn(delay: 300.ms, duration: 400.ms).slideY(begin: 0.1),
            _card(context, 'الرقية الشرعية', Icons.health_and_safety, Colors.red.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const RuqyahScreen()));
            }).animate().fadeIn(delay: 400.ms, duration: 400.ms).slideY(begin: 0.1),
            _card(context, 'حول التطبيق', Icons.info, Colors.grey.shade700, () {
              Navigator.push(context, MaterialPageRoute(builder: (_) => const AboutScreen()));
            }).animate().fadeIn(delay: 500.ms, duration: 400.ms).slideY(begin: 0.1),
          ],
        ),
      ),
    );
  }

  Widget _card(BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Card(
      elevation: 4,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onTap,
        child: Container(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(16),
            gradient: LinearGradient(
              colors: [color.withOpacity(0.8), color],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 48, color: Colors.white),
              const SizedBox(height: 12),
              Text(title, textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
            ],
          ),
        ),
      ),
    );
  }
}
