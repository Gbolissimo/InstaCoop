import 'package:flutter/material.dart';
import 'package:instacoop/screens/auths/login_screen.dart';
// 1. IMPORT YOUR LOGIN SCREEN HERE
// Replace 'your_project_name' with your actual Flutter project name

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Cooperative Management App',
      debugShowCheckedModeBanner: false, // Hides the debug banner for a cleaner look
      theme: ThemeData(
        // Modernized theme colors to match the login screen aesthetic
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF0F172A), // Premium Navy
          primary: const Color(0xFF0F172A),
        ),
        useMaterial3: true,
      ),
      // 2. SET THE LOGIN SCREEN AS THE HOME PAGE
      home: LoginScreen(),
    );
  }
}