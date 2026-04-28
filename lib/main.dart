import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'onboarding_page.dart';
import 'home_page.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  
  final prefs = await SharedPreferences.getInstance();
  bool isSeen = prefs.getBool('onboarding_seen') ?? false;

  runApp(MyApp(isSeen: isSeen));
}

class MyApp extends StatelessWidget {
  final bool isSeen;
  const MyApp({super.key, required this.isSeen});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: isSeen ? const HomePage() : const OnboardingPage(),
    );
  }
}