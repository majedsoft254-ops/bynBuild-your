import 'package:flutter/material.dart';
import '../models/reciter.dart';
import '../services/reciter_service.dart';

class RecitersScreen extends StatefulWidget {
  const RecitersScreen({super.key});

  @override
  State<RecitersScreen> createState() => _RecitersScreenState();
}

class _RecitersScreenState extends State<RecitersScreen> {
  late Future<List<Reciter>> _recitersFuture;

  @override
  void initState() {
    super.initState();
    _recitersFuture = ReciterService().getReciters();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('القراء')),
      body: FutureBuilder<List<Reciter>>(
        future: _recitersFuture,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          }
          if (snapshot.hasError) {
            return const Center(child: Text('تعذر تحميل قائمة القراء'));
          }
          final reciters = snapshot.data ?? [];
          return ListView.builder(
            itemCount: reciters.length,
            itemBuilder: (context, index) {
              final r = reciters[index];
              return ListTile(
                leading: const Icon(Icons.person),
                title: Text(r.name),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(content: Text('تم اختيار القارئ: ${r.name}')),
                  );
                },
              );
            },
          );
        },
      ),
    );
  }
}
