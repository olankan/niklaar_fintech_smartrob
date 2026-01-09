import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';

import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/presentation/widgets/final_onboarding_page.dart';
import 'package:niklaar_fintech_smartrob/features/onboarding/presentation/widgets/reusableOnboardingPage.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';

/// The primary screen for user onboarding.
///
/// detailed flow:
/// 1. Displays a [PageView] with 4 informational slides and 1 final action slide.
/// 2. Uses animations to hide specific UI elements (like "SKIP" and indicators)
///    when reaching the final page.
/// 3. Manages navigation logic via [GoRouter] or [Navigator] pop.
class MainOnboardingScreen extends StatelessWidget {
  MainOnboardingScreen({super.key});
  static final path = '/onboarding';
  final PageController _controller = PageController();
  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvoked: (didPop) async {
        if (didPop) {
          return SystemNavigator.pop();
        }
        // SystemNavigator.pop();
      },
      child: AnnotatedRegion<SystemUiOverlayStyle>(
        value: const SystemUiOverlayStyle(
          statusBarColor: Colors.transparent, // Transparent status bar
          statusBarIconBrightness:
              Brightness.light, // White icons for dark background
          statusBarBrightness: Brightness.dark, // For iOS (white icons)
        ),
        child: Scaffold(
          backgroundColor: Colors.white, // Transparent to show gradient
          body: CustomContainer(
            height: double.infinity,
            width: double.infinity,
            gradient: const LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                Color(0xff0593d9), // 0xff1F3769
                primaryColor, // Lighter blue at bottom
              ],
            ),
            child: SafeArea(
              bottom: false,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  Column(
                    children: [
                      32.verticalSpace,
                      // SKIP Button - Hide on last page
                      // Uses [AnimatedBuilder] to listen to scroll updates
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          final page = _controller.hasClients
                              ? (_controller.page ?? 0.0)
                              : 0.0;
                          // Hide earlier to avoid overlap
                          final isLastPage = page >= 3.5;

                          // Fade out the SKIP button on the last page.
                          return AnimatedOpacity(
                            opacity: isLastPage ? 0.0 : 1.0,
                            duration: const Duration(milliseconds: 300),
                            child: IgnorePointer(
                              ignoring: isLastPage,
                              child: Align(
                                alignment: Alignment.centerRight,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(
                                    horizontal: 26.0.w,
                                  ),
                                  child: GestureDetector(
                                    onTap: () {
                                      if (_controller.hasClients) {
                                        _controller.animateToPage(
                                          4, // Go to last page
                                          duration: const Duration(
                                            milliseconds: 300,
                                          ),
                                          curve: Curves.easeInOut,
                                        );
                                      }
                                    },
                                    child: Text(
                                      'SKIP',
                                      style: AppTextTheme.regular13x4.copyWith(
                                        color: Colors.white,
                                        fontWeight: FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          );
                        },
                      ),
                      40.verticalSpace,
                      // PageView (taking up space)
                      Expanded(
                        child: PageView(
                          controller: _controller,
                          scrollDirection: Axis.horizontal,
                          children: [
                            ReusableOnboardingPage(
                              title: 'Borderless Payments, Instant Transfers',
                              description:
                                  'Enjoy seamless money transfers and hassle-free transactions.',
                              imageUrl: ImageConstant.imgOnboarding1,
                            ),
                            ReusableOnboardingPage(
                              title: 'Discover & Share the Best Deals',
                              description:
                                  'Explore amazing deals or share your own with the community',
                              imageUrl: ImageConstant.imgOnboarding2,
                            ),
                            ReusableOnboardingPage(
                              title: 'Unlock Exclusive Discounts',
                              description:
                                  'Get more visibility and increase sales by listing on influencer pages on the discount markert',
                              imageUrl: ImageConstant.imgOnboarding3,
                            ),
                            ReusableOnboardingPage(
                              title: 'Build & Track Your Credit Score',
                              description:
                                  'Stay credible and trustworthy by shopping, reviewing, and engaging with deals.',
                              imageUrl: ImageConstant.imgOnboarding4,
                            ),
                            // 5th Page
                            const FinalOnboardingPage(),
                          ],
                        ),
                      ),
                    ],
                  ),

                  // Bottom Controls (Indicators & Buttons) - Hide on last page
                  AnimatedBuilder(
                    animation: _controller,
                    builder: (context, child) {
                      final page = _controller.hasClients
                          ? (_controller.page ?? 0.0)
                          : 0.0;
                      final isLastPage = page >= 3.5;

                      return AnimatedPositioned(
                        duration: const Duration(milliseconds: 300),
                        bottom: isLastPage ? -200 : 60.h, // Slide out
                        left: 0,
                        right: 0,
                        child: AnimatedOpacity(
                          duration: const Duration(milliseconds: 300),
                          opacity: isLastPage ? 0.0 : 1.0,
                          child: Column(
                            children: [
                              // Page Indicator
                              SmoothPageIndicator(
                                controller: _controller,
                                count: 5, // Total 5 pages
                                effect: ExpandingDotsEffect(
                                  dotHeight: 7.h,
                                  dotWidth: 8.w,
                                  dotColor: Color(0xFFACDCF5),
                                  activeDotColor: primaryColor,
                                  spacing: 6.r,
                                  expansionFactor: 4,
                                ),
                              ),
                              32.verticalSpace,
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
