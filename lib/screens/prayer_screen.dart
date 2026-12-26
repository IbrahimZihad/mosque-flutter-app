import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:share_plus/share_plus.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../data/prayer_service.dart';
import '../l10n/app_strings.dart';
import '../models/prayer.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';
import '../widgets/pill_tabs.dart';
import '../widgets/pulse_dot.dart';
import '../widgets/site_icon.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  Timer? _ticker;
  DateTime _nowUtc = PrayerService.nowUtc();
  late String _todayKey;
  late ResolvedPrayerDay _today;
  late List<TimelinePrayer> _timeline;
  int _tab = 0;
  late String _monthKey;

  @override
  void initState() {
    super.initState();
    _todayKey = PrayerService.todayKey(_nowUtc);
    _today = PrayerService.resolveDay(_todayKey);
    _timeline = PrayerService.timeline(_todayKey, 8);
    _monthKey = _todayKey.substring(0, 7);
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

  String get _monthStart => '$_monthKey-01';

  void _changeMonth(int delta) {
    setState(() {
      _monthKey = addMonthsToKey(_monthStart, delta).substring(0, 7);
    });
  }

  Future<void> _shareMonth(AppStrings strings) async {
    final month = PrayerService.month(_monthKey);
    final rows = <List<String>>[
      [
        strings.prayer.dateCol,
        'Fajr',
        strings.prayer.sunriseLabel,
        'Dhuhr',
        'Asr',
        'Maghrib',
        'Isha',
        strings.prayer.jumuahShort,
      ],
      for (final day in month)
        [
          day.dateKey,
          day.byKey[PrayerKey.fajr]!.adhan,
          day.byKey[PrayerKey.sunrise]!.adhan,
          day.byKey[PrayerKey.dhuhr]!.adhan,
          day.byKey[PrayerKey.asr]!.adhan,
          day.byKey[PrayerKey.maghrib]!.adhan,
          day.byKey[PrayerKey.isha]!.adhan,
          day.isFriday ? day.jumuah.iqamah : '',
        ],
    ];
    final csv = rows
        .map(
          (row) =>
              row.map((value) => '"${value.replaceAll('"', '""')}"').join(','),
        )
        .join('\r\n');
    await Clipboard.setData(ClipboardData(text: csv));
    if (!mounted) return;
    final box = context.findRenderObject() as RenderBox?;
    final origin =
        box == null ? null : box.localToGlobal(Offset.zero) & box.size;
    try {
      await SharePlus.instance.share(
        ShareParams(
          text: csv,
          subject: 'Halmstads Moské – $_monthKey',
          sharePositionOrigin: origin,
        ),
      );
    } catch (_) {
      // Urklippet är redan fyllt och kan klistras in i valfri app.
    }
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(strings.prayer.downloadCopied)),
    );
  }

  Future<void> _toggleReminder(AppStrings strings, bool value) async {
    await AppScope.of(context).setReminderEnabled(value);
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(
          value
              ? strings.prayer.reminderEnabledSnack
              : strings.prayer.reminderDisabledSnack,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final locale = controller.locale;
    final next = PrayerService.nextPrayer(_timeline, _nowUtc);
    final remaining = PrayerService.secondsUntil(next, _nowUtc);
    final week = PrayerService.range(mondayOfWeek(_todayKey), 7);
    final month = PrayerService.month(_monthKey);
    final reminderSoon = controller.reminderEnabled &&
        next != null &&
        remaining > 0 &&
        remaining <= 900;

    return PageEnter(
      child: PageScroll(
        storageKey: 'prayer_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            GlassPanel(
              padding: const EdgeInsets.all(22),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final intro = Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          const PulseDot(),
                          const SizedBox(width: 7),
                          Text(
                            strings.prayer.eyebrow.toUpperCase(),
                            style: const TextStyle(
                              color: AppColors.telemetryCyan,
                              fontSize: 11,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.9,
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        strings.prayer.title,
                        style: Theme.of(context)
                            .textTheme
                            .headlineLarge
                            ?.copyWith(
                              fontSize: constraints.maxWidth < 500 ? 26 : 32,
                            ),
                      ),
                      const SizedBox(height: 7),
                      Text(
                        strings.prayer.allTimesNote,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  );

                  final side = Column(
                    crossAxisAlignment: constraints.maxWidth >= 760
                        ? CrossAxisAlignment.end
                        : CrossAxisAlignment.start,
                    children: [
                      _NextPrayerSummary(
                        strings: strings,
                        next: next,
                        remaining: remaining,
                        locale: locale,
                      ),
                      const SizedBox(height: 12),
                      _ReminderSwitch(
                        strings: strings,
                        enabled: controller.reminderEnabled,
                        onChanged: (value) => _toggleReminder(strings, value),
                      ),
                    ],
                  );

                  if (constraints.maxWidth >= 760) {
                    return Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Expanded(child: intro),
                        const SizedBox(width: 24),
                        side,
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [intro, const SizedBox(height: 18), side],
                  );
                },
              ),
            ),
            if (reminderSoon) ...[
              const SizedBox(height: 12),
              _ReminderBanner(
                message: fill(strings.prayer.reminderBanner, {
                  'prayer': next.key == TimelineKey.jumuah
                      ? strings.prayer.jumuahShort
                      : next.key.label,
                  'time': formatDurationCompact(remaining, locale),
                }),
              ),
            ],
            const SizedBox(height: 18),
            Wrap(
              spacing: 10,
              runSpacing: 10,
              alignment: WrapAlignment.spaceBetween,
              crossAxisAlignment: WrapCrossAlignment.center,
              children: [
                if (_tab == 2)
                  _MonthSwitcher(
                    label: formatMonthTitle(_monthKey, locale),
                    currentMonth: _monthKey == _todayKey.substring(0, 7),
                    strings: strings,
                    onPrev: () => _changeMonth(-1),
                    onNext: () => _changeMonth(1),
                    onCurrent: () => setState(
                      () => _monthKey = _todayKey.substring(0, 7),
                    ),
                  )
                else
                  GlassPanel(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 13,
                      vertical: 9,
                    ),
                    radius: 10,
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SiteIcon(
                          _tab == 1 ? 'date_range' : 'today',
                          size: 17,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          _tab == 1
                              ? '${strings.prayer.weekTitle} · '
                                  '${formatShortDate(week.first.dateKey, locale)}'
                                  ' – '
                                  '${formatShortDate(week.last.dateKey, locale)}'
                              : '${strings.prayer.dayTitle} · '
                                  '${formatShortDate(_todayKey, locale)}',
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  crossAxisAlignment: WrapCrossAlignment.center,
                  children: [
                    PillTabs(
                      labels: [
                        strings.prayer.today,
                        strings.prayer.thisWeek,
                        strings.prayer.monthTable,
                      ],
                      selectedIndex: _tab,
                      onChanged: (index) => setState(() => _tab = index),
                      semanticLabel: strings.prayer.calendarTitle,
                    ),
                    OutlinedButton.icon(
                      onPressed: () => _shareMonth(strings),
                      icon: const Icon(Icons.ios_share, size: 17),
                      label: Text(strings.prayer.downloadSchedule),
                    ),
                  ],
                ),
              ],
            ),
            const SizedBox(height: 14),
            LayoutBuilder(
              builder: (context, constraints) {
                final main = GlassPanel(
                  padding: EdgeInsets.zero,
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(16),
                    child: _tab == 0
                        ? _TodayTable(
                            today: _today,
                            next: next,
                            nowUtc: _nowUtc,
                            strings: strings,
                          )
                        : _ScheduleTable(
                            days: _tab == 1 ? week : month,
                            todayKey: _todayKey,
                            locale: locale,
                            strings: strings,
                          ),
                  ),
                );
                final aside = Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _JumuahCard(strings: strings),
                    const SizedBox(height: 14),
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        const Padding(
                          padding: EdgeInsets.only(top: 1),
                          child: SiteIcon('info',
                              size: 16, color: AppColors.antiqueGold),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            strings.prayer.allTimesNote,
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ),
                      ],
                    ),
                  ],
                );
                if (constraints.maxWidth >= 920) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(flex: 8, child: main),
                      const SizedBox(width: 16),
                      Expanded(flex: 4, child: aside),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [main, const SizedBox(height: 16), aside],
                );
              },
            ),
            AppFooter(onNavigate: widget.onNavigate),
          ],
        ),
      ),
    );
  }
}

