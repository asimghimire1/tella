import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:tella_project/app.dart';
import 'package:tella_project/pages/authentication.dart';
import 'package:tella_project/pages/dashboard_page.dart';
import 'package:tella_project/pages/onboarding.dart';
import 'package:tella_project/theme/app_theme.dart';

void main() {
  // use the real fonts, because the default test font is much wider
  setUpAll(() async {
    for (final font in ['Nunito', 'Fredoka']) {
      final loader = FontLoader(font)
        ..addFont(rootBundle.load('assets/fonts/$font.ttf'));
      await loader.load();
    }
  });

  // common phone sizes; a RenderFlex overflow makes these tests fail
  const phones = [Size(390, 844), Size(360, 640), Size(320, 568)];

  Future<void> openPage(WidgetTester tester, Widget page, Size size) async {
    tester.view.physicalSize = size;
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await tester.pumpWidget(
      MaterialApp(theme: getApplicationThemeData(), home: page),
    );
  }

  testWidgets('App opens on the onboarding screens', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });

  for (final size in phones) {
    final name = '${size.width.toInt()}x${size.height.toInt()}';

    testWidgets('Login opens the dashboard on $name', (tester) async {
      await openPage(tester, const LoginPage(), size);
      await tester.ensureVisible(find.text('Log in'));
      await tester.tap(find.text('Log in'));
      await tester.pumpAndSettle();

      expect(find.byType(DashboardPage), findsOneWidget);
      expect(find.text("Aarav's stories"), findsOneWidget);
    });

    testWidgets('Sign up asks for all fields on $name', (tester) async {
      await openPage(tester, const SignUpPage(), size);
      final button = find.text('Create account').last;
      await tester.ensureVisible(button);
      await tester.tap(button);
      await tester.pump();

      expect(find.text('Please fill in all the fields'), findsOneWidget);
    });

    testWidgets('Bottom navigation shows every tab on $name', (tester) async {
      await openPage(tester, const DashboardPage(), size);

      await tester.tap(find.text('Library').last);
      await tester.pump();
      expect(find.text('All stories'), findsOneWidget);

      await tester.tap(find.text('Favorites').last);
      await tester.pump();
      expect(find.text('Loved stories'), findsOneWidget);

      await tester.tap(find.text('Profile'));
      await tester.pump();
      expect(find.text('Parent area'), findsOneWidget);

      await tester.ensureVisible(find.text('Log out'));
      await tester.tap(find.text('Log out'));
      await tester.pumpAndSettle();
      expect(find.byType(OnboardingPage), findsOneWidget);
    });
  }

  testWidgets('Library filters the stories', (tester) async {
    await openPage(tester, const DashboardPage(), phones.first);
    await tester.tap(find.text('Library').last);
    await tester.pump();
    await tester.ensureVisible(find.text('Adventure'));
    await tester.pump();
    await tester.tap(find.text('Adventure'));
    await tester.pump();
    expect(find.text('3 stories'), findsWidgets);
    expect(find.text('Dino Learns to Share'), findsOneWidget);
    expect(find.text("Mimi's Cloud Bakery"), findsNothing);

    await tester.enterText(find.byType(TextField), 'teamwork');
    await tester.pump();
    expect(find.text('1 story'), findsOneWidget);
  });
}
