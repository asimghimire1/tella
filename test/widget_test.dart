import 'package:flutter_test/flutter_test.dart';

import 'package:tella_project/app.dart';
import 'package:tella_project/pages/onboarding.dart';

void main() {
  testWidgets('App opens on the onboarding screens', (tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(OnboardingPage), findsOneWidget);
    expect(find.text('Next'), findsOneWidget);
  });
}
