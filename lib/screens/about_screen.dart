import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

class AboutScreen extends StatelessWidget {
  const AboutScreen({super.key});

  Future<void> _launch(String url) async {
    final uri = Uri.parse(url);
    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception('تعذر فتح الرابط');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('حول التطبيق')),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          const CircleAvatar(radius: 48, child: Icon(Icons.menu_book, size: 48)),
          const SizedBox(height: 16),
          const Text('تطبيق القرآن الكريم', textAlign: TextAlign.center,
            style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('تطبيق شامل للقرآن الكريم، الأذكار، والرقية الشرعية', textAlign: TextAlign.center),
          const Divider(height: 40),
          const Text('المطور', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          const Text('ماجد برهوت', style: TextStyle(fontSize: 16)),
          const SizedBox(height: 24),
          const Text('فريق الدعم', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.support_agent),
            title: const Text('ماجد برهوت'),
            subtitle: const Text('+967 783 857 897'),
            onTap: () => _launch('https://wa.me/967783857897'),
          ),
          ListTile(
            leading: const Icon(Icons.support_agent),
            title: const Text('تركي الشرعبي'),
            subtitle: const Text('+967 730 952 611'),
            onTap: () => _launch('https://wa.me/967730952611'),
          ),
          const Divider(height: 40),
          const Text('تواصل معنا', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
          const SizedBox(height: 8),
          ListTile(
            leading: const Icon(Icons.chat, color: Colors.green),
            title: const Text('واتساب'),
            onTap: () => _launch('https://wa.me/967783857897'),
          ),
          ListTile(
            leading: const Icon(Icons.send, color: Colors.blue),
            title: const Text('تيليجرام'),
            onTap: () => _launch('https://t.me/majedbarhout'),
          ),
        ],
      ),
    );
  }
}
