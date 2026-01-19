import 'package:flutter/material.dart';
import 'screens/home_screen.dart';
import 'screens/onboarding_screen.dart';
import 'services/homework_service.dart';

void main() {
  // AI-ASSISTED: Entry point for the UniTask Planner app
  runApp(const MyApp());
}

// AI-ASSISTED: Root widget that manages global state (theme & navigation)
class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  // AI-ASSISTED: Theme mode state for Dark Mode toggle (BONUS 2)
  bool isDarkMode = false;
  final HomeworkService _service = HomeworkService();

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'UniTask Planner',
      theme: isDarkMode
          ? ThemeData.dark(useMaterial3: true)
          : ThemeData(
              useMaterial3: true,
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
            ),
      // AI-ASSISTED: Show onboarding on first launch, then home screen
      home: MyHomePage(
        onThemeChanged: () {
          setState(() {
            isDarkMode = !isDarkMode;
          });
        },
        service: _service,
      ),
    );
  }
}

// AI-ASSISTED: Home page wrapper that shows onboarding or home screen
class MyHomePage extends StatefulWidget {
  final VoidCallback onThemeChanged;
  final HomeworkService service;

  const MyHomePage({
    super.key,
    required this.onThemeChanged,
    required this.service,
  });

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  bool showOnboarding = true;

  @override
  Widget build(BuildContext context) {
    // AI-ASSISTED: Show onboarding screen on first launch (BONUS 5)
    if (showOnboarding) {
      return OnboardingScreen(
        onComplete: () {
          setState(() {
            showOnboarding = false;
          });
        },
      );
    }

    return HomeScreen(
      onThemeChanged: widget.onThemeChanged,
      service: widget.service,
    );
  }
}
