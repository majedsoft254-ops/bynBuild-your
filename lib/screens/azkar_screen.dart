import 'package:flutter/material.dart';
import '../services/azkar_service.dart';

class AzkarScreen extends StatefulWidget {
  const AzkarScreen({super.key});

  @override
  State<AzkarScreen> createState() => _AzkarScreenState();
}

class _AzkarScreenState extends State<AzkarScreen> with SingleTickerProviderStateMixin {
  late TabController _tabController;
  Map<String, List<AzkarItem>>? _azkar;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    AzkarService().loadAzkar().then((data) {
      if (mounted) setState(() => _azkar = data);
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('الأذكار'),
        bottom: TabBar(controller: _tabController, tabs: const [Tab(text: 'الصباح'), Tab(text: 'المساء')]),
      ),
      body: _azkar == null
          ? const Center(child: CircularProgressIndicator())
          : TabBarView(
              controller: _tabController,
              children: [_list(_azkar!['morning'] ?? []), _list(_azkar!['evening'] ?? [])],
            ),
    );
  }

  Widget _list(List<AzkarItem> items) {
    return ListView.builder(
      padding: const EdgeInsets.all(12),
      itemCount: items.length,
      itemBuilder: (context, index) {
        final item = items[index];
        return Card(
          margin: const EdgeInsets.symmetric(vertical: 6),
          child: ExpansionTile(
            title: Text(item.text, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontSize: 16)),
            children: [
              Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(item.text, style: const TextStyle(fontSize: 18, height: 1.6)),
                    const SizedBox(height: 8),
                    Text('التكرار: ${item.count}', style: Theme.of(context).textTheme.bodySmall),
                    if (item.reference.isNotEmpty)
                      Text('المصدر: ${item.reference}', style: Theme.of(context).textTheme.bodySmall),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}
