import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../l10n/app_strings.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';
import '../widgets/pill_tabs.dart';
import '../widgets/site_logo.dart';
import '../widgets/site_icon.dart';

/// Samlad meny för telefoner, där bottennavigeringen bara visar fem val.
class MoreScreen extends StatelessWidget {
  const MoreScreen({super.key, required this.onNavigate});

  static const _version = '1.0.0 (1)';

  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final more = strings.more;

    return PageEnter(
      child: PageScroll(
        storageKey: 'more_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: more.eyebrow,
              title: more.title,
              description: more.subtitle,
            ),
            const SizedBox(height: 24),
            LayoutBuilder(
              builder: (context, constraints) {
                final language = _LanguagePanel(
                  strings: strings,
                  locale: controller.locale,
                  onChanged: controller.setLocale,
                );
                final about = _AboutPanel(strings: strings);

                if (constraints.maxWidth >= 820) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: language),
                      const SizedBox(width: 16),
                      Expanded(child: about),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    language,
                    const SizedBox(height: 16),
                    about,
                  ],
                );
              },
            ),
            const SizedBox(height: 20),
            AdaptiveGrid(
              tabletColumns: 2,
              desktopColumns: 3,
              children: [
                _MoreCard(
                  icon: Icons.mail_outline,
                  title: more.contactCard,
                  description: more.contactCardText,
                  onTap: () => onNavigate(AppDestination.contact),
                ),
                _MoreCard(
                  icon: Icons.shield_outlined,
                  title: more.privacyCard,
                  description: more.privacyCardText,
                  onTap: () => onNavigate(AppDestination.privacy),
                ),
                _MoreCard(
                  icon: Icons.campaign_outlined,
                  title: more.newsCard,
                  description: more.newsCardText,
                  onTap: () => onNavigate(AppDestination.news),
                ),
                _MoreCard(
                  icon: Icons.volunteer_activism_outlined,
                  title: more.supportCard,
                  description: more.supportCardText,
                  onTap: () => onNavigate(AppDestination.support),
                ),
                _MoreCard(
                  icon: Icons.access_time,
                  title: more.reminderCard,
                  description: more.reminderCardText,
                  onTap: () => onNavigate(AppDestination.prayer),
                ),
              ],
            ),
            AppFooter(onNavigate: onNavigate),
          ],
        ),
      ),
    );
  }
}

class _LanguagePanel extends StatelessWidget {
  const _LanguagePanel({
    required this.strings,
    required this.locale,
    required this.onChanged,
  });

  final AppStrings strings;
  final String locale;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SiteIcon('language', size: 21),
              const SizedBox(width: 9),
              Text(
                strings.more.language,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            strings.more.languageNote,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          Align(
            alignment: Alignment.centerLeft,
            child: PillTabs(
              labels: const ['Svenska', 'English'],
              selectedIndex: locale == 'sv' ? 0 : 1,
              semanticLabel: strings.nav.language,
              onChanged: (index) => onChanged(index == 0 ? 'sv' : 'en'),
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutPanel extends StatelessWidget {
  const _AboutPanel({required this.strings});

  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SiteLogo(height: 46, width: 150),
              const Spacer(),
              Text(
                strings.more.version.toUpperCase(),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.warmSand.withOpacity(0.7),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          Text(
            strings.more.about,
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 7),
          Text(
            strings.more.aboutText,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          const Text(
            MoreScreen._version,
            style: TextStyle(
              color: AppColors.luminousGold,
              fontSize: 12,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }
}

class _MoreCard extends StatelessWidget {
  const _MoreCard({
    required this.icon,
    required this.title,
    required this.description,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String description;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 16,
      padding: const EdgeInsets.all(20),
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 42,
            height: 42,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.antiqueGold.withOpacity(0.1),
              border: Border.all(
                color: AppColors.antiqueGold.withOpacity(0.35),
              ),
            ),
            child: Center(
              child: Icon(icon, size: 21, color: AppColors.antiqueGold),
            ),
          ),
          const SizedBox(width: 13),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 3),
                Text(
                  description,
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ),
          ),
          const Padding(
            padding: EdgeInsets.only(top: 2, left: 4),
            child: Icon(
              Icons.chevron_right,
              size: 19,
              color: AppColors.warmSand,
            ),
          ),
        ],
      ),
    );
  }
}
