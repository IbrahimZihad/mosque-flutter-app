import 'dart:async';

import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../data/prayer_service.dart';
import '../data/quran_repository.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../models/content.dart';
import '../models/prayer.dart';
import '../models/quran.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/inspiration_slideshow.dart';
import '../widgets/page_layout.dart';
import '../widgets/pulse_dot.dart';
import '../widgets/site_icon.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({
    super.key,
    required this.onNavigate,
    required this.onOpenSurah,
  });

  final ValueChanged<AppDestination> onNavigate;
  final ValueChanged<String> onOpenSurah;

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _ticker;
  DateTime _nowUtc = PrayerService.nowUtc();
  late String _todayKey;
  late ResolvedPrayerDay _today;
  late List<TimelinePrayer> _timeline;
  late final Future<List<QuranSurah>> _surahs = QuranRepository.load();

  @override
  void initState() {
    super.initState();
    _loadTimeline();
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _tick());
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TickerMode.of(context)) {
      _ticker ??= Timer.periodic(const Duration(seconds: 1), (_) => _tick());
    } else {
      _ticker?.cancel();
      _ticker = null;
    }
  }

  void _loadTimeline() {
    _todayKey = PrayerService.todayKey(_nowUtc);
    _today = PrayerService.resolveDay(_todayKey);
    _timeline = PrayerService.timeline(_todayKey, 8);
  }

  void _tick() {
    if (!mounted) return;
    final now = PrayerService.nowUtc();
    final key = PrayerService.todayKey(now);
    if (key != _todayKey) {
      _todayKey = key;
      _today = PrayerService.resolveDay(key);
      _timeline = PrayerService.timeline(key, 8);
    }
    setState(() => _nowUtc = now);
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScopeHolder.strings(context);
    final locale = controller.locale;
    final next = PrayerService.nextPrayer(_timeline, _nowUtc);
    final remaining = PrayerService.secondsUntil(next, _nowUtc);

    return PageEnter(
      child: PageScroll(
        storageKey: 'home_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _HomeHero(
              today: _today,
              todayKey: _todayKey,
              next: next,
              remaining: remaining,
              nowUtc: _nowUtc,
              strings: controller,
              locale: locale,
              onNavigate: widget.onNavigate,
            ),
            const SizedBox(height: 30),
            _QuranAndSupport(
              strings: controller,
              surahs: _surahs,
              onNavigate: widget.onNavigate,
              onOpenSurah: widget.onOpenSurah,
            ),
            const SizedBox(height: 34),
            _NewsSection(
              strings: controller,
              locale: locale,
              onNavigate: widget.onNavigate,
            ),
            const SizedBox(height: 34),
            _ServicesSection(
              strings: controller,
              locale: locale,
              onNavigate: widget.onNavigate,
            ),
            const SizedBox(height: 26),
            Wrap(
              alignment: WrapAlignment.center,
              crossAxisAlignment: WrapCrossAlignment.center,
              spacing: 4,
              runSpacing: 4,
              children: [
                Text(
                  controller.contact.openingHours,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmSand.withOpacity(0.72),
                      ),
                ),
                TextButton(
                  onPressed: () => widget.onNavigate(AppDestination.contact),
                  child: Text(controller.contact.visitUs),
                ),
              ],
            ),
            AppFooter(onNavigate: widget.onNavigate),
          ],
        ),
      ),
    );
  }
}

/// Liten hjälpare så skärmen slipper importera AppScope på flera ställen.
abstract final class AppScopeHolder {
  static AppStrings strings(BuildContext context) {
    return AppScope.of(context).strings;
  }
}

class _HomeHero extends StatelessWidget {
  const _HomeHero({
    required this.today,
    required this.todayKey,
    required this.next,
    required this.remaining,
    required this.nowUtc,
    required this.strings,
    required this.locale,
    required this.onNavigate,
  });

  final ResolvedPrayerDay today;
  final String todayKey;
  final TimelinePrayer? next;
  final int remaining;
  final DateTime nowUtc;
  final AppStrings strings;
  final String locale;
  final ValueChanged<AppDestination> onNavigate;

  String get _nextName {
    if (next == null) return 'Fajr';
    if (next!.key == TimelineKey.jumuah) return strings.prayer.jumuahShort;
    return next!.key.label;
  }

