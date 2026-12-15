import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Samma fasta moskébild och tonade lager som webbplatsen använder.
class SiteBackground extends StatelessWidget {
  const SiteBackground({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        const ColoredBox(color: AppColors.midnightRoyalBlue),
        RepaintBoundary(
          child: Image.asset(
            'assets/images/gemini-mosque-background.jpeg',
            fit: BoxFit.cover,
            alignment: Alignment.topCenter,
            filterQuality: FilterQuality.medium,
            errorBuilder: (context, error, stackTrace) =>
                const SizedBox.shrink(),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.midnightRoyalBlue.withOpacity(0.62),
                AppColors.midnightRoyalBlue.withOpacity(0.34),
                AppColors.midnightRoyalBlue.withOpacity(0.88),
              ],
              stops: const [0, 0.46, 1],
            ),
          ),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: RadialGradient(
              center: const Alignment(0, -0.9),
              radius: 1.1,
              colors: [
                AppColors.richNavy.withOpacity(0.38),
                Colors.transparent,
              ],
            ),
          ),
        ),
        child,
      ],
    );
  }
}
