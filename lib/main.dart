import 'package:flutter/material.dart';
import 'core/app_colors.dart';
import 'screens/login_screen.dart';

void main() {
  runApp(const Tugas5App());
}

class Tugas5App extends StatelessWidget {
  const Tugas5App({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Spotify Clone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: AppColors.background,
        colorScheme: const ColorScheme.dark(primary: AppColors.primary),
        fontFamily: 'Roboto',
      ),
      home: const LoginScreen(),
    );
  }
}
