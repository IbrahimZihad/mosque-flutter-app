import 'package:flutter/widgets.dart';

import 'app_controller.dart';

/// Gör appens lokala inställningar tillgängliga i hela widgetträdet.
class AppScope extends InheritedNotifier<AppController> {
  const AppScope({
    super.key,
    required AppController controller,
    required super.child,
  }) : super(notifier: controller);

  static AppController of(BuildContext context) {
    final scope = context.dependOnInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope saknas ovanför denna widget.');
    return scope!.notifier!;
  }

  static AppController read(BuildContext context) {
    final scope = context.getInheritedWidgetOfExactType<AppScope>();
    assert(scope != null, 'AppScope saknas ovanför denna widget.');
    return scope!.notifier!;
  }
}
