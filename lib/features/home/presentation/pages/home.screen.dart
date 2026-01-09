import 'package:flutter/material.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';

/// The main dashboard screen of the application.
///
/// Displayed after successful authentication using [HomeScreen.path] ('/home').
class HomeScreen extends StatelessWidget {
  static const path = '/home';

  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Center(
        child: Text(
          'Welcome Home',
          style: AppTextTheme.semiBold20x6.copyWith(color: Colors.black),
        ),
      ),
    );
  }
}
