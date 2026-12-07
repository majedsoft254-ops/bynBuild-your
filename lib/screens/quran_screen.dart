import 'package:flutter/material.dart';
import 'package:quran_with_tafsir/quran_with_tafsir.dart';
import 'surah_detail_screen.dart';

class QuranScreen extends StatelessWidget {
  final bool startKhatma;
  const QuranScreen({super.key, this.startKhatma = false});

  @override
  Widget build(BuildContext context) {
    final service = QuranService.instance;
    final surahs = service.getAllSurahs();
    return Scaffold(
      appBar: AppBar(title: Text(startKhatma ? 'الختمة' : 'المصحف الشريف')),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: surahs.length,
        itemBuilder: (context, index) {
          final s = surahs[index];
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            child: ListTile(
              leading: CircleAvatar(
                backgroundColor: Theme.of(context).colorScheme.primary,
                child: Text('${s.number}', style: const TextStyle(color: Colors.white)),
              ),
              title: Text(service.getSurahNameArabic(s.number), style: const TextStyle(fontWeight: FontWeight.bold)),
              subtitle: Text('${s.ayahCount} آية • ${s.isMeccan ? "مكية" : "مدنية"}'),
              trailing: const Icon(Icons.arrow_forward_ios, size: 16),
              onTap: () => Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SurahDetailScreen(surahNumber: s.number, startKhatma: startKhatma)),
              ),
            ),
          );
        },
      ),
    );
  }
}
