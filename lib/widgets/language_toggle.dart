import 'package:flutter/material.dart';

import '../core/app_colors.dart';
import '../core/app_scope.dart';

class LanguageToggle extends StatelessWidget {
  const LanguageToggle({super.key, this.compact = false});

  final bool compact;

  @override
  Widget build(BuildContext context) {
    final controller = AppScope.of(context);
    final strings = controller.strings;
    return PopupMenuButton<String>(
      tooltip: strings.nav.language,
      initialValue: controller.locale,
      onSelected: controller.setLocale,
      position: PopupMenuPosition.under,
      color: AppColors.richNavy,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12),
        side: BorderSide(color: AppColors.antiqueGold.withOpacity(0.35)),
      ),
      itemBuilder: (context) => [
        PopupMenuItem<String>(
          value: 'sv',
          child: Row(
            children: [
              Icon(
                controller.locale == 'sv'
                    ? Icons.check_circle
                    : Icons.circle_outlined,
                size: 17,
                color: AppColors.antiqueGold,
              ),
              const SizedBox(width: 10),
              const Text('Svenska'),
            ],
          ),
        ),
        PopupMenuItem<String>(
          value: 'en',
          child: Row(
            children: [
              Icon(
                controller.locale == 'en'
                    ? Icons.check_circle
                    : Icons.circle_outlined,
                size: 17,
                color: AppColors.antiqueGold,
              ),
              const SizedBox(width: 10),
              const Text('English'),
            ],
          ),
        ),
      ],
      child: Semantics(
        button: true,
        label: strings.nav.language,
        child: Container(
          height: 38,
          padding: EdgeInsets.symmetric(horizontal: compact ? 9 : 12),
          decoration: BoxDecoration(
            color: AppColors.midnightRoyalBlue.withOpacity(0.58),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: AppColors.antiqueGold.withOpacity(0.32),
            ),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.language,
                size: 17,
                color: AppColors.warmSand,
              ),
              if (!compact) ...[
                const SizedBox(width: 7),
                Text(
                  controller.locale == 'sv' ? 'Svenska' : 'English',
                  style: const TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: AppColors.ivoryWhite,
                  ),
                ),
              ],
              const SizedBox(width: 3),
              const Icon(
                Icons.keyboard_arrow_down_rounded,
                size: 17,
                color: AppColors.warmSand,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
