import 'dart:async';

import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/app_theme.dart';
import '../data/quran_repository.dart';
import '../l10n/app_strings.dart';
import '../models/quran.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';

class QuranScreen extends StatefulWidget {
  const QuranScreen({
    super.key,
    required this.selectedSlug,
    required this.onSurahChanged,
    required this.onNavigate,
  });

  final String selectedSlug;
  final ValueChanged<String> onSurahChanged;
  final ValueChanged<AppDestination> onNavigate;

  @override
  State<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends State<QuranScreen> {
  late final Future<List<QuranSurah>> _surahs = QuranRepository.load();
  final GlobalKey<QuranAudioPlayerState> _audioKey =
      GlobalKey<QuranAudioPlayerState>();
  final List<GlobalKey> _verseKeys = [];
  int _activeIndex = 0;
  bool _playing = false;

  static const _arabicSizes = [24.0, 29.0, 35.0];
  static const _textSizes = [14.0, 16.0, 18.0];

  @override
  void didUpdateWidget(covariant QuranScreen oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedSlug != oldWidget.selectedSlug) {
      _activeIndex = 0;
      _playing = false;
      _verseKeys.clear();
    }
  }

  void _selectSurah(String slug) {
    if (slug == widget.selectedSlug) return;
    _audioKey.currentState?.stop();
    widget.onSurahChanged(slug);
  }

  void _onActiveIndex(int index) {
    setState(() => _activeIndex = index);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      final context =
          index < _verseKeys.length ? _verseKeys[index].currentContext : null;
      if (context != null) {
        Scrollable.ensureVisible(
          context,
          alignment: 0.38,
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
        );
      }
    });
  }

  List<GlobalKey> _keysFor(int count) {
    while (_verseKeys.length < count) {
      _verseKeys.add(GlobalKey());
    }
    return _verseKeys;
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final locale = controller.locale;

    return FutureBuilder<List<QuranSurah>>(
      future: _surahs,
      builder: (context, snapshot) {
        if (snapshot.hasError) {
          return PageScroll(
            storageKey: 'quran_scroll',
            child: Column(
              children: [
                PageIntro(
                  eyebrow: strings.quran.eyebrow,
                  title: strings.quran.title,
                  description: strings.error.generic,
                ),
                AppFooter(onNavigate: widget.onNavigate),
              ],
            ),
          );
        }
        if (!snapshot.hasData) {
          return const Center(
            child: CircularProgressIndicator(),
          );
        }
        final surahs = snapshot.data!;
        final selected = surahs.firstWhere(
          (surah) => surah.slug == widget.selectedSlug,
          orElse: () => surahs.first,
        );
        final keys = _keysFor(selected.ayahs.length);

        return PageEnter(
          child: PageScroll(
            storageKey: 'quran_scroll_${selected.slug}',
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                PageIntro(
                  eyebrow: strings.quran.eyebrow,
                  title: strings.quran.title,
                  description: strings.quran.subtitle,
                  compact: true,
                ),
                const SizedBox(height: 22),
                LayoutBuilder(
                  builder: (context, constraints) {
                    final sidebar = _SurahSidebar(
                      surahs: surahs,
                      selected: selected,
                      locale: locale,
                      strings: strings,
                      onSelected: _selectSurah,
                    );
                    final reader = _QuranReader(
                      surah: selected,
                      strings: strings,
                      locale: locale,
                      showTransliteration: controller.transliteration,
                      onTransliterationChanged:
                          controller.setTransliteration,
                      sizeIndex: controller.quranTextScale,
                      onSizeIndexChanged: controller.setQuranTextScale,
                      audioKey: _audioKey,
                      activeIndex: _activeIndex,
                      playing: _playing,
                      verseKeys: keys,
                      onActiveIndex: _onActiveIndex,
                      onPlayingChanged: (value) {
                        if (mounted) setState(() => _playing = value);
                      },
                      onSelectSurah: _selectSurah,
                    );
                    if (constraints.maxWidth >= 960) {
                      return Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Expanded(flex: 4, child: sidebar),
                          const SizedBox(width: 18),
                          Expanded(flex: 8, child: reader),
                        ],
                      );
                    }
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        sidebar,
                        const SizedBox(height: 16),
                        reader,
                      ],
                    );
                  },
                ),
                const SizedBox(height: 22),
                Text(
                  '${strings.quran.credit} ${strings.quran.translationNote}',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmSand.withOpacity(0.7),
                      ),
                ),
                AppFooter(onNavigate: widget.onNavigate),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _SurahSidebar extends StatelessWidget {
  const _SurahSidebar({
    required this.surahs,
    required this.selected,
    required this.locale,
    required this.strings,
    required this.onSelected,
  });

  final List<QuranSurah> surahs;
  final QuranSurah selected;
  final String locale;
  final AppStrings strings;
  final ValueChanged<String> onSelected;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            strings.quran.eyebrow.toUpperCase(),
            style: const TextStyle(
              color: AppColors.antiqueGold,
              fontSize: 10.5,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.9,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            strings.quran.selectedSurahs,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 5),
          Text(
            strings.quran.credit,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          const SizedBox(height: 16),
          LayoutBuilder(
            builder: (context, constraints) {
              final twoColumns = constraints.maxWidth < 520;
              final width = twoColumns
                  ? (constraints.maxWidth - 7) / 2
                  : constraints.maxWidth;
              return Wrap(
                spacing: 7,
                runSpacing: 7,
                children: [
                  for (final surah in surahs)
                    SizedBox(
                      width: width,
                      child: _SurahButton(
                        surah: surah,
                        active: surah.slug == selected.slug,
                        locale: locale,
                        onTap: () => onSelected(surah.slug),
                      ),
                    ),
                ],
              );
            },
          ),
          const SizedBox(height: 16),
          const GoldHairline(),
          const SizedBox(height: 12),
          Text(
            strings.quran.translationNote,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.warmSand.withOpacity(0.7),
                ),
          ),
        ],
      ),
    );
  }
}

