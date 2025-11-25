import 'package:flutter/material.dart';
import 'package:workoutapp/screens/splash.screen.dart';
import 'screens/home_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final neonGreen = const Color(0xFF9CFF3B);

    return MaterialApp(
      title: 'Fitness Workout App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark().copyWith(
        scaffoldBackgroundColor: const Color(0xFF070707),
        primaryColor: neonGreen,
        colorScheme: ColorScheme.dark().copyWith(
          primary: neonGreen,
        ),
        textTheme: ThemeData.dark().textTheme.apply(
              bodyColor: Colors.white,
              displayColor: Colors.white,
            ),
      ),
      home: const SplashScreen(),
    );
  }
}