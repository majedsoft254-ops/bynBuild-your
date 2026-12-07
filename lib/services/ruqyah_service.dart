import 'dart:convert';
import 'package:flutter/services.dart';

class RuqyahItem {
  final String title;
  final String text;
  final String source;

  RuqyahItem({required this.title, required this.text, required this.source});

  factory RuqyahItem.fromJson(Map<String, dynamic> json) {
    return RuqyahItem(
      title: json['title'],
      text: json['text'],
      source: json['source'] ?? '',
    );
  }
}

class RuqyahService {
  Future<List<RuqyahItem>> loadRuqyah() async {
    final jsonString = await rootBundle.loadString('assets/data/ruqyah.json');
    final List<dynamic> data = jsonDecode(jsonString);
    return data.map((e) => RuqyahItem.fromJson(e)).toList();
  }
}
