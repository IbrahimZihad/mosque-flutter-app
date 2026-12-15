import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../l10n/app_strings.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';

/// Port av webbplatsens integritetspolicy (GDPR).
class PrivacyScreen extends StatelessWidget {
  const PrivacyScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final privacy = strings.privacy;

    return PageEnter(
      child: PageScroll(
        storageKey: 'privacy_scroll',
        maxWidth: 940,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: privacy.eyebrow,
              title: privacy.title,
            ),
            const SizedBox(height: 10),
            Text(
              privacy.updated.toUpperCase(),
              style: const TextStyle(
                color: AppColors.warmSand,
                fontSize: 11,
                height: 1.5,
                fontWeight: FontWeight.w600,
                letterSpacing: 0.7,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              privacy.intro,
              style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                    color: AppColors.warmSand,
                  ),
            ),
            const SizedBox(height: 24),
            for (var index = 0; index < privacy.sections.length; index++) ...[
              if (index > 0) const SizedBox(height: 12),
              _PrivacySection(section: privacy.sections[index]),
            ],
            const SizedBox(height: 22),
            GlassPanel(
              radius: 16,
              padding: const EdgeInsets.all(22),
              child: LayoutBuilder(
                builder: (context, constraints) {
                  final text = Text(
                    strings.contact.privacyNote,
                    style: Theme.of(context).textTheme.bodyMedium,
                  );
                  final button = ElevatedButton.icon(
                    onPressed: () =>
                        onNavigate(AppDestination.contact),
                    icon: const Icon(Icons.mail_outline, size: 17),
                    label: Text(strings.contact.title),
                  );
                  if (constraints.maxWidth >= 640) {
                    return Row(
                      children: [
                        Expanded(child: text),
                        const SizedBox(width: 18),
                        button,
                      ],
                    );
                  }
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      text,
                      const SizedBox(height: 16),
                      Align(
                        alignment: Alignment.centerLeft,
                        child: button,
                      ),
                    ],
                  );
                },
              ),
            ),
            AppFooter(onNavigate: onNavigate),
          ],
        ),
      ),
    );
  }
}

class _PrivacySection extends StatelessWidget {
  const _PrivacySection({required this.section});

  final PrivacySectionStrings section;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 16,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            section.title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppColors.luminousGold,
                ),
          ),
          for (final paragraph in section.paragraphs) ...[
            const SizedBox(height: 8),
            Text(
              paragraph,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: AppColors.warmSand,
                    height: 1.65,
                  ),
            ),
          ],
          if (section.bullets.isNotEmpty) ...[
            const SizedBox(height: 10),
            for (final bullet in section.bullets) ...[
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Padding(
                    padding: EdgeInsets.only(top: 2),
                    child: Icon(
                      Icons.chevron_right,
                      size: 16,
                      color: AppColors.antiqueGold,
                    ),
                  ),
                  const SizedBox(width: 6),
                  Expanded(
                    child: Text(
                      bullet,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                            color: AppColors.warmSand,
                          ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
            ],
          ],
        ],
      ),
    );
  }
}
