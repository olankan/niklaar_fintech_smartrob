import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/home/presentation/pages/home.screen.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class AccountSuccessScreen extends StatelessWidget {
  static const path = '/account-success';
  const AccountSuccessScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 24.w),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    70.verticalSpace,
                    CustomContainer(
                      width: 44.w,
                      height: 44.h,
                      backgroundColor: const Color(0xff00AEEF),
                      radius: 22.r,
                      child: Center(
                        child: Icon(
                          Icons.check,
                          color: Colors.white,
                          size: 30.r,
                        ),
                      ),
                    ),
                    24.verticalSpace,
                    Text(
                      'Account Created',
                      style: AppTextTheme.semiBold20x6.copyWith(
                        color: Colors.black,
                        fontSize: 24.sp,
                      ),
                    ),
                    16.verticalSpace,
                    Text(
                      'Congratulations! Your Niklaar account has\nsuccessfully been created.',
                      textAlign: TextAlign.center,
                      style: AppTextTheme.regular14x4.copyWith(
                        color: Colors.black,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: () {
                    context.go(HomeScreen.path);
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: primaryColor,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Go to Home',
                    style: AppTextTheme.semiBold16x6.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
              32.verticalSpace,
            ],
          ),
        ),
      ),
    );
  }
}
