import 'dart:math' as math;

import '../core/formatters.dart';

/// Europe/Stockholm-klocka utan extern tidszonsdatabas, så att appen fungerar
/// offline. Sommartid: sista söndagen i mars kl. 01:00 UTC till sista söndagen
/// i oktober kl. 01:00 UTC.
abstract final class StockholmClock {
  static DateTime _lastSundayUtc(int year, int month) {
    final lastDay = DateTime.utc(year, month + 1, 0);
    final daysBack = lastDay.weekday % 7;
    return DateTime.utc(year, month, lastDay.day - daysBack, 1);
  }

  static Duration offsetAt(DateTime utc) {
    final moment = utc.toUtc();
    final year = moment.year;
    final dstStart = _lastSundayUtc(year, 3);
    final dstEnd = _lastSundayUtc(year, 10);
    final isSummer = !moment.isBefore(dstStart) && moment.isBefore(dstEnd);
    return Duration(hours: isSummer ? 2 : 1);
  }

  /// Väggklockan i Stockholm för ett givet UTC-ögonblick.
  static DateTime wallTimeOf(DateTime utc) => utc.toUtc().add(offsetAt(utc));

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
    var offset = offsetAt(wall);
    var instant = wall.subtract(offset);
    final secondOffset = offsetAt(instant);
    if (secondOffset != offset) {
      instant = wall.subtract(secondOffset);
    }
    return instant;
  }
}

/// Bönetider för en dag, i minuter från lokal midnatt.
class TawkitDayTimes {
  const TawkitDayTimes({
    required this.fajr,
    required this.sunrise,
    required this.dhuhr,
    required this.asr,
    required this.maghrib,
    required this.isha,
  });

  final int fajr;
  final int sunrise;
  final int dhuhr;
  final int asr;
  final int maghrib;
  final int isha;

  int forKey(String key) => switch (key) {
        'fajr' => fajr,
        'sunrise' => sunrise,
        'dhuhr' => dhuhr,
        'asr' => asr,
        'maghrib' => maghrib,
        _ => isha,
      };

  String formatForKey(String key) => formatMinutes(forKey(key));

  String get fajrText => formatMinutes(fajr);
  String get sunriseText => formatMinutes(sunrise);
  String get dhuhrText => formatMinutes(dhuhr);
  String get asrText => formatMinutes(asr);
  String get maghribText => formatMinutes(maghrib);
  String get ishaText => formatMinutes(isha);

  static String formatMinutes(int minutes) {
    final v = ((minutes % 1440) + 1440) % 1440;
    return '${(v ~/ 60).toString().padLeft(2, '0')}:${(v % 60).toString().padLeft(2, '0')}';
  }
}

/// Port av TawkitTimes v1.7 (https://www.tawkit.net/widget.js) för Halmstad.
///
/// Samma NOAA/Meeus-astronomi, ISNA-vinklar (15°/15°), standard Asr (skugga x1),
/// höjd 0 m, avrundning uppåt och moskéns minutsjusteringar
/// (-1,-1,-1,-1,0,0) som webbplatsens Tawkit-widget använder.
abstract final class TawkitTimes {
  static const double latitude = 56.67446;
  static const double longitude = 12.85676;
  static const double elevation = 0;
  static const String method = 'ISNA';
  static const double fajrAngle = 15;
  static const double ishaAngle = 15;
  static const int asrShadow = 1;
  static const List<int> adjustment = [-1, -1, -1, -1, 0, 0];

  static const _d2r = math.pi / 180;
  static const _r2d = 180 / math.pi;

  static double _sin(double degrees) => math.sin(degrees * _d2r);
  static double _cos(double degrees) => math.cos(degrees * _d2r);
  static double _tan(double degrees) => math.tan(degrees * _d2r);
  static double _asin(double x) => math.asin(x.clamp(-1.0, 1.0)) * _r2d;
  static double _acos(double x) => math.acos(x.clamp(-1.0, 1.0)) * _r2d;
  static double _atan(double x) => math.atan(x) * _r2d;
  static double _mod(double a, double b) => ((a % b) + b) % b;

  /// Julianskt dygn vid 0h UT.
  static double julian(int y, int m, int d) {
    var year = y;
    var month = m;
    if (month <= 2) {
      year -= 1;
      month += 12;
    }
    final a = year ~/ 100;
    final b = 2 - a + a ~/ 4;
    return (365.25 * (year + 4716)).floor() +
        (30.6001 * (month + 1)).floor() +
        d +
        b -
        1524.5;
  }

  /// Solens deklinationsvinkel (grader) och ekvationstid (minuter).
  static ({double decl, double eot}) sun(double jd) {
    final t = (jd - 2451545) / 36525;
    final l0 = _mod(280.46646 + t * (36000.76983 + t * 0.0003032), 360);
    final m = 357.52911 + t * (35999.05029 - 0.0001537 * t);
    final e = 0.016708634 - t * (0.000042037 + 0.0000001267 * t);
    final c = _sin(m) * (1.914602 - t * (0.004817 + 0.000014 * t)) +
        _sin(2 * m) * (0.019993 - 0.000101 * t) +
        _sin(3 * m) * 0.000289;
    final om = 125.04 - 1934.136 * t;
    final lambda = l0 + c - 0.00569 - 0.00478 * _sin(om);
    final eps = 23 +
        (26 +
                (21.448 - t * (46.815 + t * (0.00059 - t * 0.001813))) / 60) /
            60 +
        0.00256 * _cos(om);
    final y = _tan(eps / 2) * _tan(eps / 2);
    final eot = 4 * _r2d *
        (y * _sin(2 * l0) -
            2 * e * _sin(m) +
            4 * e * y * _sin(m) * _cos(2 * l0) -
            0.5 * y * y * _sin(4 * l0) -
            1.25 * e * e * _sin(2 * m));
    return (decl: _asin(_sin(eps) * _sin(lambda)), eot: eot);
  }

