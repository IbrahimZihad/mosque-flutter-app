import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/responsive.dart';
import '../l10n/app_strings.dart';
import '../widgets/language_toggle.dart';
import '../widgets/site_background.dart';
import '../widgets/site_logo.dart';
import 'activities_screen.dart';
import 'contact_screen.dart';
import 'home_screen.dart';
import 'more_screen.dart';
import 'news_screen.dart';
import 'prayer_screen.dart';
import 'privacy_screen.dart';
import 'quran_screen.dart';
import 'support_screen.dart';

class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  AppDestination _destination = AppDestination.home;
  String _selectedSurahSlug = 'al-fatihah';

  void _goTo(AppDestination destination) {
    if (_destination == destination) return;
    setState(() => _destination = destination);
  }

  void _openSurah(String slug) {
    setState(() {
      _selectedSurahSlug = slug;
      _destination = AppDestination.quran;
    });
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final screenSize = screenSizeOf(MediaQuery.sizeOf(context).width);
    final wide = screenSize.isWide;
    final destinations = wide ? wideDestinations : phoneDestinations;
    final navIndex = destinations.indexOf(_destination);

    final screens = <Widget>[
      HomeScreen(
        key: const PageStorageKey('home'),
        onNavigate: _goTo,
        onOpenSurah: _openSurah,
      ),
      PrayerScreen(
        key: const PageStorageKey('prayer'),
        onNavigate: _goTo,
      ),
      QuranScreen(
        key: const PageStorageKey('quran'),
        selectedSlug: _selectedSurahSlug,
        onSurahChanged: (slug) => setState(() => _selectedSurahSlug = slug),
        onNavigate: _goTo,
      ),
      ActivitiesScreen(
        key: const PageStorageKey('activities'),
        onNavigate: _goTo,
      ),
      SupportScreen(
        key: const PageStorageKey('support'),
        onNavigate: _goTo,
      ),
      NewsScreen(
        key: const PageStorageKey('news'),
        onNavigate: _goTo,
      ),
      ContactScreen(
        key: const PageStorageKey('contact'),
        onNavigate: _goTo,
      ),
      PrivacyScreen(
        key: const PageStorageKey('privacy'),
        onNavigate: _goTo,
      ),
      MoreScreen(
        key: const PageStorageKey('more'),
        onNavigate: _goTo,
      ),
    ];

    final content = Column(
      children: [
        _TopBar(
          onHome: () => _goTo(AppDestination.home),
          onDonate: () => _goTo(AppDestination.support),
          strings: strings,
          wide: wide,
        ),
        Expanded(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (wide)
                _SideRail(
                  destinations: destinations,
                  selected: _destination,
                  extended: screenSize.isDesktop,
                  onSelected: _goTo,
                ),
              Expanded(
                child: IndexedStack(
                  index: _destination.index,
                  children: [
                    for (var index = 0; index < screens.length; index++)
                      ExcludeSemantics(
                        excluding: index != _destination.index,
                        child: screens[index],
                      ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ],
    );

    return PopScope(
      canPop: _destination == AppDestination.home,
      onPopInvokedWithResult: (didPop, result) {
        if (!didPop && _destination != AppDestination.home) {
          _goTo(AppDestination.home);
        }
      },
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: SiteBackground(
          child: SafeArea(
            bottom: false,
            child: wide
                ? content
                : Column(
                    children: [
                      Expanded(child: content),
                      _BottomBar(
                        destinations: destinations,
                        selectedIndex: navIndex,
                        onSelected: _goTo,
                        strings: strings,
                      ),
                    ],
                  ),
          ),
        ),
      ),
    );
  }
}

class _TopBar extends StatelessWidget {
  const _TopBar({
    required this.onHome,
    required this.onDonate,
    required this.strings,
    required this.wide,
  });

  final VoidCallback onHome;
  final VoidCallback onDonate;
  final AppStrings strings;
  final bool wide;

  @override
  Widget build(BuildContext context) {
    final width = MediaQuery.sizeOf(context).width;
    return ClipRect(
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: Container(
          height: wide ? 70 : 62,
          decoration: BoxDecoration(
            color: AppColors.darkSlateBlue.withOpacity(0.72),
            border: Border(
              bottom: BorderSide(
                color: AppColors.antiqueGold.withOpacity(0.28),
              ),
            ),
          ),
          padding: EdgeInsets.symmetric(horizontal: width >= 720 ? 24 : 14),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 1240),
              child: Row(
                children: [
                  Material(
                    color: Colors.transparent,
                    child: InkWell(
                      onTap: onHome,
                      borderRadius: BorderRadius.circular(8),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 2,
                          vertical: 4,
                        ),
                        child: SiteLogo(
                          height: wide ? 52 : 44,
                          width: wide ? 176 : 148,
                        ),
                      ),
                    ),
                  ),
                  const Spacer(),
                  if (width >= 900)
                    Row(
                      children: [
                        const Icon(
                          Icons.location_on_outlined,
                          size: 16,
                          color: AppColors.warmSand,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          'Fredsgatan 15, Halmstad',
                          style:
                              Theme.of(context).textTheme.bodySmall?.copyWith(
                                    color: AppColors.warmSand.withOpacity(0.82),
                                  ),
                        ),
                        const SizedBox(width: 18),
                      ],
                    ),
                  LanguageToggle(compact: width < 760),
                  const SizedBox(width: 8),
                  if (width >= 720)
                    ElevatedButton.icon(
                      onPressed: onDonate,
                      icon: const Icon(
                        Icons.volunteer_activism_outlined,
                        size: 18,
                      ),
                      label: Text(strings.common.donate),
                    )
                  else
                    IconButton.filled(
                      onPressed: onDonate,
                      tooltip: strings.common.donate,
                      style: IconButton.styleFrom(
                        backgroundColor: AppColors.antiqueGold,
                        foregroundColor: AppColors.midnightRoyalBlue,
                        minimumSize: const Size(38, 38),
                        padding: const EdgeInsets.all(8),
                      ),
                      icon: const Icon(
                        Icons.volunteer_activism_outlined,
                        size: 19,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _SideRail extends StatelessWidget {
  const _SideRail({
    required this.destinations,
    required this.selected,
    required this.extended,
    required this.onSelected,
  });

  final List<AppDestination> destinations;
  final AppDestination selected;
  final bool extended;
  final ValueChanged<AppDestination> onSelected;

  @override
  Widget build(BuildContext context) {
    final strings = AppScope.of(context).strings;
    return Container(
      width: extended ? 196 : 84,
      decoration: BoxDecoration(
        color: AppColors.darkSlateBlue.withOpacity(0.42),
        border: Border(
          right: BorderSide(color: AppColors.antiqueGold.withOpacity(0.18)),
        ),
      ),
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 16),
        child: Column(
          children: [
            for (final destination in destinations)
              _RailDestination(
                destination: destination,
                label: destination.label(strings),
                selected: destination == selected,
                extended: extended,
                onTap: () => onSelected(destination),
              ),
          ],
        ),
      ),
    );
  }
}

class _RailDestination extends StatelessWidget {
  const _RailDestination({
    required this.destination,
    required this.label,
    required this.selected,
    required this.extended,
    required this.onTap,
  });

  final AppDestination destination;
  final String label;
  final bool selected;
  final bool extended;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColors.luminousGold : AppColors.warmSand;
    return Tooltip(
      message: extended ? '' : label,
      child: Padding(
        padding: const EdgeInsets.only(bottom: 4),
        child: Material(
          color: selected
              ? AppColors.antiqueGold.withOpacity(0.15)
              : Colors.transparent,
          borderRadius: BorderRadius.circular(10),
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(10),
            hoverColor: AppColors.antiqueGold.withOpacity(0.07),
            child: Container(
              height: 54,
              padding: EdgeInsets.symmetric(horizontal: extended ? 13 : 0),
              child: Row(
                mainAxisAlignment: extended
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.center,
                children: [
                  Icon(
                    selected ? destination.selectedIcon : destination.icon,
                    color: color,
                    size: 23,
                  ),
                  if (extended) ...[
                    const SizedBox(width: 12),
                    Expanded(
                      child: Text(
                        label,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: TextStyle(
                          color: color,
                          fontSize: 13,
                          fontWeight:
                              selected ? FontWeight.w700 : FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BottomBar extends StatelessWidget {
  const _BottomBar({
    required this.destinations,
    required this.selectedIndex,
    required this.onSelected,
    required this.strings,
  });

  final List<AppDestination> destinations;
  final int selectedIndex;
  final ValueChanged<AppDestination> onSelected;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final safe = MediaQuery.paddingOf(context).bottom;
    return Container(
      decoration: BoxDecoration(
        color: AppColors.darkSlateBlue.withOpacity(0.97),
        border: Border(
          top: BorderSide(color: AppColors.antiqueGold.withOpacity(0.25)),
        ),
      ),
      padding: EdgeInsets.only(bottom: safe),
      child: NavigationBar(
        selectedIndex:
            selectedIndex < 0 ? destinations.length - 1 : selectedIndex,
        onDestinationSelected: (index) => onSelected(destinations[index]),
        labelBehavior: NavigationDestinationLabelBehavior.alwaysShow,
        destinations: [
          for (final destination in destinations)
            NavigationDestination(
              icon: Icon(destination.icon),
              selectedIcon: Icon(destination.selectedIcon),
              label: destination.label(strings),
              tooltip: destination.label(strings),
            ),
        ],
      ),
    );
  }
}