  @override
  Widget build(BuildContext context) {
    final hijri = PrayerService.hijri(todayKey);
    final compact = formatDurationCompact(remaining, locale);
    final nextLine = next == null
        ? strings.home.countdownEyebrow
        : fill(strings.home.nextPrayerIn, {
            'prayer': _nextName,
            'time': compact,
          });

    final countdown = _CountdownCard(
      countdown:
          next == null ? '--:--:--' : formatDurationFromSeconds(remaining),
      nextLine: nextLine,
      label: strings.home.countdownEyebrow,
    );
    final nextCard = _NextPrayerCard(
      strings: strings,
      next: next,
      nextName: _nextName,
    );
    final sunrise = _SunriseCard(
      strings: strings,
      time: today.byKey[PrayerKey.sunrise]?.adhan ?? '—',
    );

    return Column(
      children: [
        Text(
          '${formatLongWeekday(todayKey, locale)} '
          '${hijri.day} ${hijri.monthName(locale)} ${hijri.year}  •  '
          '${formatNumericDate(todayKey)}',
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.warmSand.withOpacity(0.88),
            fontSize: 11,
            fontWeight: FontWeight.w600,
            letterSpacing: 0.85,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          strings.home.heroTitle,
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.displayMedium?.copyWith(
                fontSize: MediaQuery.sizeOf(context).width < 500 ? 34 : null,
              ),
        ),
        const SizedBox(height: 20),
        LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth >= 860) {
              return IntrinsicHeight(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(flex: 3, child: nextCard),
                    const SizedBox(width: 14),
                    Expanded(flex: 6, child: countdown),
                    const SizedBox(width: 14),
                    Expanded(flex: 3, child: sunrise),
                  ],
                ),
              );
            }
            return Column(
              children: [
                countdown,
                const SizedBox(height: 12),
                IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Expanded(child: nextCard),
                      const SizedBox(width: 10),
                      Expanded(child: sunrise),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        const SizedBox(height: 18),
        InspirationSlideshow(strings: strings, locale: locale),
        const SizedBox(height: 16),
        _PrayerTiles(
          today: today,
          todayKey: todayKey,
          next: next,
          remaining: remaining,
          nowUtc: nowUtc,
          strings: strings,
          locale: locale,
          onNavigate: onNavigate,
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const PulseDot(),
            const SizedBox(width: 7),
            Flexible(
              child: Text(
                strings.home.liveUpdating,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppColors.warmSand.withOpacity(0.85),
                  fontSize: 11,
                  fontWeight: FontWeight.w500,
                ),
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _CountdownCard extends StatelessWidget {
  const _CountdownCard({
    required this.countdown,
    required this.nextLine,
    required this.label,
  });

  final String countdown;
  final String nextLine;
  final String label;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return GlassPanel(
      radius: 18,
      glow: true,
      backgroundColor: AppColors.midnightRoyalBlue.withOpacity(0.68),
      borderColor: AppColors.antiqueGold.withOpacity(0.5),
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 20),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            label.toUpperCase(),
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.warmSand,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 8),
          FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              countdown,
              textAlign: TextAlign.center,
              style: TextStyle(
                fontFamily: AppFonts.mono,
                fontSize: width < 500 ? 40 : 52,
                height: 1.05,
                letterSpacing: 0.5,
                fontWeight: FontWeight.w700,
                color: AppColors.luminousGold,
                shadows: [
                  Shadow(
                    color: AppColors.midnightRoyalBlue.withOpacity(0.9),
                    blurRadius: 26,
                  ),
                  Shadow(
                    color: AppColors.luminousGold.withOpacity(0.38),
                    blurRadius: 24,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            nextLine,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: AppColors.telemetryCyan,
              fontSize: 11,
              height: 1.45,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.4,
            ),
          ),
        ],
      ),
    );
  }
}

class _NextPrayerCard extends StatelessWidget {
  const _NextPrayerCard({
    required this.strings,
    required this.next,
    required this.nextName,
  });

  final AppStrings strings;
  final TimelinePrayer? next;
  final String nextName;

