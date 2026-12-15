import 'package:adhan_dart/adhan_dart.dart';
import 'package:hijri/hijri_calendar.dart';

import '../core/formatters.dart';
import '../models/prayer.dart';
import 'prayer_reference.dart';

class HijriDateInfo {
  const HijriDateInfo({
    required this.day,
    required this.month,
    required this.year,
    required this.monthNameSv,
    required this.monthNameEn,
  });

  final int day;
  final int month;
  final int year;
  final String monthNameSv;
  final String monthNameEn;

  String monthName(String locale) => locale == 'sv' ? monthNameSv : monthNameEn;
}

/// Port av webbplatsens bönetidslogik (src/lib/prayer-times.ts och dates.ts).
/// Halmstad ligger i Europe/Stockholm; sommartid räknas fram utan extern
/// tidszonsdatabas så att appen fungerar offline.
abstract final class PrayerService {
  static const settings = PrayerSettings();

  static const _svHijriMonths = [
    'Muharram',
    'Safar',
    'Rabi al-Awwal',
    'Rabi al-Thani',
    'Jumada al-Awwal',
    'Jumada al-Thani',
    'Rajab',
    "Sha'ban",
    'Ramadan',
    'Shawwal',
    "Dhu al-Qi'dah",
    'Dhu al-Hijjah',
  ];

  static const _enHijriMonths = [
    'Muharram',
    'Safar',
    "Rabi' al-Awwal",
    "Rabi' al-Thani",
    'Jumada al-Awwal',
    'Jumada al-Thani',
    'Rajab',
    "Sha'ban",
    'Ramadan',
    'Shawwal',
    "Dhu al-Qi'dah",
    'Dhu al-Hijjah',
  ];

  static final Map<String, ResolvedPrayerDay> _dayCache = {};
  static final Map<String, List<TimelinePrayer>> _timelineCache = {};

  static String _pad(int value) => value.toString().padLeft(2, '0');

  static DateTime _lastSundayUtc(int year, int month) {
    final lastDay = DateTime.utc(year, month + 1, 0);
    final daysBack = lastDay.weekday % 7;
    return DateTime.utc(year, month, lastDay.day - daysBack, 1);
  }

  static Duration stockholmOffsetAt(DateTime utc) {
    final moment = utc.toUtc();
    final year = moment.year;
    final dstStart = _lastSundayUtc(year, 3);
    final dstEnd = _lastSundayUtc(year, 10);
    final isSummer = !moment.isBefore(dstStart) && moment.isBefore(dstEnd);
    return Duration(hours: isSummer ? 2 : 1);
  }

  /// Väggklockan i Stockholm för ett givet UTC-ögonblick.
  static DateTime wallTimeOf(DateTime utc) =>
      utc.toUtc().add(stockholmOffsetAt(utc));

  static DateTime nowUtc() => DateTime.now().toUtc();

  static DateTime nowWall() => wallTimeOf(nowUtc());

  static String todayKey([DateTime? nowUtcValue]) =>
      dateKeyOf(wallTimeOf(nowUtcValue ?? nowUtc()));

  static DateTime wallToUtc(String dateKey, String time) {
    final date = parseDateKey(dateKey);
    final parts = time.split(':');
    final hour = int.parse(parts[0]);
    final minute = int.parse(parts[1]);
    final wall = DateTime.utc(date.year, date.month, date.day, hour, minute);
    var offset = stockholmOffsetAt(wall);
    var instant = wall.subtract(offset);
    final secondOffset = stockholmOffsetAt(instant);
    if (secondOffset != offset) {
      instant = wall.subtract(secondOffset);
    }
    return instant;
  }

  static String _formatWall(DateTime utc) {
    final wall = wallTimeOf(utc);
    return '${_pad(wall.hour)}:${_pad(wall.minute)}';
  }

  static CalculationParameters _parameters() {
    final params = CalculationMethodParameters.muslimWorldLeague();
    params.madhab = Madhab.shafi;
    params.highLatitudeRule = HighLatitudeRule.twilightAngle;
    params.adjustments = {
      Prayer.fajr: 23,
      Prayer.sunrise: 0,
      Prayer.dhuhr: -1,
      Prayer.asr: 0,
      Prayer.maghrib: 0,
      Prayer.isha: -15,
    };
    return params;
  }

  static RefTimes _computeBaseTimes(String dateKey) {
    final exact = referenceTimetable[dateKey];
    if (exact != null) return exact;

    final template = monthlyTemplate[dateKey.substring(5)];
    if (template != null) return template;

    final date = parseDateKey(dateKey);
    final times = PrayerTimes(
      coordinates: Coordinates(settings.latitude, settings.longitude),
      date: DateTime(date.year, date.month, date.day),
      calculationParameters: _parameters(),
    );

    return RefTimes(
      fajr: _formatWall(times.fajr),
      sunrise: _formatWall(times.sunrise),
      dhuhr: _formatWall(times.dhuhr),
      asr: _formatWall(times.asr),
      maghrib: _formatWall(times.maghrib),
      isha: _formatWall(times.isha),
    );
  }

