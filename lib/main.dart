import 'package:flutter/material.dart';
import 'screens/login_email_screen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Auth App',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: const Color(0xFF0066FF),
        scaffoldBackgroundColor: Colors.white,
        fontFamily: 'Raleway'
      ),
      home: const LoginScreen(),
    );
  }
}