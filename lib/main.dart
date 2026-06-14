import 'package:bmi_calculetor/core/app_colors.dart';
import 'package:bmi_calculetor/presentetion/screens/splash_screen.dart';
import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: SplashScreen(),
      debugShowCheckedModeBanner: false,
      title: 'BMI Calculator',

      theme: ThemeData(
        inputDecorationTheme: InputDecorationThemeData(
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10)
            ),
          fillColor: Colors.white,
          filled: true
        )
      ),
    );
  }
}
