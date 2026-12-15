import 'dart:ui';

import 'package:flutter/material.dart';

import '../core/app_colors.dart';

/// Återanvändbar "glaspanel" med guldram, samma uttryck som sajten.
class GlassPanel extends StatelessWidget {
  const GlassPanel({
    super.key,
    required this.child,
    this.padding = const EdgeInsets.all(20),
    this.radius = 16,
    this.borderColor,
    this.backgroundColor,
    this.glow = false,
    this.blurred = false,
    this.onTap,
  });

  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? borderColor;
  final Color? backgroundColor;
  final bool glow;
  final bool blurred;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final borderRadius = BorderRadius.circular(radius);
    final decoration = BoxDecoration(
      color: backgroundColor ?? AppColors.midnightRoyalBlue.withOpacity(0.56),
      borderRadius: borderRadius,
      border: Border.all(
        color: borderColor ?? AppColors.antiqueGold.withOpacity(0.34),
      ),
      boxShadow: glow
          ? [
              BoxShadow(
                color: AppColors.luminousGold.withOpacity(0.12),
                blurRadius: 32,
                spreadRadius: 1,
              ),
              const BoxShadow(
                color: Color(0x66000000),
                blurRadius: 24,
                offset: Offset(0, 10),
              ),
            ]
          : null,
    );

    Widget content = Padding(padding: padding, child: child);
    if (onTap != null) {
      content = Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          borderRadius: borderRadius,
          hoverColor: AppColors.antiqueGold.withOpacity(0.06),
          highlightColor: AppColors.antiqueGold.withOpacity(0.08),
          splashColor: AppColors.antiqueGold.withOpacity(0.08),
          child: content,
        ),
      );
    }

    Widget panel = DecoratedBox(decoration: decoration, child: content);
    if (blurred) {
      panel = ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
          child: panel,
        ),
      );
    }
    return panel;
  }
}
