import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:http/http.dart' as http;
import '../models/reciter.dart';

class ReciterService {
  static const String _apiUrl =
      'https://api.mp3quran.net/api/v3/reciters?language=ar';

  List<Reciter>? _cache;

  /// تحميل قائمة القراء من الشبكة، مع الرجوع إلى الملف المحلي عند فشل الاتصال.
  Future<List<Reciter>> getReciters() async {
    if (_cache != null && _cache!.isNotEmpty) return _cache!;

    try {
      final response = await http
          .get(Uri.parse(_apiUrl))
          .timeout(const Duration(seconds: 10));

      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);
        final List<dynamic> recitersJson = data['reciters'] ?? [];

        final parsed = <Reciter>[];
        for (final item in recitersJson) {
          try {
            final reciter = Reciter.fromJson(item as Map<String, dynamic>);
            if (reciter.name.isNotEmpty && reciter.serverUrl.isNotEmpty) {
              parsed.add(reciter);
            }
          } catch (_) {
            // تجاهل أي عنصر تالف دون إيقاف التحميل
          }
        }

        if (parsed.isNotEmpty) {
          _cache = parsed;
          return _cache!;
        }
      }
    } catch (_) {
      // تجاهل الأخطاء ثم الرجوع للملف المحلي
    }

    try {
      final jsonString =
          await rootBundle.loadString('assets/data/reciters.json');
      final List<dynamic> data = jsonDecode(jsonString);
      _cache = data
          .map((e) => Reciter.fromJson(e as Map<String, dynamic>))
          .toList();
      return _cache!;
    } catch (e) {
      return <Reciter>[];
    }
  }

  void clearCache() {
    _cache = null;
  }
}
