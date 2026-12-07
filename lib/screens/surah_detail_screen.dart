import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:quran_with_tafsir/quran_with_tafsir.dart';
import '../providers/audio_provider.dart';

class SurahDetailScreen extends StatelessWidget {
  final int surahNumber;
  final bool startKhatma;
  const SurahDetailScreen({super.key, required this.surahNumber, this.startKhatma = false});

  @override
  Widget build(BuildContext context) {
    final service = QuranService.instance;
    final surah = service.getSurah(surahNumber);
    final audioProvider = context.watch<AudioProvider>();
    return Scaffold(
      appBar: AppBar(
        title: Text(service.getSurahNameArabic(surahNumber)),
        actions: [
          if (audioProvider.isPlaying && audioProvider.currentSurah == surahNumber)
            IconButton(icon: const Icon(Icons.stop), onPressed: () => audioProvider.stop()),
        ],
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(12),
        itemCount: surah.verses.length,
        itemBuilder: (context, index) {
          final ayah = surah.verses[index];
          final isPlaying = audioProvider.currentSurah == surahNumber &&
              audioProvider.currentAyah == ayah.id &&
              audioProvider.isPlaying;
          return Card(
            margin: const EdgeInsets.symmetric(vertical: 4),
            color: isPlaying ? Theme.of(context).colorScheme.primaryContainer : null,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      CircleAvatar(
                        radius: 16,
                        child: Text('${ayah.id}', style: const TextStyle(fontSize: 12)),
                      ),
                      const Spacer(),
                      IconButton(
                        icon: Icon(isPlaying ? Icons.stop : Icons.play_arrow),
                        onPressed: () {
                          if (isPlaying) {
                            audioProvider.stop();
                          } else {
                            audioProvider.playAyah(
                              surah: surahNumber,
                              ayah: ayah.id,
                              reciterId: 'ar.alafasy',
                            );
                          }
                        },
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Text(ayah.text, textAlign: TextAlign.right, textDirection: TextDirection.rtl,
                    style: const TextStyle(fontSize: 22, height: 1.8)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
