import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/customSnackbar/customSnackbar.widget.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/select_country.screen.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:niklaar_fintech_smartrob/features/Onboarding/presentation/providers/onboarding_notifier.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class FinalOnboardingPage extends ConsumerStatefulWidget {
  const FinalOnboardingPage({super.key});

  @override
  ConsumerState<FinalOnboardingPage> createState() =>
      _FinalOnboardingPageState();
}

class _FinalOnboardingPageState extends ConsumerState<FinalOnboardingPage>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _fadeAnimation;
  late Animation<Offset> _slideAnimation;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 800),
    );

    _fadeAnimation = Tween<double>(
      begin: 0.0,
      end: 1.0,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 0.5), // Start slightly below
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    // Start animation immediately when widget is built
    _controller.forward();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        32.verticalSpace,
        // Logo
        SvgPicture.asset(
          ImageConstant.imgFullLogo,
          width: 178.w,
          height: 35.h,
          colorFilter: const ColorFilter.mode(Colors.white, BlendMode.srcIn),
        ),
        const Spacer(),
        // Image
        Stack(
          children: [
            Image.asset(
              ImageConstant
                  .imgOnboarding4, // Using imgOnboarding1 as placeholder for lady image
              width: 720.w,
              height: 590.h,
              fit: BoxFit.cover,
            ),
            Positioned(
              child: Padding(
                padding: EdgeInsets.only(
                  left: 24.w,
                  right: 24.w,
                  top: ScreenUtil().screenHeight * 0.5,
                ),
                child: SlideTransition(
                  position: _slideAnimation,
                  child: FadeTransition(
                    opacity: _fadeAnimation,
                    child: Column(
                      children: [
                        GestureDetector(
                          onTap: () async {
                            await ref
                                .read(onboardingNotifierProvider.notifier)
                                .completeOnboarding();
                            if (context.mounted) {
                              context.push(SelectCountryScreen.path);
                            }
                          },
                          child: CustomContainer(
                            height: 56.h,
                            width: double.infinity,
                            backgroundColor: Colors.white,
                            radius: 16.r,
                            child: Center(
                              child: Text(
                                'Create an account',
                                style: AppTextTheme.bold16x7.copyWith(
                                  color: primaryColor,
                                ),
                              ),
                            ),
                          ),
                        ),
                        16.verticalSpace,
                        GestureDetector(
                          onTap: () async {
                            await ref
                                .read(onboardingNotifierProvider.notifier)
                                .completeOnboarding();
                            if (context.mounted) {
                              CustomSnackBar.normal(context, 'Coming Soon...');
                            }
                          },
                          child: Text(
                            'Sign in',
                            style: AppTextTheme.bold16x7.copyWith(
                              color: Colors.white,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
            50.verticalSpace,
          ],
        ),
      ],
    );
  }
}
