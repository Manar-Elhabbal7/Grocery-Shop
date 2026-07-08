import 'dart:io';
import 'package:flutter/services.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:grocery_shop/main.dart';
import 'package:grocery_shop/core/widgets/app_button.dart';
import 'package:grocery_shop/core/widgets/app_form_field.dart';

class TestAssetBundle extends CachingAssetBundle {
  @override
  Future<ByteData> load(String key) async {
    if (key.endsWith('.png') || key.endsWith('.jpg') || key.endsWith('.jpeg')) {
      final file = File(key);
      if (file.existsSync()) {
        final bytes = file.readAsBytesSync();
        return ByteData.sublistView(bytes);
      }
    }
    return rootBundle.load(key);
  }

  @override
  Future<String> loadString(String key, {bool cache = true}) async {
    if (key.endsWith('.json') && !key.contains('Manifest')) {
      return '{}';
    }
    return rootBundle.loadString(key, cache: cache);
  }
}

void main() {
  testWidgets('Full flow simulation to identify null error', (
    WidgetTester tester,
  ) async {
    // Set a large screen size to prevent hit-test failures due to offscreen elements
    tester.view.physicalSize = const Size(800, 1200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    // Build our app and trigger a frame.
    await tester.pumpWidget(
      DefaultAssetBundle(bundle: TestAssetBundle(), child: const GroceryShop()),
    );

    // 1. Splash Screen Timer
    await tester.pump();
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();

    // 2. Onboarding Screen: Tap Sign Up
    final signUpButton = find.widgetWithText(AppButton, 'Sign Up');
    expect(signUpButton, findsOneWidget);
    await tester.tap(signUpButton);
    await tester.pumpAndSettle();

    // 3. Sign Up Screen: Enter Details and Submit
    final emailField = find.widgetWithText(AppFormField, 'Email Address');
    final passwordField = find.widgetWithText(AppFormField, 'Password');
    final confirmPasswordField = find.widgetWithText(
      AppFormField,
      'Confirm Password',
    );
    final submitSignUpButton = find.widgetWithText(AppButton, 'Sign Up');

    expect(emailField, findsOneWidget);
    expect(passwordField, findsOneWidget);
    expect(confirmPasswordField, findsOneWidget);
    expect(submitSignUpButton, findsOneWidget);

    await tester.enterText(emailField, 'test@example.com');
    await tester.enterText(passwordField, 'password123');
    await tester.enterText(confirmPasswordField, 'password123');
    await tester.tap(submitSignUpButton);
    await tester.pumpAndSettle();

    // 4. Shop Screen (Home Tab): Verify we are on Shop screen
    expect(find.text('Categories'), findsOneWidget);
    expect(find.text('Popular Deals'), findsOneWidget);

    // 5. Tap on the Explore Tab
    await tester.tap(find.byIcon(Icons.search));
    await tester.pumpAndSettle();

    // 6. Tap on the Cart Tab
    await tester.tap(find.byIcon(Icons.shopping_cart_outlined));
    await tester.pumpAndSettle();

    // 7. Tap on the Orders Tab
    await tester.tap(find.byIcon(Icons.shopping_bag_outlined));
    await tester.pumpAndSettle();

    // 8. Tap on the Account Tab
    await tester.tap(find.byIcon(Icons.person_outline));
    await tester.pumpAndSettle();
    expect(find.text('Profile'), findsOneWidget);
    expect(find.text('App Settings'), findsOneWidget);

    // Toggle notifications switch
    final switchFinder = find.byType(Switch);
    expect(switchFinder, findsOneWidget);
    await tester.tap(switchFinder);
    await tester.pumpAndSettle();
  });
}
