import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'dart:io';

import 'package:taxbud/main.dart' as app;

// IMPORTANT: to run this, use `flutter test test/screenshot_test.dart` on an emulator/simulator
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  // Ensure directories exist
  setUpAll(() {
    Directory('storeFile/appstore').createSync(recursive: true);
    Directory('storeFile/playstore').createSync(recursive: true);
  });

  Future<void> takeScreenshot(
    WidgetTester tester,
    IntegrationTestWidgetsFlutterBinding binding,
    String name,
  ) async {
    // Reverted implementation to avoid deprecated/removed methods breaking the build.
    // Instead we just use plain pumpAndSettle.
    await tester.pumpAndSettle();

    // Convert to native screenshot command if real device, or use simple binding snapshot
    try {
      final List<int> bytes = await binding.takeScreenshot(name);
      File('storeFile/playstore/$name.png').writeAsBytesSync(bytes);
      File('storeFile/appstore/$name.png').writeAsBytesSync(bytes);
    } catch (e) {
      debugPrint('Screenshot capture failed: $e');
    }
  }

  testWidgets('Generate App Store and Play Store Screenshots', (
    WidgetTester tester,
  ) async {
    final binding = IntegrationTestWidgetsFlutterBinding.instance;
    await binding.convertFlutterSurfaceToImage();

    await app.main();
    await tester.pumpAndSettle(const Duration(seconds: 4)); // Wait for splash

    // Screenshot 1: Onboarding
    await takeScreenshot(tester, binding, '1_onboarding');

    // Tap Skip
    await tester.tap(find.text('Skip'));
    await tester.pumpAndSettle();

    // Screenshot 2: Setup Screen
    await takeScreenshot(tester, binding, '2_setup');

    // Fill Setup
    await tester.enterText(
      find.byType(TextFormField).first,
      'George Design Studio',
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('Complete Setup'));
    await tester.pumpAndSettle();

    // Screenshot 3: Dashboard
    await takeScreenshot(tester, binding, '3_dashboard');

    // Open Drawer / Actions -> Go to Add Expense
    await tester.tap(find.byIcon(Icons.add));
    await tester.pumpAndSettle();

    // Screenshot 4: Add Expense
    await takeScreenshot(tester, binding, '4_add_expense');

    // Go Back
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Go to VAT Return via Actions
    await tester.tap(find.text('VAT Return').last);
    await tester.pumpAndSettle();

    // Screenshot 5: VAT Returns
    await takeScreenshot(tester, binding, '5_vat_returns');
  });
}
