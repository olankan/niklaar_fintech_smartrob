import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/customSnackbar/customSnackbar.widget.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/providers/notifiers/profile_setup_notifier.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/account_success.screen.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class CreatePasswordScreen extends ConsumerStatefulWidget {
  static const path = '/create-password';
  final Map<String, dynamic>? extra;

  const CreatePasswordScreen({super.key, this.extra});

  @override
  ConsumerState<CreatePasswordScreen> createState() =>
      _CreatePasswordScreenState();
}

class _CreatePasswordScreenState extends ConsumerState<CreatePasswordScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();
  bool _isButtonEnabled = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;

  @override
  void initState() {
    super.initState();
    _passwordController.addListener(_updateButtonState);
    _confirmPasswordController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    setState(() {
      _isButtonEnabled =
          _passwordController.text.isNotEmpty &&
          _confirmPasswordController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _passwordController.dispose();
    _confirmPasswordController.dispose();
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

  Widget _buildPasswordField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?) validator,
    required bool obscureText,
    required VoidCallback onToggleVisibility,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextTheme.medium14x5.copyWith(
            color: Colors.black,
            fontWeight: FontWeight.w500,
          ),
        ),
        8.verticalSpace,
        TextFormField(
          controller: controller,
          obscureText: obscureText,
          validator: validator,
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
            suffixIcon: IconButton(
              icon: Icon(
                obscureText ? Icons.visibility_off : Icons.visibility,
                color: Colors.grey.shade400,
              ),
              onPressed: onToggleVisibility,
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
        surfaceTintColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.black),
          onPressed: () => context.pop(),
        ),
        centerTitle: true,
        title: SvgPicture.asset(ImageConstant.imgLogo, height: 28.h),
        actions: [
          TextButton(
            onPressed: () =>  CustomSnackBar.normal(context, 'Coming Soon...'),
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
                          color: Colors.grey.shade600,
                          height: 1.5,
                        ),
                      ),
                      24.verticalSpace,

                      // Steps Indicator
                      Row(
                        children: [
                          _buildStepIndicator(
                            'Basic Info',
                            isCompleted: true,
                          ), // Corrected to show previous steps as completed
                          _buildStepIndicator(
                            'Username',
                            isCompleted: true,
                          ), // Corrected to show previous steps as completed
                          _buildStepIndicator('Password', isActive: true),
                        ],
                      ),
                      32.verticalSpace,

                      // Form
                      _buildPasswordField(
                        label: 'Create Password',
                        hint: '**********',
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        onToggleVisibility: () {
                          setState(() {
                            _obscurePassword = !_obscurePassword;
                          });
                        },
                        validator: MultiValidator([
                          RequiredValidator(errorText: 'Password is required'),
                          MinLengthValidator(
                            8,
                            errorText:
                                'Password must be at least 8 digits long',
                          ),
                        ]).call,
                      ),
                      8.verticalSpace,
                      Align(
                        alignment: Alignment.centerLeft,
                        child: Text(
                          'Must be at least 8 characters.',
                          style: AppTextTheme.regular12x4.copyWith(
                            color: Colors.grey.shade500,
                          ),
                        ),
                      ),
                      16.verticalSpace,
                      _buildPasswordField(
                        label: 'Confirm Password',
                        hint: '**********',
                        controller: _confirmPasswordController,
                        obscureText: _obscureConfirmPassword,
                        onToggleVisibility: () {
                          setState(() {
                            _obscureConfirmPassword = !_obscureConfirmPassword;
                          });
                        },
                        validator: (val) {
                          if (val == null || val.isEmpty) {
                            return 'Confirm password is required';
                          }
                          if (val != _passwordController.text) {
                            return 'Passwords do not match';
                          }
                          return null;
                        },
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
                      ? () async {
                          if (_formKey.currentState!.validate()) {
                            final username = widget.extra?['username'] ?? '';
                            final referralCode = widget.extra?['referralCode'];

                            final success = await ref
                                .read(profileSetupNotifierProvider.notifier)
                                .registerStepTwo(
                                  username: username,
                                  password: _passwordController.text,
                                  passwordConfirmation:
                                      _confirmPasswordController.text,
                                  referralCode: referralCode,
                                  context: context,
                                );

                            if (success) {
                              context.go(AccountSuccessScreen.path);
                            }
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
                  child: ref.watch(profileSetupNotifierProvider).isLoading
                      ? SizedBox(
                          height: 24.h,
                          width: 24.h,
                          child: const CircularProgressIndicator(
                            color: Colors.white,
                            strokeWidth: 2.5,
                          ),
                        )
                      : Text(
                          'Create account',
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
