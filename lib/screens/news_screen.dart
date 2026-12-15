import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/formatters.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../models/content.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';
import '../widgets/site_icon.dart';

/// Port av webbplatsens nyhetssida (src/app/(site)/aktuellt/page.tsx).
class NewsScreen extends StatelessWidget {
  const NewsScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final locale = controller.locale;
    final items = SiteContent.activeAnnouncements();

    return PageEnter(
      child: PageScroll(
        storageKey: 'news_scroll',
        maxWidth: 920,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: strings.announcements.eyebrow,
              title: strings.announcements.title,
              description: strings.announcements.subtitle,
            ),
            const SizedBox(height: 26),
            if (items.isEmpty)
              GlassPanel(
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    const Icon(
                      Icons.campaign_outlined,
                      size: 38,
                      color: AppColors.antiqueGold,
                    ),
                    const SizedBox(height: 12),
                    Text(
                      strings.announcements.empty,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 16),
                    OutlinedButton(
                      onPressed: () => onNavigate(AppDestination.home),
                      child: Text(strings.announcements.backHome),
                    ),
                  ],
                ),
              )
            else
              Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  for (var index = 0; index < items.length; index++) ...[
                    if (index > 0) const SizedBox(height: 16),
                    _AnnouncementCard(
                      item: items[index],
                      locale: locale,
                      strings: strings,
                    ),
                  ],
                ],
              ),
            AppFooter(onNavigate: onNavigate),
          ],
        ),
      ),
    );
  }
}

class _AnnouncementCard extends StatelessWidget {
  const _AnnouncementCard({
    required this.item,
    required this.locale,
    required this.strings,
  });

  final Announcement item;
  final String locale;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final startKey = item.startsAt == null
        ? null
        : dateKeyOf(item.startsAt!.toLocal());
    final endKey =
        item.endsAt == null ? null : dateKeyOf(item.endsAt!.toLocal());
    final paragraphs = item
        .body(locale)
        .split(RegExp(r'\n{2,}'))
        .where((paragraph) => paragraph.trim().isNotEmpty)
        .toList(growable: false);

    return GlassPanel(
      radius: 16,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Wrap(
            spacing: 10,
            runSpacing: 6,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              LabelChip(label: strings.categoryLabel(item.category)),
              if (item.pinned)
                LabelChip(
                  label: strings.announcements.pinned,
                  icon: Icons.push_pin,
                  accent: true,
                ),
              if (startKey != null)
                Text(
                  fill(strings.announcements.startsAt, {
                    'date': formatShortDate(startKey, locale),
                  }),
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.warmSand.withOpacity(0.85),
                      ),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            item.title(locale),
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 10),
          for (var index = 0; index < paragraphs.length; index++) ...[
            if (index > 0) const SizedBox(height: 8),
            Text(
              paragraphs[index],
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.warmSand,
                  ),
            ),
          ],
          if (endKey != null) ...[
            const SizedBox(height: 14),
            Row(
              children: [
                const SiteIcon('calendar', size: 15),
                const SizedBox(width: 6),
                Expanded(
                  child: Text(
                    fill(strings.announcements.validUntil, {
                      'date': formatShortDate(endKey, locale),
                    }),
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.warmSand.withOpacity(0.75),
                        ),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}
