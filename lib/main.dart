import 'package:flutter/material.dart';
import 'package:final_project/Ui/splashScreen.dart';
import 'package:final_project/Ui/Onboarding.dart';
import 'package:final_project/Ui/LogInScreen.dart';
import 'package:final_project/Ui/SignUp.dart';
import 'package:final_project/Ui/NotificationScreen.dart';
import 'package:final_project/Ui/HomeScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.light(),
      darkTheme: ThemeData.dark(),
      themeMode: .system ,
      home: Splashscreen(),
    );
  }
}