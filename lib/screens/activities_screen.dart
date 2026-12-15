import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../models/content.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';
import '../widgets/site_icon.dart';

/// Port av webbplatsens verksamhetssida (src/app/(site)/verksamhet/page.tsx).
class ActivitiesScreen extends StatelessWidget {
  const ActivitiesScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;

    return PageEnter(
      child: PageScroll(
        storageKey: 'activities_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: strings.services.eyebrow,
              title: strings.services.title,
              description: strings.services.subtitle,
            ),
            const SizedBox(height: 26),
            if (SiteContent.services.isEmpty)
              GlassPanel(
                child: Text(
                  strings.services.noServices,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              AdaptiveGrid(
                children: [
                  for (final service in SiteContent.services)
                    _ServiceCard(
                      service: service,
                      locale: controller.locale,
                      strings: strings,
                      onContact: () => onNavigate(AppDestination.contact),
                    ),
                ],
              ),
            const SizedBox(height: 30),
            _VisitorPanel(
              strings: strings,
              onContact: () => onNavigate(AppDestination.contact),
            ),
            AppFooter(onNavigate: onNavigate),
          ],
        ),
      ),
    );
  }
}

class _ServiceCard extends StatelessWidget {
  const _ServiceCard({
    required this.service,
    required this.locale,
    required this.strings,
    required this.onContact,
  });

  final ServiceProgram service;
  final String locale;
  final AppStrings strings;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    final contactInfo = service.contactInfo;
    return GlassPanel(
      radius: 16,
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 48,
            height: 48,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.antiqueGold.withOpacity(0.1),
              border: Border.all(
                color: AppColors.antiqueGold.withOpacity(0.4),
              ),
            ),
            child: Center(child: SiteIcon(service.icon, size: 25)),
          ),
          const SizedBox(height: 14),
          Text(
            service.title(locale),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 8),
          Text(
            service.description(locale),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Padding(
                padding: EdgeInsets.only(top: 2),
                child: Icon(
                  Icons.schedule,
                  size: 16,
                  color: AppColors.antiqueGold,
                ),
              ),
              const SizedBox(width: 7),
              Expanded(
                child: Text(
                  '${strings.services.schedule}: ${service.schedule(locale)}',
                  style: const TextStyle(
                    color: AppColors.antiqueGold,
                    fontSize: 12,
                    height: 1.5,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          if (contactInfo != null) ...[
            const SizedBox(height: 6),
            Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: () => launchUrl(
                  Uri(scheme: 'mailto', path: contactInfo),
                ),
                borderRadius: BorderRadius.circular(4),
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 4),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.mail_outline,
                        size: 16,
                        color: AppColors.antiqueGold,
                      ),
                      const SizedBox(width: 7),
                      Expanded(
                        child: Text(
                          contactInfo,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context)
                              .textTheme
                              .bodySmall
                              ?.copyWith(color: AppColors.warmSand),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ],
          const SizedBox(height: 18),
          if (service.registrationUrl != null)
            OutlinedButton.icon(
              onPressed: () => launchUrl(
                Uri.parse(service.registrationUrl!),
                mode: LaunchMode.externalApplication,
              ),
              icon: const Icon(Icons.open_in_new, size: 16),
              label: Text(strings.services.register),
            )
          else
            OutlinedButton.icon(
              onPressed: onContact,
              icon: const Icon(Icons.mail_outline, size: 16),
              label: Text(strings.services.contact),
            ),
        ],
      ),
    );
  }
}

class _VisitorPanel extends StatelessWidget {
  const _VisitorPanel({required this.strings, required this.onContact});

  final AppStrings strings;
  final VoidCallback onContact;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(22),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final copy = Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                strings.contact.visitorGuide,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              const SizedBox(height: 6),
              Text(
                strings.contact.mapNote,
                style: Theme.of(context).textTheme.bodyMedium,
              ),
            ],
          );
          final button = ElevatedButton.icon(
            onPressed: onContact,
            icon: const Icon(Icons.arrow_forward, size: 17),
            label: Text(strings.contact.title),
          );

          if (constraints.maxWidth >= 640) {
            return Row(
              children: [
                Expanded(child: copy),
                const SizedBox(width: 20),
                button,
              ],
            );
          }
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              copy,
              const SizedBox(height: 16),
              Align(alignment: Alignment.centerLeft, child: button),
            ],
          );
        },
      ),
    );
  }
}