  @override
  Widget build(BuildContext context) {
    final detail = next == null
        ? ''
        : next!.key == TimelineKey.jumuah
            ? fill(strings.home.khutbahAt, {'time': next!.khutbah ?? ''})
            : next!.iqamah != null && next!.iqamah != next!.time
                ? fill(strings.home.iqamahAt, {'time': next!.iqamah!})
                : '';

    return GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Row(
            children: [
              const PulseDot(),
              const SizedBox(width: 6),
              Text(
                strings.home.live.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.telemetryCyan,
                  fontSize: 10,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '${strings.home.nextPrayer}: $nextName',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 5),
          Text(
            next?.time ?? '—',
            style: const TextStyle(
              fontFamily: AppFonts.mono,
              fontSize: 25,
              height: 1.2,
              fontWeight: FontWeight.w700,
              color: AppColors.luminousGold,
            ),
          ),
          if (detail.isNotEmpty) ...[
            const SizedBox(height: 3),
            Text(
              detail,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.warmSand.withOpacity(0.88),
                  ),
            ),
          ],
        ],
      ),
    );
  }
}

class _SunriseCard extends StatelessWidget {
  const _SunriseCard({required this.strings, required this.time});

  final AppStrings strings;
  final String time;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const SiteIcon('wb_twilight', size: 23),
          const SizedBox(height: 8),
          Text(
            '${strings.home.sunrise}: $time',
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const SizedBox(height: 4),
          Text(
            strings.home.sunriseNote,
            textAlign: TextAlign.right,
            style: Theme.of(context).textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}

class _PrayerTiles extends StatelessWidget {
  const _PrayerTiles({
    required this.today,
    required this.todayKey,
    required this.next,
    required this.remaining,
    required this.nowUtc,
    required this.strings,
    required this.locale,
    required this.onNavigate,
  });

  final ResolvedPrayerDay today;
  final String todayKey;
  final TimelinePrayer? next;
  final int remaining;
  final DateTime nowUtc;
  final AppStrings strings;
  final String locale;
  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final compact = formatDurationCompact(remaining, locale);
    final isNextToday = next != null && next!.dateKey == todayKey;
    final tiles = <_PrayerTileData>[
      for (final key in PrayerKey.values)
        if (key != PrayerKey.sunrise)
          _PrayerTileData(
            label: key.label,
            time: today.byKey[key]!.adhan,
            detail: fill(strings.home.iqamahAt, {
              'time': today.byKey[key]!.iqamah ?? '',
            }),
            active: isNextToday && next!.key.name == key.name,
            passed: PrayerService.hasPassed(
              todayKey,
              today.byKey[key]!.adhan,
              nowUtc,
            ),
          ),
      _PrayerTileData(
        label: strings.home.fridayPrayer,
        time: today.jumuah.iqamah,
        detail: fill(strings.home.khutbahAt, {'time': today.jumuah.khutbah}),
        accent: true,
        active: isNextToday && next!.key == TimelineKey.jumuah,
        passed: todayKey == PrayerService.todayKey(nowUtc) &&
            PrayerService.hasPassed(
              todayKey,
              today.jumuah.iqamah,
              nowUtc,
            ),
        fullWidthOnPhone: true,
      ),
    ];

    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final columns = width >= 1080
            ? 7
            : width >= 720
                ? 4
                : 2;
        const gap = 8.0;
        final tileWidth = (width - gap * (columns - 1)) / columns;
        return Wrap(
          spacing: gap,
          runSpacing: gap,
          children: [
            for (final tile in tiles)
              SizedBox(
                width:
                    tile.fullWidthOnPhone && columns == 2 ? width : tileWidth,
                child: GlassPanel(
                  padding: const EdgeInsets.all(12),
                  radius: 14,
                  borderColor: tile.active
                      ? AppColors.antiqueGold
                      : AppColors.antiqueGold.withOpacity(0.3),
                  backgroundColor: tile.active
                      ? AppColors.antiqueGold.withOpacity(0.17)
                      : AppColors.midnightRoyalBlue.withOpacity(0.52),
                  onTap: () => onNavigate(AppDestination.prayer),
                  child: Opacity(
                    opacity: tile.passed && !tile.active ? 0.62 : 1,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          tile.label.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: tile.accent
                                ? AppColors.antiqueGold
                                : tile.active
                                    ? AppColors.luminousGold
                                    : AppColors.warmSand,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.65,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          tile.time,
                          style: const TextStyle(
                            fontFamily: AppFonts.mono,
                            fontSize: 20,
                            height: 1.2,
                            fontWeight: FontWeight.w600,
                            color: AppColors.ivoryWhite,
                          ),
                        ),
                        const SizedBox(height: 3),
                        Text(
                          tile.active && isNextToday
                              ? '$compact ${strings.home.remainingSuffix} • ${tile.detail}'
                              : tile.detail,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: tile.active && isNextToday
                                ? AppColors.telemetryCyan
                                : AppColors.warmSand.withOpacity(0.8),
                            fontSize: 10,
                            height: 1.35,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }
}

class _PrayerTileData {
  const _PrayerTileData({
    required this.label,
    required this.time,
    required this.detail,
    required this.active,
    required this.passed,
    this.accent = false,
    this.fullWidthOnPhone = false,
  });

  final String label;
  final String time;
  final String detail;
  final bool active;
  final bool passed;
  final bool accent;
  final bool fullWidthOnPhone;
}

class _QuranAndSupport extends StatelessWidget {
  const _QuranAndSupport({
    required this.strings,
    required this.surahs,
    required this.onNavigate,
    required this.onOpenSurah,
  });

  final AppStrings strings;
  final Future<List<QuranSurah>> surahs;
  final ValueChanged<AppDestination> onNavigate;
  final ValueChanged<String> onOpenSurah;

  @override
  Widget build(BuildContext context) {
    final quranCard = GlassPanel(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.home.quranEyebrow.toUpperCase(),
            style: const TextStyle(
              color: AppColors.antiqueGold,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            strings.quran.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          Text(
            strings.home.quranCredit,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          FutureBuilder<List<QuranSurah>>(
            future: surahs,
            builder: (context, snapshot) {
              final all = snapshot.data ?? const <QuranSurah>[];
              final selected = all
                  .where((surah) => !surah.isSingleAyah)
                  .take(6)
                  .toList(growable: false);
              if (snapshot.connectionState != ConnectionState.done &&
                  selected.isEmpty) {
                return const SizedBox(
                  height: 34,
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: SizedBox(
                      width: 120,
                      child: LinearProgressIndicator(minHeight: 2),
                    ),
                  ),
                );
              }
              return Wrap(
                spacing: 8,
                runSpacing: 8,
                children: [
                  for (final surah in selected)
                    _SurahPill(
                      label: '${surah.name(strings.locale)} '
                          '(${surah.displayNumber})',
                      onTap: () => onOpenSurah(surah.slug),
                    ),
                ],
              );
            },
          ),
        ],
      ),
    );

    final supportCard = GlassPanel(
      padding: const EdgeInsets.all(22),
      borderColor: AppColors.antiqueGold.withOpacity(0.48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.home.supportEyebrow.toUpperCase(),
            style: const TextStyle(
              color: AppColors.antiqueGold,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            strings.support.title,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 6),
          Text(
            strings.home.supportText,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 18),
          ElevatedButton.icon(
            onPressed: () => onNavigate(AppDestination.support),
            icon: const Icon(Icons.volunteer_activism_outlined, size: 18),
            label: Text(strings.common.donate),
          ),
        ],
      ),
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth >= 800) {
          return IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Expanded(flex: 7, child: quranCard),
                const SizedBox(width: 16),
                Expanded(flex: 5, child: supportCard),
              ],
            ),
          );
        }
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            quranCard,
            const SizedBox(height: 16),
            supportCard,
          ],
        );
      },
    );
  }
}

