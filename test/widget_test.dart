import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';

import 'package:halmstad_moske/core/app_controller.dart';
import 'package:halmstad_moske/core/app_scope.dart';
import 'package:halmstad_moske/core/app_theme.dart';
import 'package:halmstad_moske/core/formatters.dart';
import 'package:halmstad_moske/data/prayer_service.dart';
import 'package:halmstad_moske/data/site_content.dart';
import 'package:halmstad_moske/models/prayer.dart';
import 'package:halmstad_moske/screens/home_screen.dart';
import 'package:halmstad_moske/screens/more_screen.dart';

void main() {
  group('formatters', () {
    test('formats date keys and month arithmetic', () {
      expect(dateKeyOf(DateTime(2026, 1, 5)), '2026-01-05');
      expect(addMonthsToKey('2026-01-31', 1), '2026-02-28');
      expect(addDaysToKey('2026-12-31', 1), '2027-01-01');
      expect(daysInMonth('2026-02'), 28);
    });

    test('fills templates and computes campaign progress', () {
      expect(fill('Hej {name}', {'name': 'Amina'}), 'Hej Amina');
      expect(fill('{a} + {b}', {'a': 1, 'b': 2}), '1 + 2');
      expect(campaignProgress(62500, 150000), 42);
      expect(campaignProgress(10, 0), 0);
    });
  });

  group('PrayerService', () {
    test('uses the mosque reference timetable and iqamah offsets', () {
      final day = PrayerService.resolveDay('2026-11-01');
      expect(day.byKey[PrayerKey.fajr]!.adhan, '05:30');
      expect(day.byKey[PrayerKey.fajr]!.iqamah, '05:45');
      expect(day.byKey[PrayerKey.dhuhr]!.iqamah, '12:02');
      expect(day.byKey[PrayerKey.maghrib]!.iqamah, '16:31');
      expect(day.byKey[PrayerKey.isha]!.iqamah, '18:14');
      expect(day.byKey[PrayerKey.sunrise]!.iqamah, isNull);
    });

    test('replaces Friday dhuhr with Jumu\u2019ah in the timeline', () {
      final timeline = PrayerService.timeline('2026-11-06', 1);
      expect(timeline.any((item) => item.key == TimelineKey.dhuhr), isFalse);
      final jumuah =
          timeline.firstWhere((item) => item.key == TimelineKey.jumuah);
      expect(jumuah.time, '12:15');
      expect(jumuah.khutbah, '12:00');
    });

    test('applies European Stockholm summer time manually', () {
      expect(
        PrayerService.wallTimeOf(DateTime.utc(2026, 7, 1, 12)).hour,
        14,
      );
      expect(
        PrayerService.wallTimeOf(DateTime.utc(2026, 1, 1, 12)).hour,
        13,
      );
    });

    test('marks Jumuah as passed after its iqamah', () {
      const dateKey = '2026-11-06';
      const iqamah = '12:15';
      final before = PrayerService.wallToUtc(dateKey, '12:14');
      final after = PrayerService.wallToUtc(dateKey, '12:16');

      expect(PrayerService.hasPassed(dateKey, iqamah, before), isFalse);
      expect(PrayerService.hasPassed(dateKey, iqamah, after), isTrue);
    });
  });

  test('announcement filtering respects publication and schedule', () {
    final notice = SiteContent.announcements
        .singleWhere((item) => item.id == 'official-mobile-app');
    final now = notice.startsAt!.add(const Duration(seconds: 1));
    final active = SiteContent.activeAnnouncements(now);

    expect(active.first, notice);
    expect(notice.category, 'VIKTIGT');
    expect(
      active.every((item) =>
          item.published &&
          (item.startsAt == null || !item.startsAt!.isAfter(now)) &&
          (item.endsAt == null || item.endsAt!.isAfter(now))),
      isTrue,
    );
  });

  testWidgets('More screen switches language through AppController',
      (WidgetTester tester) async {
    final controller = AppController.inMemory();
    await tester.pumpWidget(
      AppScope(
        controller: controller,
        child: MaterialApp(
          theme: AppTheme.dark(),
          home: MoreScreen(onNavigate: (_) {}),
        ),
      ),
    );
    await tester.pump();

    expect(find.text('Mer'), findsOneWidget);
    expect(find.text('Kontakt & besök'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('More'), findsOneWidget);
    expect(find.text('Contact & visit'), findsOneWidget);
  });

  testWidgets('Home prayer cards lay out at desktop and tablet widths',
      (WidgetTester tester) async {
    await initializeDateFormatting('sv_SE');
    tester.view.devicePixelRatio = 1;
    for (final size in [const Size(800, 800), const Size(1280, 800)]) {
      tester.view.physicalSize = size;
      final controller = AppController.inMemory();

      await tester.pumpWidget(
        AppScope(
          controller: controller,
          child: MaterialApp(
            theme: AppTheme.dark(),
            home: HomeScreen(
              onNavigate: (_) {},
              onOpenSurah: (_) {},
            ),
          ),
        ),
      );

      expect(tester.takeException(), isNull);
      await tester.pump();
      expect(tester.takeException(), isNull);

      await tester.pumpWidget(const SizedBox.shrink());
      controller.dispose();
    }
    tester.view.resetPhysicalSize();
    tester.view.resetDevicePixelRatio();
  });
}
