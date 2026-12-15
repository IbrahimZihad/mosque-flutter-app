import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Motsvarighet till webbplatsens Material Symbols-ikoner.
class SiteIcon extends StatelessWidget {
  const SiteIcon(
    this.name, {
    super.key,
    this.size = 22,
    this.color = AppColors.antiqueGold,
  });

  final String name;
  final double size;
  final Color color;

  static IconData iconFor(String name) => switch (name) {
        'mosque' => Icons.mosque,
        'school' => Icons.school_outlined,
        'groups' => Icons.groups_outlined,
        'favorite' => Icons.favorite_border,
        'diversity' => Icons.diversity_3,
        'volunteer' => Icons.volunteer_activism_outlined,
        'account_balance' => Icons.account_balance_outlined,
        'schedule' => Icons.schedule,
        'mail' => Icons.mail_outline,
        'location_on' => Icons.location_on_outlined,
        'check_circle' => Icons.check_circle_outline,
        'campaign' => Icons.campaign_outlined,
        'push_pin' => Icons.push_pin,
        'menu_book' => Icons.menu_book_outlined,
        'front_hand' => Icons.front_hand_outlined,
        'auto_awesome' => Icons.auto_awesome,
        'wb_twilight' => Icons.wb_twilight,
        'chevron_right' => Icons.chevron_right,
        'open_in_new' => Icons.open_in_new,
        'download' => Icons.ios_share,
        'play_arrow' => Icons.play_arrow_rounded,
        'pause' => Icons.pause_rounded,
        'pause_circle' => Icons.pause_circle_outline,
        'play_circle' => Icons.play_circle_outline,
        'date_range' => Icons.date_range_outlined,
        'today' => Icons.today_outlined,
        'language' => Icons.language,
        'copy' => Icons.copy_rounded,
        'phone' => Icons.phone_outlined,
        'map' => Icons.map_outlined,
        'arrow_forward' => Icons.arrow_forward,
        'arrow_back' => Icons.arrow_back,
        'notifications' => Icons.notifications_none,
        'notifications_active' => Icons.notifications_active_outlined,
        'swish' => Icons.phone_iphone,
        'bankgiro' => Icons.account_balance_outlined,
        'info' => Icons.info_outline,
        'calendar' => Icons.calendar_month_outlined,
        'share' => Icons.ios_share,
        'quran' => Icons.auto_stories_outlined,
        _ => Icons.circle_outlined,
      };

  @override
  Widget build(BuildContext context) {
    return Icon(iconFor(name), size: size, color: color);
  }
}
