import 'package:flutter/material.dart';
import 'package:izilifeapp/dashboard_page.dart';
import 'package:izilifeapp/history_page.dart';
import 'package:izilifeapp/home_page.dart';
import 'package:izilifeapp/profile_page.dart';
import 'package:izilifeapp/send_money_page.dart';
import 'splash_screen.dart';
import 'onboarding_screen.dart';
import 'login_page.dart';
import 'signup_page.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'IzilifePay',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xFF0084FF)),
        useMaterial3: false,
      ),
      // premier écran : splash
      home: SplashScreen(),
      routes: {
        '/onboarding': (context) => OnboardingScreen(),
        '/login': (context) => LoginPage(),
        '/signup': (context) => SignupPage(),
        '/dashboard': (context) => const DashboardPage(),
        '/home': (context) => const HomePage(),
        '/send': (context) => const SendMoneyPage(),
        '/history': (context) => const HistoryPage(),
        '/profile': (context) => const ProfilePage(),
      },
    );
  }
}