  /// Minuter efter 0h UT då solen når en viss höjd, före (-1) eller efter (+1)
  /// högsta punkten; side 0 = högsta punkten (Dhuhr). Tre iterationer.
  static double event(
    double jd0,
    double lat,
    double lng,
    double Function(double decl)? altByDeclination,
    double? alt,
    int side,
    double guess,
  ) {
    var t = guess;
    for (var i = 0; i < 3; i++) {
      final s = sun(jd0 + t / 1440);
      final noon = 720 - 4 * lng - s.eot;
      if (side == 0) {
        t = noon;
        continue;
      }
      final a = altByDeclination != null ? altByDeclination(s.decl) : alt!;
      final c = (_sin(a) - _sin(lat) * _sin(s.decl)) /
          (_cos(lat) * _cos(s.decl));
      if (c < -1 || c > 1) return double.nan;
      t = noon + side * 4 * _acos(c);
    }
    return t;
  }

  static double _asrAngle(double decl) {
    final lat = latitude.abs() > 65
        ? (latitude > 0 ? 65.0 : -65.0)
        : latitude;
    return _atan(1 / (asrShadow + _tan((lat - decl).abs())));
  }

  /// Exakta tider i minuter från lokal midnatt (före avrundning).
  static ({double fajr, double sunrise, double dhuhr, double asr, double maghrib, double isha}) exact(int y, int m, int d) {
    final lat = latitude.abs() > 65
        ? (latitude > 0 ? 65.0 : -65.0)
        : latitude;
    const lng = longitude;
    final jd0 = julian(y, m, d);
    final n0 = 720 - 4 * lng;
    final horizon = -(0.833 + 0.0347 * math.sqrt(elevation));
    final ut = <String, double>{
      'fajr': event(jd0, lat, lng, null, -fajrAngle, -1, n0 - 360),
      'sunrise': event(jd0, lat, lng, null, horizon, -1, n0 - 360),
      'dhuhr': event(jd0, lat, lng, null, 0, 0, n0),
      'asr': event(jd0, lat, lng, _asrAngle, null, 1, n0 + 210),
      'sunset': event(jd0, lat, lng, null, horizon, 1, n0 + 360),
    };
    ut['maghrib'] = ut['sunset']!;
    ut['isha'] = event(jd0, lat, lng, null, -ishaAngle, 1, n0 + 420);

    // Höga breddgrader: begränsa Fajr/Isha till en andel av natten (Tawkit 'angle').
    final night = 1440 - (ut['sunset']! - ut['sunrise']!);
    if (night > 0) {
      final part = night * fajrAngle / 60;
      if (ut['fajr']!.isNaN || ut['sunrise']! - ut['fajr']! > part) {
        ut['fajr'] = ut['sunrise']! - part;
      }
      final pi = night * ishaAngle / 60;
      if (ut['isha']!.isNaN || ut['isha']! - ut['sunset']! > pi) {
        ut['isha'] = ut['sunset']! + pi;
      }
    }

    final day0 = DateTime.utc(y, m, d).millisecondsSinceEpoch;
    double local(String key, int adjust) {
      final t = ut[key]!;
      if (t.isNaN) return double.nan;
      final ms = day0 + t * 60000;
      final offset = StockholmClock.offsetAt(
        DateTime.fromMillisecondsSinceEpoch(ms.round(), isUtc: true),
      ).inMinutes;
      return t + offset + adjust;
    }

    return (
      fajr: local('fajr', adjustment[0]),
      sunrise: local('sunrise', adjustment[1]),
      dhuhr: local('dhuhr', adjustment[2]),
      asr: local('asr', adjustment[3]),
      maghrib: local('maghrib', adjustment[4]),
      isha: local('isha', adjustment[5]),
    );
  }

  static int _roundUp(double v) => (v - 1e-9).ceil();

  /// Avrundade bönetider för ett datum, precis som TawkitTimes.day().
  static TawkitDayTimes day(int y, int m, int d) {
    final ex = exact(y, m, d);
    return TawkitDayTimes(
      fajr: _roundUp(ex.fajr),
      sunrise: _roundUp(ex.sunrise),
      dhuhr: _roundUp(ex.dhuhr),
      asr: _roundUp(ex.asr),
      maghrib: _roundUp(ex.maghrib),
      isha: _roundUp(ex.isha),
    );
  }

  /// Beräknar bönetider för ett datum nyckelformat (YYYY-MM-DD).
  static TawkitDayTimes dayForKey(String dateKey) {
    final date = parseDateKey(dateKey);
    return day(date.year, date.month, date.day);
  }
}
