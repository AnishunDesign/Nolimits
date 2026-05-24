import 'package:flutter/material.dart';
import 'screens/launcher_screen.dart';

void main() {
  runApp(const NoLimitsHub());
}

class NoLimitsHub extends StatelessWidget {
  const NoLimitsHub({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'No Limits Hub',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        useMaterial3: true,
        brightness: Brightness.light,
      ),
      darkTheme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepPurple,
          brightness: Brightness.dark,
        ),
        useMaterial3: true,
        brightness: Brightness.dark,
      ),
      themeMode: ThemeMode.system,
      home: const LauncherScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}