class _SurahButton extends StatelessWidget {
  const _SurahButton({
    required this.surah,
    required this.active,
    required this.locale,
    required this.onTap,
  });

  final QuranSurah surah;
  final bool active;
  final String locale;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: active
          ? AppColors.antiqueGold.withOpacity(0.18)
          : AppColors.midnightRoyalBlue.withOpacity(0.45),
      borderRadius: BorderRadius.circular(8),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        hoverColor: AppColors.antiqueGold.withOpacity(0.08),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(
              color: active
                  ? AppColors.antiqueGold
                  : AppColors.antiqueGold.withOpacity(0.24),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '${surah.name(locale)} (${surah.displayNumber})',
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.25,
                        fontWeight: FontWeight.w600,
                        color: active
                            ? AppColors.luminousGold
                            : AppColors.ivoryWhite,
                      ),
                    ),
                    if (surah.isSingleAyah) ...[
                      const SizedBox(height: 2),
                      Text(
                        'Ayat al-Kursi',
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          fontSize: 9,
                          color: AppColors.warmSand.withOpacity(0.7),
                        ),
                      ),
                    ],
                  ],
                ),
              ),
              const SizedBox(width: 4),
              Text(
                surah.nameAr,
                textDirection: TextDirection.rtl,
                style: TextStyle(
                  fontFamily: AppFonts.arabic,
                  fontSize: 15,
                  color: active
                      ? AppColors.luminousGold
                      : AppColors.warmSand.withOpacity(0.8),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _QuranReader extends StatelessWidget {
  const _QuranReader({
    required this.surah,
    required this.strings,
    required this.locale,
    required this.showTransliteration,
    required this.onTransliterationChanged,
    required this.sizeIndex,
    required this.onSizeIndexChanged,
    required this.audioKey,
    required this.activeIndex,
    required this.playing,
    required this.verseKeys,
    required this.onActiveIndex,
    required this.onPlayingChanged,
    required this.onSelectSurah,
  });

  final QuranSurah surah;
  final AppStrings strings;
  final String locale;
  final bool showTransliteration;
  final ValueChanged<bool> onTransliterationChanged;
  final int sizeIndex;
  final ValueChanged<int> onSizeIndexChanged;
  final GlobalKey<QuranAudioPlayerState> audioKey;
  final int activeIndex;
  final bool playing;
  final List<GlobalKey> verseKeys;
  final ValueChanged<int> onActiveIndex;
  final ValueChanged<bool> onPlayingChanged;
  final ValueChanged<String> onSelectSurah;

  @override
  Widget build(BuildContext context) {
    final place = surah.revelationPlace == 'Medinan'
        ? strings.quran.medinan
        : surah.revelationPlace == 'Meccan'
            ? strings.quran.meccan
            : null;
    final title = surah.kind == 'ayah'
        ? 'Ayat al-Kursi (${surah.displayNumber})'
        : 'Surah ${surah.name(locale)} (${surah.displayNumber})';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        GlassPanel(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          title,
                          style: Theme.of(context).textTheme.headlineSmall,
                        ),
                        const SizedBox(height: 5),
                        Text(
                          [
                            surah.translationSv,
                            '${surah.ayahs.length} ${strings.quran.verses}',
                            if (place != null) place,
                            strings.quran.translationCreditShort,
                          ].join(' • '),
                          style: Theme.of(context).textTheme.bodySmall,
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 12),
                  Text(
                    surah.nameAr,
                    textDirection: TextDirection.rtl,
                    style: const TextStyle(
                      fontFamily: AppFonts.arabic,
                      fontSize: 24,
                      color: AppColors.luminousGold,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                crossAxisAlignment: WrapCrossAlignment.center,
                children: [
                  OutlinedButton.icon(
                    onPressed: () =>
                        onTransliterationChanged(!showTransliteration),
                    icon: Icon(
                      showTransliteration
                          ? Icons.check_circle_outline
                          : Icons.circle_outlined,
                      size: 16,
                    ),
                    label: Text(
                      showTransliteration
                          ? strings.quran.transliterationOn
                          : strings.quran.transliterationOff,
                    ),
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(10),
                      border: Border.all(
                        color: AppColors.antiqueGold.withOpacity(0.35),
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        IconButton(
                          onPressed: sizeIndex <= 0
                              ? null
                              : () => onSizeIndexChanged(sizeIndex - 1),
                          tooltip: strings.quran.fontSizeDecrease,
                          visualDensity: VisualDensity.compact,
                          icon: const Text(
                            'A-',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                        Container(
                          width: 1,
                          height: 22,
                          color: AppColors.antiqueGold.withOpacity(0.3),
                        ),
                        IconButton(
                          onPressed: sizeIndex >= 2
                              ? null
                              : () => onSizeIndexChanged(sizeIndex + 1),
                          tooltip: strings.quran.fontSizeIncrease,
                          visualDensity: VisualDensity.compact,
                          icon: const Text(
                            'A+',
                            style: TextStyle(fontWeight: FontWeight.w700),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              QuranAudioPlayer(
                key: audioKey,
                surahSlug: surah.slug,
                ayahs: surah.ayahs,
                strings: strings,
                onActiveIndex: onActiveIndex,
                onPlayingChanged: onPlayingChanged,
              ),
            ],
          ),
        ),
        const SizedBox(height: 14),
        for (var index = 0; index < surah.ayahs.length; index++) ...[
          _AyahCard(
            key: verseKeys.length > index ? verseKeys[index] : null,
            surah: surah,
            ayah: surah.ayahs[index],
            index: index,
            strings: strings,
            locale: locale,
            showTransliteration: showTransliteration,
            arabicSize: _QuranScreenState._arabicSizes[sizeIndex],
            textSize: _QuranScreenState._textSizes[sizeIndex],
            active: index == activeIndex,
            playing: index == activeIndex && playing,
            onPlay: () {
              final ayah = surah.ayahs[index];
              if (ayah.audioUrl == null) return;
              audioKey.currentState?.playOrToggle(index);
            },
          ),
          if (index != surah.ayahs.length - 1) const SizedBox(height: 10),
        ],
      ],
    );
  }
}

class _AyahCard extends StatelessWidget {
  const _AyahCard({
    super.key,
    required this.surah,
    required this.ayah,
    required this.index,
    required this.strings,
    required this.locale,
    required this.showTransliteration,
    required this.arabicSize,
    required this.textSize,
    required this.active,
    required this.playing,
    required this.onPlay,
  });

  final QuranSurah surah;
  final QuranAyah ayah;
  final int index;
  final AppStrings strings;
  final String locale;
  final bool showTransliteration;
  final double arabicSize;
  final double textSize;
  final bool active;
  final bool playing;
  final VoidCallback onPlay;

  @override
  Widget build(BuildContext context) {
    final canListen = ayah.audioUrl != null;
    final number = surah.kind == 'ayah'
        ? surah.displayNumber
        : '${surah.displayNumber}:${ayah.number}';
    return GlassPanel(
      padding: const EdgeInsets.all(18),
      borderColor: active
          ? AppColors.antiqueGold.withOpacity(0.75)
          : AppColors.antiqueGold.withOpacity(0.26),
      backgroundColor: active
          ? AppColors.antiqueGold.withOpacity(0.07)
          : AppColors.midnightRoyalBlue.withOpacity(0.5),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              Text(
                number,
                style: const TextStyle(
                  fontFamily: AppFonts.mono,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  color: AppColors.antiqueGold,
                ),
              ),
              const Spacer(),
              IconButton(
                onPressed: canListen ? onPlay : null,
                tooltip: playing ? strings.quran.pause : strings.quran.listen,
                visualDensity: VisualDensity.compact,
                style: IconButton.styleFrom(
                  minimumSize: const Size(34, 34),
                  padding: EdgeInsets.zero,
                  backgroundColor: AppColors.midnightRoyalBlue.withOpacity(0.6),
                  side: BorderSide(
                    color: AppColors.antiqueGold.withOpacity(0.35),
                  ),
                ),
                icon: Icon(
                  playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: 19,
                  color: canListen
                      ? AppColors.luminousGold
                      : AppColors.warmSand.withOpacity(0.4),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            ayah.arabic,
            textAlign: TextAlign.right,
            textDirection: TextDirection.rtl,
            style: TextStyle(
              fontFamily: AppFonts.arabic,
              fontSize: arabicSize,
              height: 1.8,
              color: AppColors.luminousGold,
            ),
          ),
          if (showTransliteration && ayah.transliteration.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              ayah.transliteration,
              style: TextStyle(
                fontFamily: AppFonts.sans,
                fontSize: textSize - 1,
                height: 1.55,
                color: AppColors.telemetryCyan,
              ),
            ),
          ],
          const SizedBox(height: 9),
          if (locale == 'en' && ayah.translationEn != null) ...[
            Text(
              ayah.translationEn!,
              style: TextStyle(
                fontSize: textSize,
                height: 1.6,
                color: AppColors.ivoryWhite,
              ),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.only(top: 8),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: AppColors.antiqueGold.withOpacity(0.18),
                  ),
                ),
              ),
              child: Text(
                '${strings.quran.translationSv}: ${ayah.translationSv}',
                style: TextStyle(
                  fontSize: textSize - 2,
                  height: 1.55,
                  fontStyle: FontStyle.italic,
                  color: AppColors.warmSand.withOpacity(0.82),
                ),
              ),
            ),
          ] else
            Text(
              ayah.translationSv,
              style: TextStyle(
                fontSize: textSize,
                height: 1.6,
                color: AppColors.ivoryWhite,
              ),
            ),
        ],
      ),
    );
  }
}

class QuranAudioPlayer extends StatefulWidget {
  const QuranAudioPlayer({
    super.key,
    required this.surahSlug,
    required this.ayahs,
    required this.strings,
    required this.onActiveIndex,
    required this.onPlayingChanged,
  });

  final String surahSlug;
  final List<QuranAyah> ayahs;
  final AppStrings strings;
  final ValueChanged<int> onActiveIndex;
  final ValueChanged<bool> onPlayingChanged;

  @override
  State<QuranAudioPlayer> createState() => QuranAudioPlayerState();
}

class QuranAudioPlayerState extends State<QuranAudioPlayer> {
  final AudioPlayer _player = AudioPlayer();
  final List<StreamSubscription<dynamic>> _subscriptions = [];
  int _activeIndex = 0;
  Duration _position = Duration.zero;
  Duration _duration = Duration.zero;
  bool _loading = false;
  bool _error = false;
  bool _completionHandled = false;

  @override
  void initState() {
    super.initState();
    _subscriptions.add(
      _player.playerStateStream.listen((state) {
        widget.onPlayingChanged(state.playing);
        if (state.processingState == ProcessingState.completed) {
          _handleCompleted();
        }
      }),
    );
    _subscriptions.add(
      _player.positionStream.listen((position) {
        if (!mounted) return;
        setState(() => _position = position);
      }),
    );
    _subscriptions.add(
      _player.durationStream.listen((duration) {
        if (!mounted) return;
        setState(() => _duration = duration ?? Duration.zero);
      }),
    );
  }

  @override
  void didUpdateWidget(covariant QuranAudioPlayer oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.surahSlug != oldWidget.surahSlug) {
      stop();
    }
  }

  Future<void> playOrToggle(int index) async {
    if (index < 0 || index >= widget.ayahs.length) return;
    final ayah = widget.ayahs[index];
    final url = ayah.audioUrl;
    if (url == null) return;

    if (index == _activeIndex &&
        _player.audioSource != null &&
        !_error) {
      if (_player.playing) {
        await _player.pause();
      } else {
        if (_player.processingState == ProcessingState.completed) {
          await _player.seek(Duration.zero);
        }
        await _player.play();
      }
      return;
    }

    setState(() {
      _activeIndex = index;
      _loading = true;
      _error = false;
      _position = Duration.zero;
      _duration = Duration.zero;
      _completionHandled = false;
    });
    widget.onActiveIndex(index);
    try {
      await _player.setUrl(url);
      if (!mounted) return;
      await _player.play();
    } catch (_) {
      if (!mounted) return;
      setState(() {
        _error = true;
        _loading = false;
      });
    } finally {
      if (mounted) {
        setState(() => _loading = false);
      }
    }
  }

  Future<void> stop() async {
    try {
      await _player.stop();
    } catch (_) {
      // Spelaren kan redan vara avslutad.
    }
    if (!mounted) return;
    setState(() {
      _activeIndex = 0;
      _position = Duration.zero;
      _duration = Duration.zero;
      _loading = false;
      _error = false;
      _completionHandled = false;
    });
    widget.onPlayingChanged(false);
  }

  void _handleCompleted() {
    if (_completionHandled) return;
    _completionHandled = true;
    final next = _activeIndex + 1;
    if (next < widget.ayahs.length && widget.ayahs[next].audioUrl != null) {
      Future<void>.microtask(() => playOrToggle(next));
    } else {
      widget.onPlayingChanged(false);
    }
  }

  @override
  void dispose() {
    for (final subscription in _subscriptions) {
      subscription.cancel();
    }
    _player.dispose();
    super.dispose();
  }

  String _mmss(Duration value) {
    final total = value.inSeconds;
    final minutes = total ~/ 60;
    final seconds = total % 60;
    return '${minutes.toString().padLeft(2, '0')}:'
        '${seconds.toString().padLeft(2, '0')}';
  }

  @override
  Widget build(BuildContext context) {
    final active = widget.ayahs.isEmpty
        ? null
        : widget.ayahs[_activeIndex.clamp(0, widget.ayahs.length - 1)];
    final canPlay = active?.audioUrl != null;
    final durationMs = _duration.inMilliseconds;
    final positionMs = _position.inMilliseconds.clamp(
      0,
      durationMs <= 0 ? 1 : durationMs,
    );
    final progress = durationMs > 0 ? positionMs / durationMs : 0.0;

    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: AppColors.midnightRoyalBlue.withOpacity(0.56),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.antiqueGold.withOpacity(0.28)),
      ),
      child: Column(
        children: [
          Row(
            children: [
              IconButton.filled(
                onPressed: canPlay && !_loading
                    ? () => playOrToggle(_activeIndex)
                    : null,
                tooltip: _player.playing
                    ? widget.strings.quran.pause
                    : widget.strings.quran.play,
                style: IconButton.styleFrom(
                  backgroundColor: AppColors.antiqueGold,
                  foregroundColor: AppColors.midnightRoyalBlue,
                  disabledBackgroundColor:
                      AppColors.antiqueGold.withOpacity(0.3),
                  minimumSize: const Size(42, 42),
                ),
                icon: _loading
                    ? const SizedBox(
                        width: 18,
                        height: 18,
                        child: CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.midnightRoyalBlue,
                        ),
                      )
                    : Icon(
                        _player.playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        size: 24,
                      ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            widget.strings.quran.reciter,
                            style: const TextStyle(
                              fontSize: 11.5,
                              fontWeight: FontWeight.w600,
                              color: AppColors.ivoryWhite,
                            ),
                          ),
                        ),
                        Text(
                          '${_mmss(_position)} / ${_mmss(_duration)}',
                          style: const TextStyle(
                            fontFamily: AppFonts.mono,
                            fontSize: 10.5,
                            color: AppColors.warmSand,
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 3),
                    SliderTheme(
                      data: SliderTheme.of(context).copyWith(
                        trackHeight: 3,
                        activeTrackColor: AppColors.antiqueGold,
                        inactiveTrackColor:
                            AppColors.darkSlateBlue.withOpacity(0.9),
                        thumbColor: AppColors.luminousGold,
                        overlayShape:
                            const RoundSliderOverlayShape(overlayRadius: 12),
                        thumbShape:
                            const RoundSliderThumbShape(enabledThumbRadius: 5),
                      ),
                      child: Slider(
                        value: progress.clamp(0.0, 1.0),
                        onChanged: durationMs <= 0
                            ? null
                            : (value) {
                                _player.seek(
                                  Duration(
                                    milliseconds:
                                        (value * durationMs).round(),
                                  ),
                                );
                              },
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 2),
          Row(
            children: [
              const SizedBox(width: 4),
              Icon(
                _error
                    ? Icons.error_outline
                    : _loading
                        ? Icons.hourglass_top
                        : Icons.graphic_eq,
                size: 13,
                color: _error
                    ? AppColors.error
                    : _loading
                        ? AppColors.warmSand
                        : AppColors.telemetryCyan,
              ),
              const SizedBox(width: 5),
              Expanded(
                child: Text(
                  _error
                      ? widget.strings.quran.loadError
                      : _loading
                          ? widget.strings.quran.audioLoading
                          : _player.playing
                              ? widget.strings.quran.playingVerse.replaceAll(
                                  '{n}',
                                  '${active?.number ?? 1}',
                                )
                              : widget.strings.quran.tapToListen,
                  style: TextStyle(
                    fontSize: 10.5,
                    color: _error
                        ? AppColors.error
                        : _player.playing
                            ? AppColors.telemetryCyan
                            : AppColors.warmSand.withOpacity(0.8),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
