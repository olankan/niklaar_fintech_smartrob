import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';

/// A widget representing a single slide in the onboarding flow.
///
/// Displays a title, description, and an illustrative image.
class ReusableOnboardingPage extends StatelessWidget {
  const ReusableOnboardingPage({
    super.key,
    required this.title,
    required this.description,
    required this.imageUrl,
  });

  final String title;
  final String description;
  final String imageUrl;
  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Column(
          children: [
            Text(
              title,
              textAlign: TextAlign.center,
              style: AppTextTheme.bold32x8.copyWith(
                color: Colors.white,
                height: 1.2,
              ),
            ),
            17.verticalSpace,
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 26.0.w),
              child: Text(
                description,
                textAlign: TextAlign.center,
                style: AppTextTheme.regular16x4.copyWith(
                  color: Colors.white.withOpacity(0.9),
                  height: 1.5,
                ),
              ),
            ),
          ],
        ),
        const Spacer(),
        // 44.verticalSpace,
        Image.asset(imageUrl, width: 720.w, height: 518.h, fit: BoxFit.cover),
      ],
    );
  }
}
