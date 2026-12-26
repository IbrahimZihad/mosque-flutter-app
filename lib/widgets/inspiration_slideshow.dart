import 'dart:async';

import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_theme.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../models/content.dart';
import 'glass_panel.dart';
import 'site_icon.dart';

class InspirationSlideshow extends StatefulWidget {
  const InspirationSlideshow({
    super.key,
    required this.strings,
    required this.locale,
  });

  final AppStrings strings;
  final String locale;

  @override
  State<InspirationSlideshow> createState() => _InspirationSlideshowState();
}

class _InspirationSlideshowState extends State<InspirationSlideshow> {
  static const _rotation = Duration(seconds: 60);

  Timer? _timer;
  int _active = 0;
  bool _playing = true;

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (TickerMode.of(context) && _playing) {
      _startTimer();
    } else {
      _timer?.cancel();
      _timer = null;
    }
  }

  void _startTimer() {
    _timer?.cancel();
    if (!_playing) return;
    _timer = Timer.periodic(_rotation, (_) {
      if (!mounted) return;
      setState(() {
        _active = (_active + 1) % SiteContent.inspiration.length;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _toggle() {
    setState(() => _playing = !_playing);
    if (_playing) {
      _startTimer();
    } else {
      _timer?.cancel();
    }
  }

  void _select(int index) {
    setState(() => _active = index);
    if (_playing) _startTimer();
  }

  String _kindLabel(InspirationKind kind, HomeStrings t) => switch (kind) {
        InspirationKind.ayah => t.ayahLabel,
        InspirationKind.dua => t.duaLabel,
        InspirationKind.darood => t.daroodLabel,
      };

  String _kindIcon(InspirationKind kind) => switch (kind) {
        InspirationKind.ayah => 'menu_book',
        InspirationKind.dua => 'front_hand',
        InspirationKind.darood => 'auto_awesome',
      };

  @override
  Widget build(BuildContext context) {
    const items = SiteContent.inspiration;
    if (items.isEmpty) return const SizedBox.shrink();
    final active = items[_active.clamp(0, items.length - 1)];
    final t = widget.strings.home;

    return GlassPanel(
      padding: const EdgeInsets.fromLTRB(18, 16, 18, 18),
      child: Column(
        children: [
          Row(
            children: [
              Flexible(
                child: Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(999),
                    border: Border.all(
                      color: AppColors.antiqueGold.withOpacity(0.4),
                    ),
                    color: AppColors.midnightRoyalBlue.withOpacity(0.55),
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SiteIcon(
                        _kindIcon(active.kind),
                        size: 14,
                        color: AppColors.antiqueGold,
                      ),
                      const SizedBox(width: 6),
                      Flexible(
                        child: Text(
                          _kindLabel(active.kind, t).toUpperCase(),
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(
                            color: AppColors.antiqueGold,
                            fontSize: 10,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.9,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const Spacer(),
              Text(
                '${_active + 1}/${items.length}',
                style: const TextStyle(
                  fontFamily: AppFonts.mono,
                  fontSize: 11,
                  color: AppColors.warmSand,
                ),
              ),
              const SizedBox(width: 8),
              IconButton(
                onPressed: _toggle,
                tooltip: _playing ? t.pauseSlideshow : t.playSlideshow,
                style: IconButton.styleFrom(
                  minimumSize: const Size(34, 34),
                  padding: EdgeInsets.zero,
                  side: BorderSide(
                    color: AppColors.antiqueGold.withOpacity(0.35),
                  ),
                ),
                icon: Icon(
                  _playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: AppColors.warmSand,
                  size: 18,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 280),
            switchInCurve: Curves.easeOutCubic,
            transitionBuilder: (child, animation) => FadeTransition(
              opacity: animation,
              child: SlideTransition(
                position: Tween<Offset>(
                  begin: const Offset(0, 0.04),
                  end: Offset.zero,
                ).animate(animation),
                child: child,
              ),
            ),
            child: Column(
              key: ValueKey(active.id),
              children: [
                Text(
                  active.arabic,
                  textAlign: TextAlign.center,
                  textDirection: TextDirection.rtl,
                  style: const TextStyle(
                    fontFamily: AppFonts.arabic,
                    fontSize: 27,
                    height: 1.7,
                    color: AppColors.luminousGold,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  active.text(widget.locale),
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        fontSize: 14,
                        height: 1.6,
                        color: AppColors.ivoryWhite.withOpacity(0.88),
                      ),
                ),
                const SizedBox(height: 7),
                Text(
                  active.reference(widget.locale),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppColors.antiqueGold,
                    fontSize: 11,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Wrap(
            spacing: 4,
            alignment: WrapAlignment.center,
            children: List.generate(items.length, (index) {
              final selected = index == _active;
              return Semantics(
                button: true,
                selected: selected,
                label: t.showSlide
                    .replaceAll('{n}', '${index + 1}')
                    .replaceAll('{total}', '${items.length}'),
                child: GestureDetector(
                  onTap: () => _select(index),
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 160),
                    margin: const EdgeInsets.symmetric(vertical: 4),
                    width: selected ? 22 : 8,
                    height: 7,
                    decoration: BoxDecoration(
                      color: selected
                          ? AppColors.luminousGold
                          : AppColors.antiqueGold.withOpacity(0.32),
                      borderRadius: BorderRadius.circular(99),
                    ),
                  ),
                ),
              );
            }),
          ),
        ],
      ),
    );
  }
}