class _SurahPill extends StatelessWidget {
  const _SurahPill({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.midnightRoyalBlue.withOpacity(0.55),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        hoverColor: AppColors.antiqueGold.withOpacity(0.1),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.antiqueGold.withOpacity(0.4),
            ),
          ),
          child: Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: AppColors.ivoryWhite,
            ),
          ),
        ),
      ),
    );
  }
}

class _NewsSection extends StatelessWidget {
  const _NewsSection({
    required this.strings,
    required this.locale,
    required this.onNavigate,
  });

  final AppStrings strings;
  final String locale;
  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final announcements = SiteContent.activeAnnouncements().take(3).toList();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          title: strings.home.newsTitle,
          description: strings.home.newsSubtitle,
          actions: [
            TextButton(
              onPressed: () => onNavigate(AppDestination.news),
              child: Text(strings.home.allNews),
            ),
            TextButton(
              onPressed: () => onNavigate(AppDestination.activities),
              child: Text(strings.home.showAllPrograms),
            ),
          ],
        ),
        if (announcements.isNotEmpty) ...[
          const SizedBox(height: 16),
          AdaptiveGrid(
            phoneColumns: 1,
            tabletColumns: 2,
            desktopColumns: 3,
            children: [
              for (final announcement in announcements)
                _NewsCard(
                  announcement: announcement,
                  strings: strings,
                  locale: locale,
                  onTap: () => onNavigate(AppDestination.news),
                ),
            ],
          ),
        ] else ...[
          const SizedBox(height: 12),
          GlassPanel(
            child: Text(
              strings.announcements.empty,
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
        ],
      ],
    );
  }
}

