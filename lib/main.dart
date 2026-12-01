import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'screens/onboarding_page.dart';
import 'screens/profile_page.dart';
import 'screens/home_page.dart';
import 'screens/target_job_page.dart';
import 'screens/job_details_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Load API Key
  await dotenv.load(fileName: ".env");

  // Check profile completion status
  final prefs = await SharedPreferences.getInstance();
  final bool isProfileCompleted =
      prefs.getBool('isProfileCompleted') ?? false;

  runApp(
    ForSaApp(isProfileCompleted: isProfileCompleted),
  );
}

class ForSaApp extends StatelessWidget {
  final bool isProfileCompleted;

  const ForSaApp({super.key, required this.isProfileCompleted});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ForSa - فرصة',
      debugShowCheckedModeBanner: false,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child!,
        );
      },
      theme: ThemeData(
        scaffoldBackgroundColor: const Color(0xFFF7FAF9),
        primaryColor: const Color(0xFF087F6B),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF087F6B),
          primary: const Color(0xFF087F6B),
        ),
        useMaterial3: true,
      ),

      // التوجيه الذكي المباشر بدون شاشة وسيطة
      initialRoute: isProfileCompleted ? '/home' : '/onboarding',

      routes: {
        '/onboarding': (context) => const OnboardingPage(),
        '/profile': (context) => const ProfilePage(),
        '/home': (context) => const HomePage(),
        '/targetJob': (context) => const TargetJobPage(),
        '/jobDetails': (context) => const JobDetailsPage(),
      },
    );
  }
}