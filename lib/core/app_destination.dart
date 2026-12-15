import 'package:flutter/material.dart';

import '../l10n/app_strings.dart';

enum AppDestination {
  home,
  prayer,
  quran,
  activities,
  support,
  news,
  contact,
  privacy,
  more,
}

extension AppDestinationX on AppDestination {
  String label(AppStrings strings) => switch (this) {
        AppDestination.home => strings.nav.home,
        AppDestination.prayer => strings.nav.prayer,
        AppDestination.quran => strings.nav.quran,
        AppDestination.activities => strings.nav.services,
        AppDestination.support => strings.nav.support,
        AppDestination.news => strings.nav.news,
        AppDestination.contact => strings.nav.contact,
        AppDestination.privacy => strings.nav.privacy,
        AppDestination.more => strings.nav.more,
      };

  IconData get icon => switch (this) {
        AppDestination.home => Icons.home_outlined,
        AppDestination.prayer => Icons.access_time,
        AppDestination.quran => Icons.menu_book_outlined,
        AppDestination.activities => Icons.groups_outlined,
        AppDestination.support => Icons.volunteer_activism_outlined,
        AppDestination.news => Icons.campaign_outlined,
        AppDestination.contact => Icons.mail_outline,
        AppDestination.privacy => Icons.shield_outlined,
        AppDestination.more => Icons.more_horiz,
      };

  IconData get selectedIcon => switch (this) {
        AppDestination.home => Icons.home,
        AppDestination.prayer => Icons.access_time_filled,
        AppDestination.quran => Icons.menu_book,
        AppDestination.activities => Icons.groups,
        AppDestination.support => Icons.volunteer_activism,
        AppDestination.news => Icons.campaign,
        AppDestination.contact => Icons.mail,
        AppDestination.privacy => Icons.shield,
        AppDestination.more => Icons.more_horiz,
      };
}

const phoneDestinations = <AppDestination>[
  AppDestination.home,
  AppDestination.prayer,
  AppDestination.quran,
  AppDestination.activities,
  AppDestination.more,
];

const wideDestinations = <AppDestination>[
  AppDestination.home,
  AppDestination.prayer,
  AppDestination.quran,
  AppDestination.activities,
  AppDestination.support,
  AppDestination.news,
  AppDestination.contact,
  AppDestination.more,
];
