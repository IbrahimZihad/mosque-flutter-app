import 'package:hijri/hijri_calendar.dart';

import '../core/formatters.dart';
import '../models/prayer.dart';
import 'prayer_reference.dart';
import 'tawkit_times.dart';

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

  static Duration stockholmOffsetAt(DateTime utc) =>
      StockholmClock.offsetAt(utc);

  /// Väggklockan i Stockholm för ett givet UTC-ögonblick.
  static DateTime wallTimeOf(DateTime utc) => StockholmClock.wallTimeOf(utc);

  static DateTime nowUtc() => StockholmClock.nowUtc();

  static DateTime nowWall() => StockholmClock.nowWall();

  static String todayKey([DateTime? nowUtcValue]) =>
      StockholmClock.todayKey(nowUtcValue);

  static DateTime wallToUtc(String dateKey, String time) =>
      StockholmClock.wallToUtc(dateKey, time);

  /// Moskéns publicerade referenstider har företräde; övriga datum beräknas med
  /// samma Tawkit ISNA-metod och minutsjusteringar som webbplatsens widget.
  static RefTimes _computeBaseTimes(String dateKey) {
    final exact = referenceTimetable[dateKey];
    if (exact != null) return exact;

    final tawkit = TawkitTimes.dayForKey(dateKey);
    return RefTimes(
      fajr: tawkit.fajrText,
      sunrise: tawkit.sunriseText,
      dhuhr: tawkit.dhuhrText,
      asr: tawkit.asrText,
      maghrib: tawkit.maghribText,
      isha: tawkit.ishaText,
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
            iqamahInstant: wallToUtc(dateKey, slot.iqamah ?? slot.adhan),
            isFriday: day.isFriday,
          ),
        );
      }
      if (day.isFriday) {
        final jumuahInstant = wallToUtc(dateKey, day.jumuah.iqamah);
        result.add(
          TimelinePrayer(
            key: TimelineKey.jumuah,
            dateKey: dateKey,
            time: day.jumuah.iqamah,
            iqamah: day.jumuah.iqamah,
            khutbah: day.jumuah.khutbah,
            instant: jumuahInstant,
            iqamahInstant: jumuahInstant,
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

  /// Motsvarar webbplatsens getPrayerCountdown (useNow.ts):
  /// nedräkning till adhan, sedan till iqamah, därefter 10 minuter
  /// förberedelse innan nästa bön.
  static PrayerCountdown countdown(List<TimelinePrayer> timeline, DateTime now) {
    for (var i = timeline.length - 1; i >= 0; i--) {
      final prayer = timeline[i];
      final adhan = prayer.instant;
      if (adhan.isAfter(now)) continue;

      final iqamah = prayer.iqamahInstant.isBefore(adhan)
          ? adhan
          : prayer.iqamahInstant;
      final preparationEnds = iqamah.add(const Duration(minutes: 10));
      if (!now.isBefore(preparationEnds)) continue;

      if (now.isBefore(iqamah)) {
        final seconds = iqamah.difference(now).inSeconds;
        return PrayerCountdown(
          prayer: prayer,
          phase: PrayerCountdownPhase.iqamah,
          remainingSeconds: seconds < 0 ? 0 : seconds,
        );
      }
      return PrayerCountdown(
        prayer: prayer,
        phase: PrayerCountdownPhase.preparation,
        remainingSeconds: 0,
      );
    }

    final next = nextPrayer(timeline, now);
    if (next == null) {
      return const PrayerCountdown(
        prayer: null,
        phase: PrayerCountdownPhase.none,
        remainingSeconds: 0,
      );
    }
    return PrayerCountdown(
      prayer: next,
      phase: PrayerCountdownPhase.adhan,
      remainingSeconds: secondsUntil(next, now),
    );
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
