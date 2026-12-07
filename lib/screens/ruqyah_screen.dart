import 'package:flutter/material.dart';
import '../services/ruqyah_service.dart';

class RuqyahScreen extends StatefulWidget {
  const RuqyahScreen({super.key});

  @override
  State<RuqyahScreen> createState() => _RuqyahScreenState();
}

class _RuqyahScreenState extends State<RuqyahScreen> {
  List<RuqyahItem>? _items;

  @override
  void initState() {
    super.initState();
    RuqyahService().loadRuqyah().then((data) {
      if (mounted) setState(() => _items = data);
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('الرقية الشرعية')),
      body: _items == null
          ? const Center(child: CircularProgressIndicator())
          : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: _items!.length,
              itemBuilder: (context, index) {
                final item = _items![index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 6),
                  child: ExpansionTile(
                    title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.bold)),
                    children: [
                      Padding(
                        padding: const EdgeInsets.all(16),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(item.text, style: const TextStyle(fontSize: 18, height: 1.8)),
                            if (item.source.isNotEmpty) ...[
                              const SizedBox(height: 8),
                              Text('المصدر: ${item.source}', style: Theme.of(context).textTheme.bodySmall),
                            ],
                          ],
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
    );
  }
}
