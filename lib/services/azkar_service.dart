import 'dart:convert';
import 'package:flutter/services.dart';

class AzkarItem {
  final int id;
  final String text;
  final int count;
  final String reference;

  AzkarItem({required this.id, required this.text, required this.count, required this.reference});

  factory AzkarItem.fromJson(Map<String, dynamic> json) {
    return AzkarItem(
      id: json['id'],
      text: json['text'],
      count: json['count'] ?? 1,
      reference: json['reference'] ?? '',
    );
  }
}

class AzkarService {
  Future<Map<String, List<AzkarItem>>> loadAzkar() async {
    final jsonString = await rootBundle.loadString('assets/data/azkar.json');
    final data = jsonDecode(jsonString) as Map<String, dynamic>;
    return {
      'morning': (data['morning'] as List).map((e) => AzkarItem.fromJson(e)).toList(),
      'evening': (data['evening'] as List).map((e) => AzkarItem.fromJson(e)).toList(),
    };
  }
}