  static int _offsetFor(PrayerKey key) {
    return switch (key) {
      PrayerKey.fajr => settings.fajrOffset,
      PrayerKey.dhuhr => settings.dhuhrOffset,
      PrayerKey.asr => settings.asrOffset,
      PrayerKey.maghrib => settings.maghribOffset,
      PrayerKey.isha => settings.ishaOffset,
      PrayerKey.sunrise => 0,
    };
  }

  static ResolvedPrayerDay resolveDay(String dateKey) {
    final cached = _dayCache[dateKey];
    if (cached != null) return cached;

    final base = _computeBaseTimes(dateKey);
    final slots = <PrayerSlot>[];
    for (final key in PrayerKey.values) {
      final adhan = base.forKey(key.name);
      final isSunrise = key == PrayerKey.sunrise;
      final offset = isSunrise ? null : _offsetFor(key);
      slots.add(
        PrayerSlot(
          key: key,
          adhan: adhan,
          iqamah: offset == null ? null : _addMinutes(adhan, offset),
          offset: offset,
          overridden: false,
        ),
      );
    }

    final byKey = {for (final slot in slots) slot.key: slot};
    final day = ResolvedPrayerDay(
      dateKey: dateKey,
      isFriday: parseDateKey(dateKey).weekday == DateTime.friday,
      slots: slots,
      byKey: byKey,
      jumuah: JumuahTimes(
        khutbah: settings.khutbahTime,
        iqamah: settings.jumuahTime,
      ),
      notes: null,
      overridden: false,
    );
    _dayCache[dateKey] = day;
    return day;
  }

  static String _addMinutes(String time, int minutes) {
    final parts = time.split(':');
    final total =
        (int.parse(parts[0]) * 60 + int.parse(parts[1]) + minutes + 1440) %
            1440;
    return '${_pad(total ~/ 60)}:${_pad(total % 60)}';
  }

  static List<ResolvedPrayerDay> range(String startKey, int count) {
    return List.generate(count, (index) {
      return resolveDay(addDaysToKey(startKey, index));
    }, growable: false);
  }

  static List<ResolvedPrayerDay> month(String monthKey) {
    final days = daysInMonth(monthKey);
    return range('$monthKey-01', days);
  }

  static List<TimelinePrayer> timeline(String startKey, int days) {
    final cacheKey = '$startKey:$days';
    final cached = _timelineCache[cacheKey];
    if (cached != null) return cached;

    final result = <TimelinePrayer>[];
    for (var index = 0; index < days; index++) {
      final dateKey = addDaysToKey(startKey, index);
      final day = resolveDay(dateKey);
      for (final key in congregationalKeys) {
        if (day.isFriday && key == PrayerKey.dhuhr) continue;
        final slot = day.byKey[key]!;
        result.add(
          TimelinePrayer(
            key: TimelineKey.values.byName(key.name),
            dateKey: dateKey,
            time: slot.adhan,
            iqamah: slot.iqamah,
            khutbah: null,
            instant: wallToUtc(dateKey, slot.adhan),
            isFriday: day.isFriday,
          ),
        );
      }
      if (day.isFriday) {
        result.add(
          TimelinePrayer(
            key: TimelineKey.jumuah,
            dateKey: dateKey,
            time: day.jumuah.iqamah,
            iqamah: day.jumuah.iqamah,
            khutbah: day.jumuah.khutbah,
            instant: wallToUtc(dateKey, day.jumuah.iqamah),
            isFriday: true,
          ),
        );
      }
    }
    result.sort((a, b) => a.instant.compareTo(b.instant));
    _timelineCache[cacheKey] = result;
    return result;
  }

  static TimelinePrayer? nextPrayer(List<TimelinePrayer> list, DateTime now) {
    for (final prayer in list) {
      if (prayer.instant.isAfter(now)) return prayer;
    }
    return null;
  }

  static int secondsUntil(TimelinePrayer? prayer, DateTime now) {
    if (prayer == null) return 0;
    final seconds = prayer.instant.difference(now).inSeconds;
    return seconds < 0 ? 0 : seconds;
  }

  static bool hasPassed(String dateKey, String time, DateTime now) {
    return !wallToUtc(dateKey, time).isAfter(now);
  }

  static HijriDateInfo hijri(String dateKey) {
    final date = parseDateKey(dateKey);
    final value = HijriCalendar.fromDate(
      DateTime(date.year, date.month, date.day),
    );
    return HijriDateInfo(
      day: value.hDay,
      month: value.hMonth,
      year: value.hYear,
      monthNameSv: _svHijriMonths[(value.hMonth - 1).clamp(0, 11)],
      monthNameEn: _enHijriMonths[(value.hMonth - 1).clamp(0, 11)],
    );
  }

  static List<String> monthKeysAround(String monthKey) {
    return [
      addMonthsToKey('$monthKey-01', -1).substring(0, 7),
      monthKey,
      addMonthsToKey('$monthKey-01', 1).substring(0, 7),
    ];
  }
}