class _NewsCard extends StatelessWidget {
  const _NewsCard({
    required this.announcement,
    required this.strings,
    required this.locale,
    required this.onTap,
  });

  final Announcement announcement;
  final AppStrings strings;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final dateText = announcement.startsAt == null
        ? null
        : formatShortDate(dateKeyOf(announcement.startsAt!), locale);
    return GlassPanel(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 8,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              LabelChip(label: strings.categoryLabel(announcement.category)),
              if (announcement.pinned)
                LabelChip(
                  label: strings.home.pinned,
                  icon: Icons.push_pin,
                  accent: true,
                ),
              if (dateText != null)
                Text(
                  dateText,
                  style: const TextStyle(
                    fontFamily: AppFonts.mono,
                    color: AppColors.warmSand,
                    fontSize: 10.5,
                  ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            announcement.title(locale),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            excerpt(announcement.body(locale), 165),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              Text(
                strings.home.readAnnouncement,
                style: const TextStyle(
                  color: AppColors.luminousGold,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward,
                size: 15,
                color: AppColors.luminousGold,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ServicesSection extends StatelessWidget {
  const _ServicesSection({
    required this.strings,
    required this.locale,
    required this.onNavigate,
  });

  final AppStrings strings;
  final String locale;
  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final services = SiteContent.services.take(3).toList(growable: false);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          children: [
            Expanded(
              child: Text(
                strings.home.servicesEyebrow.toUpperCase(),
                style: const TextStyle(
                  color: AppColors.antiqueGold,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 1.1,
                ),
              ),
            ),
            const SizedBox(width: 12),
            const Expanded(flex: 2, child: GoldHairline()),
            const SizedBox(width: 12),
            TextButton(
              onPressed: () => onNavigate(AppDestination.activities),
              child: Text(strings.home.showAllPrograms),
            ),
          ],
        ),
        const SizedBox(height: 8),
        AdaptiveGrid(
          phoneColumns: 1,
          tabletColumns: 2,
          desktopColumns: 3,
          children: [
            for (final service in services)
              _ServiceCard(
                service: service,
                strings: strings,
                locale: locale,
                onTap: () => onNavigate(AppDestination.activities),
              ),
          ],
        ),
      ],
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.service,
    required this.strings,
    required this.locale,
    required this.onTap,
  });

  final ServiceProgram service;
  final AppStrings strings;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      onTap: onTap,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.antiqueGold.withOpacity(0.09),
              border: Border.all(
                color: AppColors.antiqueGold.withOpacity(0.35),
              ),
            ),
            child: Center(
              child: SiteIcon(service.icon, size: 23),
            ),
          ),
          const SizedBox(height: 13),
          Text(
            service.title(locale),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 7),
          Text(
            excerpt(service.description(locale), 150),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 9),
          Text(
            service.schedule(locale),
            style: const TextStyle(
              color: AppColors.antiqueGold,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Text(
                strings.common.readMore,
                style: const TextStyle(
                  color: AppColors.luminousGold,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              const SizedBox(width: 4),
              const Icon(
                Icons.arrow_forward,
                size: 15,
                color: AppColors.luminousGold,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
