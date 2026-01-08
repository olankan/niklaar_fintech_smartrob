import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/create_password.screen.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class UsernameScreen extends StatefulWidget {
  static const path = '/username';
  const UsernameScreen({super.key});

  @override
  State<UsernameScreen> createState() => _UsernameScreenState();
}

class _UsernameScreenState extends State<UsernameScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _referralController = TextEditingController();

  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _usernameController.addListener(_updateButtonState);
    // Referral code is optional
  }

  void _updateButtonState() {
    setState(() {
      _isButtonEnabled = _usernameController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _usernameController.removeListener(_updateButtonState);
    _usernameController.dispose();
    _referralController.dispose();
    super.dispose();
  }

  Widget _buildStepIndicator(
    String text, {
    bool isActive = false,
    bool isCompleted = false,
  }) {
    return Expanded(
      child: CustomContainer(
        height: 38.h,
        leftMargin: 4.w,
        rightMargin: 4.w,
        backgroundColor: (isActive || isCompleted)
            ? const Color(0xff1D1D1D)
            : Colors.white,
        radius: 20.r,
        borderColor: (isActive || isCompleted)
            ? Colors.transparent
            : Colors.grey.shade300,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                text,
                style: AppTextTheme.regular12x4.copyWith(
                  color: (isActive || isCompleted)
                      ? Colors.white
                      : Colors.grey.shade400,
                  fontWeight: (isActive || isCompleted)
                      ? FontWeight.w600
                      : FontWeight.w400,
                ),
              ),
              if (isCompleted) ...[
                4.horizontalSpace,
                Icon(Icons.check, color: const Color(0xff0D9AFF), size: 14.r),
              ],
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    String? Function(String?)? validator,
    TextInputType keyboardType = TextInputType.text,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextTheme.regular14x4.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        8.verticalSpace,
        TextFormField(
          controller: controller,
          validator: validator,
          keyboardType: keyboardType,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextTheme.regular14x4.copyWith(
              color: Colors.grey.shade300,
            ),
            filled: true,
            fillColor: Colors.white,
            contentPadding: EdgeInsets.symmetric(
              horizontal: 16.w,
              vertical: 14.h,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: Colors.grey.shade300),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: BorderSide(color: primaryColor),
            ),
            errorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Colors.red),
            ),
            focusedErrorBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(8.r),
              borderSide: const BorderSide(color: Colors.red),
            ),
          ),
          style: AppTextTheme.regular14x4.copyWith(color: Colors.black),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
 backgroundColor: Colors.white,
        shadowColor: Colors.white,
        foregroundColor: Colors.white,
        surfaceTintColor: Colors.white,        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: SvgPicture.asset(ImageConstant.imgLogo, height: 28.h),
        actions: [
          TextButton(
            onPressed: () => context.go('/login-screen'),
            child: Text(
              'Sign In',
              style: AppTextTheme.regular14x4.copyWith(
                color: const Color(0xff00AEEF),
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          8.horizontalSpace,
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: EdgeInsets.symmetric(horizontal: 24.w),
                child: Form(
                  key: _formKey,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      24.verticalSpace,
                      Text(
                        'Let’s get you started',
                        style: AppTextTheme.semiBold20x6.copyWith(
                          color: Colors.black,
                        ),
                      ),
                      8.verticalSpace,
                      Text(
                        'Enter your details and create a password\nto set up your account',
                        textAlign: TextAlign.center,
                        style: AppTextTheme.regular14x4.copyWith(
                          color: Colors.black,
                          height: 1.5,
                        ),
                      ),
                      24.verticalSpace,

                      // Steps Indicator
                      Row(
                        children: [
                          _buildStepIndicator('Basic Info', isCompleted: true),
                          _buildStepIndicator('Username', isActive: true),
                          _buildStepIndicator('Password'),
                        ],
                      ),
                      32.verticalSpace,

                      // Form
                      _buildTextField(
                        label: 'Your Preferred Username',
                        hint: '@username',
                        controller: _usernameController,
                        validator: RequiredValidator(
                          errorText: 'Username is required',
                        ).call,
                        keyboardType: TextInputType.text,
                      ),
                      16.verticalSpace,
                      _buildTextField(
                        label: 'Referral code (Optional)',
                        hint: 'Optional',
                        controller: _referralController,
                        validator: null, // Optional
                        keyboardType: TextInputType.text,
                      ),

                      32.verticalSpace,
                    ],
                  ),
                ),
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(24.w, 16.h, 24.w, 32.h),
              child: SizedBox(
                width: double.infinity,
                height: 56.h,
                child: ElevatedButton(
                  onPressed: _isButtonEnabled
                      ? () {
                          if (_formKey.currentState!.validate()) {
                            context.push(
                              CreatePasswordScreen.path,
                              extra: {
                                'username': _usernameController.text,
                                'referralCode': _referralController.text,
                              },
                            );
                          }
                        }
                      : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isButtonEnabled
                        ? primaryColor
                        : const Color(0xffB5BCC9),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(16.r),
                    ),
                    elevation: 0,
                  ),
                  child: Text(
                    'Continue',
                    style: AppTextTheme.semiBold16x6.copyWith(
                      color: Colors.white,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
