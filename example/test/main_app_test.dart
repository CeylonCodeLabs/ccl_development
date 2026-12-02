import 'package:ccl_services/ccl_services.dart';
import 'package:ccl_ui/ccl_ui.dart';
import 'package:example/app/app.locator.dart';
import 'package:example/main.dart';
import 'package:example/services/app_localization_service.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'helpers/test_helpers.dart';

void main() {
  setUp(() async {
    await locator.reset();
    SharedPreferences.setMockInitialValues({});
    registerServices();

    locator.unregister<LocalizationService>();
    final localizationService = AppLocalizationService();
    await localizationService.init();
    locator.registerSingleton<LocalizationService>(localizationService);

    final notificationService = NotificationService();
    await notificationService.init();
    locator.registerSingleton<NotificationService>(notificationService);
  });

  tearDown(() async {
    await locator.reset();
  });

  testWidgets(
    'MainApp renders CCLLocalization -> MaterialApp -> CCLUiConfigurator without errors',
    (WidgetTester tester) async {
      await tester.pumpWidget(const MainApp());
      await tester.pump();

      expect(find.byType(CCLLocalization), findsOneWidget);
      expect(find.byType(MaterialApp), findsOneWidget);
      expect(find.byType(CCLUiConfigurator), findsOneWidget);
      expect(tester.takeException(), isNull);

      // Flush the 3-second timer scheduled by StartupViewModel.runStartupLogic.
      await tester.pump(const Duration(seconds: 3));
      expect(tester.takeException(), isNull);
    },
  );
}
