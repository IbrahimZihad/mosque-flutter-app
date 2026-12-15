class QuranAyah {
  const QuranAyah({
    required this.number,
    required this.arabic,
    required this.transliteration,
    required this.translationSv,
    required this.translationEn,
    required this.audioUrl,
  });

  final int number;
  final String arabic;
  final String transliteration;
  final String translationSv;
  final String? translationEn;
  final String? audioUrl;

  factory QuranAyah.fromJson(Map<String, dynamic> json) {
    return QuranAyah(
      number: (json['number'] as num).toInt(),
      arabic: (json['arabic'] as String? ?? '').replaceFirst('\uFEFF', ''),
      transliteration: json['transliteration'] as String? ?? '',
      translationSv: json['translationSv'] as String? ?? '',
      translationEn: json['translationEn'] as String?,
      audioUrl: json['audioUrl'] as String?,
    );
  }
}

class QuranSurah {
  const QuranSurah({
    required this.number,
    required this.slug,
    required this.nameSv,
    required this.nameEn,
    required this.nameAr,
    required this.translationSv,
    required this.displayNumber,
    required this.verseCount,
    required this.kind,
    required this.revelationPlace,
    required this.ayahs,
  });

  final int number;
  final String slug;
  final String nameSv;
  final String nameEn;
  final String nameAr;
  final String translationSv;
  final String displayNumber;
  final int verseCount;
  final String kind;
  final String? revelationPlace;
  final List<QuranAyah> ayahs;

  bool get isSingleAyah => kind == 'ayah';

  String name(String locale) => locale == 'sv' ? nameSv : nameEn;

  factory QuranSurah.fromJson(Map<String, dynamic> json) {
    final ayahsJson = (json['ayahs'] as List<dynamic>? ?? const []);
    return QuranSurah(
      number: (json['number'] as num?)?.toInt() ?? 0,
      slug: json['slug'] as String? ?? '',
      nameSv: json['nameSv'] as String? ?? '',
      nameEn: json['nameEn'] as String? ?? '',
      nameAr: json['nameAr'] as String? ?? '',
      translationSv: json['translationSv'] as String? ?? '',
      displayNumber: json['displayNumber'] as String? ?? '',
      verseCount: (json['verseCount'] as num?)?.toInt() ?? ayahsJson.length,
      kind: json['kind'] as String? ?? 'surah',
      revelationPlace: json['revelationPlace'] as String?,
      ayahs: ayahsJson
          .map((item) => QuranAyah.fromJson(item as Map<String, dynamic>))
          .toList(growable: false),
    );
  }
}