class _NextPrayerSummary extends StatelessWidget {
  const _NextPrayerSummary({
    required this.strings,
    required this.next,
    required this.remaining,
    required this.locale,
  });

  final AppStrings strings;
  final TimelinePrayer? next;
  final int remaining;
  final String locale;

  @override
  Widget build(BuildContext context) {
    final name = next == null
        ? 'Fajr'
        : next!.key == TimelineKey.jumuah
            ? strings.prayer.jumuahShort
            : next!.key.label;
    final text = next == null
        ? strings.prayer.nextIsNoIqamah.replaceAll('{prayer}', name).replaceAll(
              '{time}',
              '—',
            )
        : next!.key == TimelineKey.jumuah
            ? strings.prayer.nextIsNoIqamah
                .replaceAll('{prayer}', name)
                .replaceAll('{time}', next!.time)
            : next!.iqamah != null
                ? strings.prayer.nextIs
                    .replaceAll('{prayer}', name)
                    .replaceAll('{time}', next!.time)
                    .replaceAll('{iqamah}', next!.iqamah!)
                : strings.prayer.nextIsNoIqamah
                    .replaceAll('{prayer}', name)
                    .replaceAll('{time}', next!.time);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.darkSlateBlue.withOpacity(0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.antiqueGold.withOpacity(0.3)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            text,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.ivoryWhite,
                ),
          ),
          const SizedBox(height: 4),
          Row(
            children: [
              const SiteIcon('notifications_active',
                  size: 14, color: AppColors.telemetryCyan),
              const SizedBox(width: 5),
              Text(
                '${strings.prayer.timeLeft}: '
                '${formatDurationFromSeconds(remaining)}',
                style: const TextStyle(
                  fontFamily: AppFonts.mono,
                  fontSize: 12,
                  color: AppColors.telemetryCyan,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _ReminderSwitch extends StatelessWidget {
  const _ReminderSwitch({
    required this.strings,
    required this.enabled,
    required this.onChanged,
  });

  final AppStrings strings;
  final bool enabled;
  final ValueChanged<bool> onChanged;

  @override
  Widget build(BuildContext context) {
    return Container(
      constraints: const BoxConstraints(maxWidth: 350),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
      decoration: BoxDecoration(
        color: AppColors.darkSlateBlue.withOpacity(0.55),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.antiqueGold.withOpacity(0.28)),
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.prayer.reminder,
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ivoryWhite,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  strings.prayer.reminderNote,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        fontSize: 10.5,
                      ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Switch(value: enabled, onChanged: onChanged),
        ],
      ),
    );
  }
}

class _ReminderBanner extends StatelessWidget {
  const _ReminderBanner({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
      decoration: BoxDecoration(
        color: AppColors.antiqueGold.withOpacity(0.13),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.antiqueGold.withOpacity(0.55)),
      ),
      child: Row(
        children: [
          const SiteIcon('notifications_active', size: 19),
          const SizedBox(width: 10),
          Expanded(
            child: Text(
              message,
              style: const TextStyle(
                color: AppColors.luminousGold,
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthSwitcher extends StatelessWidget {
  const _MonthSwitcher({
    required this.label,
    required this.currentMonth,
    required this.strings,
    required this.onPrev,
    required this.onNext,
    required this.onCurrent,
  });

  final String label;
  final bool currentMonth;
  final AppStrings strings;
  final VoidCallback onPrev;
  final VoidCallback onNext;
  final VoidCallback onCurrent;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 4),
      radius: 10,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            onPressed: onPrev,
            tooltip: strings.prayer.prevMonth,
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.chevron_left, size: 19),
          ),
          Text(
            label,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          IconButton(
            onPressed: onNext,
            tooltip: strings.prayer.nextMonth,
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.chevron_right, size: 19),
          ),
          if (!currentMonth)
            TextButton(
              onPressed: onCurrent,
              child: Text(strings.prayer.currentMonth),
            ),
        ],
      ),
    );
  }
}

class _TodayTable extends StatelessWidget {
  const _TodayTable({
    required this.today,
    required this.next,
    required this.nowUtc,
    required this.strings,
  });

  final ResolvedPrayerDay today;
  final TimelinePrayer? next;
  final DateTime nowUtc;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Container(
          color: AppColors.richNavy.withOpacity(0.55),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Row(
            children: [
              _HeaderCell(strings.prayer.prayerCol, flex: 4),
              _HeaderCell(strings.prayer.adhanCol, flex: 3),
              _HeaderCell(strings.prayer.iqamahCol, flex: 3),
              _HeaderCell(strings.prayer.statusCol, flex: 4),
            ],
          ),
        ),
        for (final slot in today.slots)
          _TodayRow(
            slot: slot,
            isNext: next != null &&
                next!.dateKey == today.dateKey &&
                next!.key.name == slot.key.name,
            passed: slot.key != PrayerKey.sunrise &&
                PrayerService.hasPassed(today.dateKey, slot.adhan, nowUtc),
            strings: strings,
          ),
        if (today.notes != null)
          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              '${strings.prayer.notes}: ${today.notes}',
              style: Theme.of(context).textTheme.bodyMedium,
            ),
          ),
      ],
    );
  }
}

