import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../data/site_content.dart';
import 'page_layout.dart';
import 'site_logo.dart';

class AppFooter extends StatelessWidget {
  const AppFooter({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final footer = strings.footer;

    return Padding(
      padding: const EdgeInsets.only(top: 48),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const GoldHairline(),
          const SizedBox(height: 30),
          Wrap(
            spacing: 32,
            runSpacing: 28,
            children: [
              SizedBox(
                width: 270,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const SiteLogo(height: 58, width: 190),
                    const SizedBox(height: 14),
                    Text(
                      footer.congregation,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 5),
                    Text(
                      footer.address,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      footer.orgNumber,
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      footer.builtNote,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                            color: AppColors.warmSand.withOpacity(0.72),
                          ),
                    ),
                  ],
                ),
              ),
              _FooterColumn(
                title: footer.explore,
                children: [
                  _FooterLink(
                    label: strings.nav.prayer,
                    onTap: () => onNavigate(AppDestination.prayer),
                  ),
                  _FooterLink(
                    label: strings.nav.news,
                    onTap: () => onNavigate(AppDestination.news),
                  ),
                  _FooterLink(
                    label: strings.nav.services,
                    onTap: () => onNavigate(AppDestination.activities),
                  ),
                  _FooterLink(
                    label: strings.nav.privacy,
                    onTap: () => onNavigate(AppDestination.privacy),
                  ),
                ],
              ),
              _FooterColumn(
                title: footer.contact,
                children: [
                  _FooterLink(
                    label: SiteContent.footerEmail,
                    onTap: () async {
                      await launchUrl(
                        Uri(scheme: 'mailto', path: SiteContent.footerEmail),
                      );
                    },
                  ),
                  _FooterLink(
                    label: strings.nav.contact,
                    onTap: () => onNavigate(AppDestination.contact),
                  ),
                ],
              ),
              _FooterColumn(
                title: footer.support,
                children: [
                  Text(
                    'Swish: ${SiteContent.donation.swishNumber}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Bankgiro: ${SiteContent.donation.bankgiro}',
                    style: Theme.of(context).textTheme.bodyMedium,
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton.icon(
                    onPressed: () => onNavigate(AppDestination.support),
                    icon:
                        const Icon(Icons.volunteer_activism_outlined, size: 18),
                    label: Text(strings.common.donate),
                  ),
                ],
              ),
            ],
          ),
          const SizedBox(height: 28),
          const GoldHairline(),
          const SizedBox(height: 16),
          Wrap(
            alignment: WrapAlignment.spaceBetween,
            crossAxisAlignment: WrapCrossAlignment.center,
            spacing: 20,
            runSpacing: 8,
            children: [
              Text(
                footer.copyright,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              Text(
                footer.scheduleNote,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.warmSand.withOpacity(0.65),
                    ),
              ),
              Text(
                footer.developedBy,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.warmSand.withOpacity(0.65),
                    ),
              ),
            ],
          ),
          const SizedBox(height: 4),
        ],
      ),
    );
  }
}

class _FooterColumn extends StatelessWidget {
  const _FooterColumn({required this.title, required this.children});

  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 190,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title.toUpperCase(),
            style: const TextStyle(
              color: AppColors.antiqueGold,
              fontSize: 11,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.4,
            ),
          ),
          const SizedBox(height: 12),
          ...children,
        ],
      ),
    );
  }
}

class _FooterLink extends StatelessWidget {
  const _FooterLink({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(4),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 4),
          child: Text(
            label,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: AppColors.warmSand,
                ),
          ),
        ),
      ),
    );
  }
}
