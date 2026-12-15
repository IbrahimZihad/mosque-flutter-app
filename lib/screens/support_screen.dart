import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../core/app_colors.dart';
import '../core/app_destination.dart';
import '../core/app_scope.dart';
import '../core/app_theme.dart';
import '../core/formatters.dart';
import '../data/site_content.dart';
import '../l10n/app_strings.dart';
import '../models/content.dart';
import '../widgets/app_footer.dart';
import '../widgets/glass_panel.dart';
import '../widgets/page_layout.dart';
import '../widgets/site_icon.dart';

/// Port av webbplatsens stödsida (src/app/(site)/stod-mosken/page.tsx), med
/// Swish som lokal appfunktion eftersom ingen betalningsserver finns.
class SupportScreen extends StatefulWidget {
  const SupportScreen({super.key, required this.onNavigate});

  final ValueChanged<AppDestination> onNavigate;

  @override
  State<SupportScreen> createState() => _SupportScreenState();
}

class _SupportScreenState extends State<SupportScreen> {
  static const _amounts = <int>[100, 250, 500, 1000];

  int _amount = 250;

  Future<void> _copy(String value, String message) async {
    await Clipboard.setData(ClipboardData(text: value));
    if (!mounted) return;
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    final locale = controller.locale;
    const donation = SiteContent.donation;

    return PageEnter(
      child: PageScroll(
        storageKey: 'support_scroll',
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            PageIntro(
              eyebrow: strings.support.eyebrow,
              title: strings.support.title,
              description: strings.support.subtitle,
            ),
            const SizedBox(height: 26),
            LayoutBuilder(
              builder: (context, constraints) {
                final swish = _SwishPanel(
                  strings: strings,
                  locale: locale,
                  amount: _amount,
                  amounts: _amounts,
                  onAmountChanged: (value) => setState(() => _amount = value),
                  onCopy: () => _copy(
                    donation.swishNumber,
                    strings.support.copiedSwish,
                  ),
                );
                final bankgiro = _BankgiroPanel(
                  strings: strings,
                  locale: locale,
                  donation: donation,
                  onCopy: () => _copy(
                    donation.bankgiro,
                    strings.support.copiedBankgiro,
                  ),
                );

                if (constraints.maxWidth >= 880) {
                  return Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(child: swish),
                      const SizedBox(width: 16),
                      Expanded(child: bankgiro),
                    ],
                  );
                }
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    swish,
                    const SizedBox(height: 16),
                    bankgiro,
                  ],
                );
              },
            ),
            const SizedBox(height: 16),
            _MonthlyPanel(strings: strings),
            const SizedBox(height: 32),
            SectionHeader(
              eyebrow: strings.support.eyebrow,
              title: strings.support.campaigns,
            ),
            const SizedBox(height: 14),
            if (SiteContent.campaigns.isEmpty)
              GlassPanel(
                child: Text(
                  strings.support.noCampaigns,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              )
            else
              AdaptiveGrid(
                tabletColumns: 2,
                desktopColumns: 2,
                children: [
                  for (final campaign in SiteContent.campaigns)
                    _CampaignCard(
                      campaign: campaign,
                      locale: locale,
                      strings: strings,
                    ),
                ],
              ),
            const SizedBox(height: 20),
            GlassPanel(
              backgroundColor: AppColors.midnightRoyalBlue.withOpacity(0.4),
              borderColor: AppColors.antiqueGold.withOpacity(0.25),
              padding: const EdgeInsets.all(18),
              child: Text(
                donation.description(locale),
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.warmSand.withOpacity(0.86),
                    ),
              ),
            ),
            AppFooter(onNavigate: widget.onNavigate),
          ],
        ),
      ),
    );
  }
}

class _SwishPanel extends StatelessWidget {
  const _SwishPanel({
    required this.strings,
    required this.locale,
    required this.amount,
    required this.amounts,
    required this.onAmountChanged,
    required this.onCopy,
  });

  final AppStrings strings;
  final String locale;
  final int amount;
  final List<int> amounts;
  final ValueChanged<int> onAmountChanged;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    const donation = SiteContent.donation;
    return GlassPanel(
      radius: 18,
      glow: true,
      borderColor: AppColors.antiqueGold.withOpacity(0.45),
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SiteIcon('swish', size: 24),
              const SizedBox(width: 10),
              Text(
                strings.common.swish,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SelectableText(
            donation.swishNumber,
            style: const TextStyle(
              color: AppColors.luminousGold,
              fontFamily: AppFonts.mono,
              fontSize: 26,
              height: 1.2,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            fill(strings.support.recipient, {'name': donation.recipientName}),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 20),
          Text(
            strings.support.chooseAmount.toUpperCase(),
            style: const TextStyle(
              color: AppColors.warmSand,
              fontSize: 10,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              for (final value in amounts)
                _AmountChip(
                  label: formatSek(value, locale),
                  selected: value == amount,
                  onTap: () => onAmountChanged(value),
                ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            strings.support.amountNote,
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.warmSand.withOpacity(0.8),
                ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: onCopy,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: Text(strings.support.copySwish),
            ),
          ),
        ],
      ),
    );
  }
}

