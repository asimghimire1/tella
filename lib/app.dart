import 'package:material_ui/material_ui.dart';

import 'pages/onboarding.dart';
import 'theme/app_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tella',
      debugShowCheckedModeBanner: false,
      theme: getApplicationThemeData(),
      home: const OnboardingPage(),
    );
  }
}
