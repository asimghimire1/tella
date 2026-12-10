import 'package:material_ui/material_ui.dart';

import 'pages/onboarding.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tella',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        fontFamily: 'Nunito',
        scaffoldBackgroundColor: const Color(0xFFFFF7EA),
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFF7B5CFF)),
      ),
      home: const OnboardingPage(),
    );
  }
}