class _AmountChip extends StatelessWidget {
  const _AmountChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: selected
          ? AppColors.antiqueGold.withOpacity(0.2)
          : AppColors.midnightRoyalBlue.withOpacity(0.55),
      borderRadius: BorderRadius.circular(999),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(999),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(999),
            border: Border.all(
              color: AppColors.antiqueGold.withOpacity(selected ? 0.75 : 0.3),
            ),
          ),
          child: Text(
            label,
            style: TextStyle(
              color: selected ? AppColors.luminousGold : AppColors.warmSand,
              fontSize: 12.5,
              fontWeight: FontWeight.w700,
            ),
          ),
        ),
      ),
    );
  }
}

class _BankgiroPanel extends StatelessWidget {
  const _BankgiroPanel({
    required this.strings,
    required this.locale,
    required this.donation,
    required this.onCopy,
  });

  final AppStrings strings;
  final String locale;
  final DonationInfo donation;
  final VoidCallback onCopy;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      radius: 18,
      padding: const EdgeInsets.all(22),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              const SiteIcon('bankgiro', size: 24),
              const SizedBox(width: 10),
              Text(
                strings.support.bankgiro,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ],
          ),
          const SizedBox(height: 14),
          SelectableText(
            donation.bankgiro,
            style: const TextStyle(
              color: AppColors.luminousGold,
              fontFamily: AppFonts.mono,
              fontSize: 26,
              height: 1.2,
              fontWeight: FontWeight.w700,
              letterSpacing: 1.1,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            donation.recipientName,
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 12),
          Text(
            donation.bankgiroNote(locale),
            style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.warmSand.withOpacity(0.8),
                ),
          ),
          const SizedBox(height: 18),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: onCopy,
              icon: const Icon(Icons.copy_rounded, size: 18),
              label: Text(strings.support.copyBankgiro),
            ),
          ),
        ],
      ),
    );
  }
}

class _MonthlyPanel extends StatelessWidget {
  const _MonthlyPanel({required this.strings});

  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    return GlassPanel(
      padding: const EdgeInsets.all(22),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            width: 44,
            height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: AppColors.antiqueGold.withOpacity(0.1),
              border: Border.all(
                color: AppColors.antiqueGold.withOpacity(0.35),
              ),
            ),
            child: const Center(
              child: Icon(
                Icons.calendar_month_outlined,
                size: 22,
                color: AppColors.antiqueGold,
              ),
            ),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  strings.support.monthlySupport,
                  style: Theme.of(context).textTheme.titleMedium,
                ),
                const SizedBox(height: 5),
                Text(
                  strings.support.monthlySupportText,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _CampaignCard extends StatelessWidget {
  const _CampaignCard({
    required this.campaign,
    required this.locale,
    required this.strings,
  });

  final DonationCampaign campaign;
  final String locale;
  final AppStrings strings;

  @override
  Widget build(BuildContext context) {
    final progress =
        campaignProgress(campaign.currentAmount, campaign.goalAmount);
    return GlassPanel(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            campaign.title(locale),
            style: Theme.of(context).textTheme.titleLarge,
          ),
          const SizedBox(height: 7),
          Text(
            campaign.description(locale),
            style: Theme.of(context).textTheme.bodyMedium,
          ),
          const SizedBox(height: 16),
          ClipRRect(
            borderRadius: BorderRadius.circular(999),
            child: LinearProgressIndicator(
              value: progress / 100,
              minHeight: 8,
              backgroundColor: AppColors.midnightRoyalBlue.withOpacity(0.9),
            ),
          ),
          const SizedBox(height: 9),
          Wrap(
            spacing: 12,
            runSpacing: 4,
            alignment: WrapAlignment.spaceBetween,
            children: [
              Text(
                '${strings.support.raised}: '
                '${formatSek(campaign.currentAmount, locale)}',
                style: const TextStyle(
                  color: AppColors.luminousGold,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Text(
                '${strings.support.goal}: '
                '${formatSek(campaign.goalAmount, locale)} · $progress%',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
