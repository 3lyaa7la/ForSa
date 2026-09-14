import 'package:flutter/material.dart';

import 'screens/home_page.dart';
import 'screens/target_job_page.dart';
import 'screens/job_details_page.dart';
import 'screens/profile_page.dart';

void main() {
  runApp(const ForSaApp());
}

class ForSaApp extends StatelessWidget {
  const ForSaApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      title: 'ForSa',

      theme: ThemeData(
        fontFamily: 'Arial',
        scaffoldBackgroundColor: const Color(0xFFF8FBFA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F6B),
        ),
      ),

      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },

      initialRoute: '/',

      routes: {
        '/': (context) => const HomePage(),
        '/profile': (context) => const ProfilePage(),
        '/targetJob': (context) => const TargetJobPage(),
        '/jobDetails': (context) => const JobDetailsPage(),
      },
    );
  }
}