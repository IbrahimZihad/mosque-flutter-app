import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../l10n/app_strings.dart';

/// Lokala inställningar för appen. Allt sparas endast på enheten – precis som
/// webbplatsen beskriver i integritetspolicyn.
class AppController extends ChangeNotifier {
  AppController._({
    required SharedPreferences? preferences,
    required String locale,
    required bool reminderEnabled,
    required bool transliteration,
    required int quranTextScale,
  })  : _preferences = preferences,
        _locale = locale,
        _reminderEnabled = reminderEnabled,
        _transliteration = transliteration,
        _quranTextScale = quranTextScale;

  static const _localeKey = 'locale';
  static const _reminderKey = 'prayer_reminder';
  static const _transliterationKey = 'quran_transliteration';
  static const _quranScaleKey = 'quran_text_scale';

  final SharedPreferences? _preferences;

  String _locale;
  bool _reminderEnabled;
  bool _transliteration;
  int _quranTextScale;

  String get locale => _locale;
  AppStrings get strings => AppStrings.of(_locale);
  bool get reminderEnabled => _reminderEnabled;
  bool get transliteration => _transliteration;
  int get quranTextScale => _quranTextScale;

  static Future<AppController> load() async {
    final preferences = await SharedPreferences.getInstance();
    return AppController._(
      preferences: preferences,
      locale: preferences.getString(_localeKey) == 'en' ? 'en' : 'sv',
      reminderEnabled: preferences.getBool(_reminderKey) ?? false,
      transliteration: preferences.getBool(_transliterationKey) ?? true,
      quranTextScale: (preferences.getInt(_quranScaleKey) ?? 1).clamp(0, 2),
    );
  }

  /// Används av tester och förhandsvisningar utan plattformsinställningar.
  @visibleForTesting
  factory AppController.inMemory({
    String locale = 'sv',
    bool reminderEnabled = false,
    bool transliteration = true,
    int quranTextScale = 1,
  }) {
    return AppController._(
      preferences: null,
      locale: locale,
      reminderEnabled: reminderEnabled,
      transliteration: transliteration,
      quranTextScale: quranTextScale,
    );
  }

  Future<void> setLocale(String value) async {
    final next = value == 'en' ? 'en' : 'sv';
    if (next == _locale) return;
    _locale = next;
    notifyListeners();
    await _preferences?.setString(_localeKey, next);
  }

  Future<void> toggleLocale() => setLocale(_locale == 'sv' ? 'en' : 'sv');

  Future<void> setReminderEnabled(bool value) async {
    if (value == _reminderEnabled) return;
    _reminderEnabled = value;
    notifyListeners();
    await _preferences?.setBool(_reminderKey, value);
  }

  Future<void> setTransliteration(bool value) async {
    if (value == _transliteration) return;
    _transliteration = value;
    notifyListeners();
    await _preferences?.setBool(_transliterationKey, value);
  }

  Future<void> setQuranTextScale(int value) async {
    final next = value.clamp(0, 2);
    if (next == _quranTextScale) return;
    _quranTextScale = next;
    notifyListeners();
    await _preferences?.setInt(_quranScaleKey, next);
  }
}
