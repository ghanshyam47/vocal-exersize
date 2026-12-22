import 'package:flutter/material.dart';
import '../dashboard/dashboard_screen.dart';
import '../voice_gym/voice_gym_screen.dart';
import '../english/english_screen.dart';
import '../analysis/analysis_screen.dart';
import '../settings/settings_screen.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});
  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int index = 0;
  final pages = const [
    DashboardScreen(),
    VoiceGymScreen(),
    EnglishScreen(),
    AnalysisScreen(),
    SettingsScreen(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: IndexedStack(index: index, children: pages)),
      bottomNavigationBar: NavigationBar(
        selectedIndex: index,
        onDestinationSelected: (value) => setState(() => index = value),
        destinations: const [
          NavigationDestination(icon: Icon(Icons.home_outlined), selectedIcon: Icon(Icons.home), label: 'Home'),
          NavigationDestination(icon: Icon(Icons.graphic_eq), label: 'Voice Gym'),
          NavigationDestination(icon: Icon(Icons.record_voice_over), label: 'English'),
          NavigationDestination(icon: Icon(Icons.analytics_outlined), label: 'Analysis'),
          NavigationDestination(icon: Icon(Icons.settings_outlined), label: 'Settings'),
        ],
      ),
    );
  }
}
