import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/presentation/pages/onboarding.screen.dart';
import 'package:flutter/services.dart';

/// The initial screen displayed when the app launches.
///
/// Use this screen to perform startup tasks such as:
/// - Checking authentication status.
/// - Pre-loading data.
/// - Determining initial navigation (Onboarding vs. Home).
class SplashScreen extends ConsumerStatefulWidget {
  static const path = '/splash-screen';
  const SplashScreen({super.key});

  @override
  ConsumerState<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends ConsumerState<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _handleRedirection();
  }

  Future<void> _handleRedirection() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;
    context.go(MainOnboardingScreen.path);
  }

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light, // iOS
      ),
      child: Scaffold(
        backgroundColor: Colors.white,
        body: Center(
          child: SvgPicture.asset(
            ImageConstant.imgFullLogo2,
            width: 246.w,
            height: 49.h,
          ),
        ),
      ),
    );
  }
}
