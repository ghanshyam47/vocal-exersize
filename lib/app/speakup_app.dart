import 'package:flutter/material.dart';
import '../features/shell/home_shell.dart';

class SpeakUpApp extends StatelessWidget {
  const SpeakUpApp({super.key});

  @override
  Widget build(BuildContext context) {
    const seed = Color(0xFF9277F5);
    return MaterialApp(
      title: 'SpeakUp AI',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorScheme: ColorScheme.fromSeed(
          seedColor: seed,
          brightness: Brightness.dark,
          surface: const Color(0xFF10111A),
        ),
        scaffoldBackgroundColor: const Color(0xFF0B0C13),
        cardTheme: CardThemeData(
          color: const Color(0xFF171925),
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            side: const BorderSide(color: Color(0xFF282A3A)),
          ),
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF0B0C13),
          surfaceTintColor: Colors.transparent,
          centerTitle: false,
        ),
      ),
      home: const HomeShell(),
    );
  }
}