class _TodayRow extends StatelessWidget {
  const _TodayRow({
    required this.slot,
    required this.isNext,
    required this.passed,
    required this.strings,
  });

  final PrayerSlot slot;
  final bool isNext;
  final bool passed;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final status = slot.key == PrayerKey.sunrise
        ? strings.prayer.notCongregation
        : isNext
            ? slot.offset != null
                ? '${strings.prayer.nextPrayerStatus} · '
                    '${strings.prayer.offsetMinutes.replaceAll('{n}', '${slot.offset}')}'
                : strings.prayer.nextPrayerStatus
            : passed
                ? strings.prayer.passedStatus
                : slot.offset != null
                    ? strings.prayer.offsetMinutes
                        .replaceAll('{n}', '${slot.offset}')
                    : '';

    return Container(
      decoration: BoxDecoration(
        color: isNext ? AppColors.antiqueGold.withOpacity(0.16) : null,
        border: Border(
          top: BorderSide(color: AppColors.antiqueGold.withOpacity(0.14)),
        ),
      ),
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
      child: Row(
        children: [
          Expanded(
            flex: 4,
            child: Text(
              slot.key == PrayerKey.sunrise
                  ? '${strings.home.sunrise} (${strings.home.shuruq})'
                  : slot.key.label,
              style: TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w600,
                color: isNext ? AppColors.luminousGold : AppColors.ivoryWhite,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              slot.adhan,
              style: const TextStyle(
                fontFamily: AppFonts.mono,
                fontSize: 13,
                color: AppColors.ivoryWhite,
              ),
            ),
          ),
          Expanded(
            flex: 3,
            child: Text(
              slot.iqamah ?? '—',
              style: const TextStyle(
                fontFamily: AppFonts.mono,
                fontSize: 13,
                color: AppColors.telemetryCyan,
              ),
            ),
          ),
          Expanded(
            flex: 4,
            child: Text(
              status,
              style: TextStyle(
                fontSize: 11,
                height: 1.35,
                fontWeight: isNext ? FontWeight.w600 : FontWeight.w400,
                color: isNext
                    ? AppColors.telemetryCyan
                    : AppColors.warmSand.withOpacity(0.8),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _ScheduleTable extends StatefulWidget {
  const _ScheduleTable({
    required this.days,
    required this.todayKey,
    required this.locale,
    required this.strings,
  });

  final List<ResolvedPrayerDay> days;
  final String todayKey;
  final String locale;
  final AppStrings strings;

  @override
  State<_ScheduleTable> createState() => _ScheduleTableState();
}

class _ScheduleTableState extends State<_ScheduleTable> {
  final ScrollController _controller = ScrollController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = math.max(760.0, constraints.maxWidth);
        return Scrollbar(
          controller: _controller,
          child: SingleChildScrollView(
            controller: _controller,
            scrollDirection: Axis.horizontal,
            child: SizedBox(
              width: width,
              child: Table(
                defaultVerticalAlignment: TableCellVerticalAlignment.middle,
                columnWidths: const {
                  0: FlexColumnWidth(2.2),
                  1: FlexColumnWidth(1),
                  2: FlexColumnWidth(1),
                  3: FlexColumnWidth(1),
                  4: FlexColumnWidth(1),
                  5: FlexColumnWidth(1),
                  6: FlexColumnWidth(1),
                  7: FlexColumnWidth(1.15),
                },
                children: [
                  TableRow(
                    decoration: BoxDecoration(
                      color: AppColors.richNavy.withOpacity(0.6),
                    ),
                    children: [
                      _HeaderCell(widget.strings.prayer.dateCol, left: true),
                      const _HeaderCell('Fajr'),
                      _HeaderCell(widget.strings.prayer.sunriseLabel),
                      const _HeaderCell('Dhuhr'),
                      const _HeaderCell('Asr'),
                      const _HeaderCell('Maghrib'),
                      const _HeaderCell('Isha'),
                      _HeaderCell(
                        widget.strings.prayer.jumuahShort,
                        color: AppColors.antiqueGold,
                      ),
                    ],
                  ),
                  for (final day in widget.days)
                    _ScheduleRow(
                      day: day,
                      todayKey: widget.todayKey,
                      locale: widget.locale,
                      strings: widget.strings,
                    ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}

class _ScheduleRow extends TableRow {
  _ScheduleRow({
    required ResolvedPrayerDay day,
    required String todayKey,
    required String locale,
    required AppStrings strings,
  }) : super(
          decoration: BoxDecoration(
            color: day.dateKey == todayKey
                ? AppColors.antiqueGold.withOpacity(0.13)
                : null,
            border: Border(
              top: BorderSide(color: AppColors.antiqueGold.withOpacity(0.12)),
            ),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Wrap(
                spacing: 6,
                runSpacing: 4,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  Text(
                    '${formatWeekday(day.dateKey, locale)} '
                    '${formatShortDate(day.dateKey, locale)}',
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: day.dateKey == todayKey
                          ? AppColors.luminousGold
                          : AppColors.ivoryWhite,
                    ),
                  ),
                  if (day.dateKey == todayKey)
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 5,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(99),
                        border: Border.all(
                          color: AppColors.antiqueGold.withOpacity(0.5),
                        ),
                      ),
                      child: Text(
                        strings.prayer.todayLabel,
                        style: const TextStyle(
                          color: AppColors.luminousGold,
                          fontSize: 8.5,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            _BodyTime(day.byKey[PrayerKey.fajr]!.adhan),
            _BodyTime(day.byKey[PrayerKey.sunrise]!.adhan),
            _BodyTime(day.byKey[PrayerKey.dhuhr]!.adhan),
            _BodyTime(day.byKey[PrayerKey.asr]!.adhan),
            _BodyTime(day.byKey[PrayerKey.maghrib]!.adhan),
            _BodyTime(day.byKey[PrayerKey.isha]!.adhan),
            _BodyTime(
              day.isFriday ? day.jumuah.iqamah : '—',
              color: AppColors.luminousGold,
            ),
          ],
        );
}

class _HeaderCell extends StatelessWidget {
  const _HeaderCell(
    this.label, {
    this.flex,
    this.left = false,
    this.color = AppColors.warmSand,
  });

  final String label;
  final int? flex;
  final bool left;
  final Color color;

  @override
  Widget build(BuildContext context) {
    final child = Padding(
      padding: EdgeInsets.only(left: left ? 16 : 0, right: left ? 12 : 8),
      child: Text(
        label.toUpperCase(),
        textAlign: left ? TextAlign.left : TextAlign.center,
        style: TextStyle(
          color: color,
          fontSize: 9.5,
          height: 1.3,
          fontWeight: FontWeight.w700,
          letterSpacing: 0.5,
        ),
      ),
    );
    if (flex != null) return Expanded(flex: flex!, child: child);
    return child;
  }
}

class _BodyTime extends StatelessWidget {
  const _BodyTime(this.value, {this.color = AppColors.warmSand});

  final String value;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 11),
      child: Text(
        value,
        textAlign: TextAlign.center,
        style: TextStyle(
          fontFamily: AppFonts.mono,
          fontSize: 11.5,
          color: color,
        ),
      ),
    );
  }
}

class _JumuahCard extends StatelessWidget {
  const _JumuahCard({required this.strings});

  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      borderColor: AppColors.antiqueGold.withOpacity(0.52),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  strings.prayer.fridayEyebrow.toUpperCase(),
                  style: const TextStyle(
                    color: AppColors.antiqueGold,
                    fontSize: 10,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 0.9,
                  ),
                ),
              ),
              const SiteIcon('mosque', size: 22),
            ],
          ),
          const SizedBox(height: 5),
          Text(
            strings.prayer.fridayTitle,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(13),
            decoration: BoxDecoration(
              color: AppColors.midnightRoyalBlue.withOpacity(0.58),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(
                color: AppColors.antiqueGold.withOpacity(0.3),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.prayer.khutbah.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.warmSand,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.6,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        PrayerService.settings.khutbahTime,
                        style: const TextStyle(
                          fontFamily: AppFonts.mono,
                          color: AppColors.ivoryWhite,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        strings.prayer.jumuahIqamah.toUpperCase(),
                        style: const TextStyle(
                          color: AppColors.luminousGold,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 0.5,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        PrayerService.settings.jumuahTime,
                        style: const TextStyle(
                          fontFamily: AppFonts.mono,
                          color: AppColors.luminousGold,
                          fontSize: 19,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Text(
            strings.prayer.jumuahNote,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
        ],
      ),
    );
  }
}
