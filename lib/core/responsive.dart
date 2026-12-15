import 'package:flutter/material.dart';

enum ScreenSize { phone, tablet, desktop }

ScreenSize screenSizeOf(double width) {
  if (width >= 1100) return ScreenSize.desktop;
  if (width >= 720) return ScreenSize.tablet;
  return ScreenSize.phone;
}

extension ScreenSizeX on ScreenSize {
  bool get isPhone => this == ScreenSize.phone;
  bool get isTablet => this == ScreenSize.tablet;
  bool get isDesktop => this == ScreenSize.desktop;
  bool get isWide => this != ScreenSize.phone;
  int get columns => switch (this) {
        ScreenSize.phone => 1,
        ScreenSize.tablet => 2,
        ScreenSize.desktop => 3,
      };
}

class ResponsiveBuilder extends StatelessWidget {
  const ResponsiveBuilder({super.key, required this.builder});

  final Widget Function(BuildContext context, ScreenSize size) builder;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        return builder(context, screenSizeOf(constraints.maxWidth));
      },
    );
  }
}
