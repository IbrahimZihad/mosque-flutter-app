import 'dart:convert';

import 'package:flutter/services.dart';

import '../models/quran.dart';

/// Läser de utvalda surorna som följer med appen. Inget nätverk krävs för
/// texten; endast recitationerna strömmas från everyayah.com.
abstract final class QuranRepository {
  static Future<List<QuranSurah>>? _cache;

  static Future<List<QuranSurah>> load() {
    return _cache ??= _load();
  }

  static Future<List<QuranSurah>> _load() async {
    final raw = await rootBundle.loadString('assets/data/quran.json');
    final decoded = jsonDecode(raw) as List<dynamic>;
    final surahs = decoded
        .map((item) => QuranSurah.fromJson(item as Map<String, dynamic>))
        .toList(growable: false);
    return List<QuranSurah>.unmodifiable(surahs);
  }

  static List<QuranSurah> surahsOnly(List<QuranSurah> all) {
    return all.where((surah) => !surah.isSingleAyah).toList(growable: false);
  }
}
