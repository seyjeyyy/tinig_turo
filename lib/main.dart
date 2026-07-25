import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'screens/dashboard_screen.dart';
import 'screens/assessment_screen.dart';
import 'screens/feedback_screen.dart';
import 'screens/gradebook_screen.dart';
import 'utils/app_theme.dart';

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // Lock orientation to landscape only
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.landscapeLeft,
    DeviceOrientation.landscapeRight,
  ]).then((_) {
    runApp(const TinigTuroApp());
  });
}

class TinigTuroApp extends StatelessWidget {
  const TinigTuroApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tinig Turo - Reading Adventure',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
      initialRoute: '/',
      routes: {
        '/': (context) => const DashboardScreen(),
        '/assessment': (context) => const AssessmentScreen(),
        '/feedback': (context) => const FeedbackScreen(),
        '/gradebook': (context) => const GradebookScreen(),
      },
    );
  }
}