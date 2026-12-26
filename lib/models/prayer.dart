enum PrayerKey { fajr, sunrise, dhuhr, asr, maghrib, isha }

enum TimelineKey { fajr, dhuhr, asr, maghrib, isha, jumuah }

const congregationalKeys = <PrayerKey>[
  PrayerKey.fajr,
  PrayerKey.dhuhr,
  PrayerKey.asr,
  PrayerKey.maghrib,
  PrayerKey.isha,
];

extension PrayerKeyX on PrayerKey {
  String get label => switch (this) {
        PrayerKey.fajr => 'Fajr',
        PrayerKey.sunrise => 'Sunrise',
        PrayerKey.dhuhr => 'Dhuhr',
        PrayerKey.asr => 'Asr',
        PrayerKey.maghrib => 'Maghrib',
        PrayerKey.isha => 'Isha',
      };
}

extension TimelineKeyX on TimelineKey {
  String get label => switch (this) {
        TimelineKey.fajr => 'Fajr',
        TimelineKey.dhuhr => 'Dhuhr',
        TimelineKey.asr => 'Asr',
        TimelineKey.maghrib => 'Maghrib',
        TimelineKey.isha => 'Isha',
        TimelineKey.jumuah => "Jumu'ah",
      };

  PrayerKey? get prayerKey => switch (this) {
        TimelineKey.fajr => PrayerKey.fajr,
        TimelineKey.dhuhr => PrayerKey.dhuhr,
        TimelineKey.asr => PrayerKey.asr,
        TimelineKey.maghrib => PrayerKey.maghrib,
        TimelineKey.isha => PrayerKey.isha,
        TimelineKey.jumuah => null,
      };
}

class PrayerSlot {
  const PrayerSlot({
    required this.key,
    required this.adhan,
    required this.iqamah,
    required this.offset,
    required this.overridden,
  });

  final PrayerKey key;
  final String adhan;
  final String? iqamah;
  final int? offset;
  final bool overridden;
}

class JumuahTimes {
  const JumuahTimes({required this.khutbah, required this.iqamah});

  final String khutbah;
  final String iqamah;
}

class ResolvedPrayerDay {
  const ResolvedPrayerDay({
    required this.dateKey,
    required this.isFriday,
    required this.slots,
    required this.byKey,
    required this.jumuah,
    required this.notes,
    required this.overridden,
  });

  final String dateKey;
  final bool isFriday;
  final List<PrayerSlot> slots;
  final Map<PrayerKey, PrayerSlot> byKey;
  final JumuahTimes jumuah;
  final String? notes;
  final bool overridden;
}

class TimelinePrayer {
  const TimelinePrayer({
    required this.key,
    required this.dateKey,
    required this.time,
    required this.iqamah,
    required this.khutbah,
    required this.instant,
    required this.iqamahInstant,
    required this.isFriday,
  });

  final TimelineKey key;
  final String dateKey;
  final String time;
  final String? iqamah;
  final String? khutbah;
  final DateTime instant;
  final DateTime iqamahInstant;
  final bool isFriday;
}

enum PrayerCountdownPhase { adhan, iqamah, preparation, none }

class PrayerCountdown {
  const PrayerCountdown({
    required this.prayer,
    required this.phase,
    required this.remainingSeconds,
  });

  final TimelinePrayer? prayer;
  final PrayerCountdownPhase phase;
  final int remainingSeconds;
}

class PrayerSettings {
  const PrayerSettings({
    this.latitude = 56.6715,
    this.longitude = 12.8639,
    this.fajrOffset = 15,
    this.dhuhrOffset = 10,
    this.asrOffset = 10,
    this.maghribOffset = 5,
    this.ishaOffset = 0,
    this.jumuahTime = '12:15',
    this.khutbahTime = '12:00',
  });

  final double latitude;
  final double longitude;
  final int fajrOffset;
  final int dhuhrOffset;
  final int asrOffset;
  final int maghribOffset;
  final int ishaOffset;
  final String jumuahTime;
  final String khutbahTime;
}
