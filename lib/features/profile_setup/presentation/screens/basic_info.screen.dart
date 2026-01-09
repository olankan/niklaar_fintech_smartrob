import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:go_router/go_router.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/customSnackbar/customSnackbar.widget.dart';
import 'package:niklaar_fintech_smartrob/core/theme/app_text_theme.dart';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/providers/notifiers/profile_setup_notifier.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/presentation/screens/username.screen.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

/// Screen for collecting basic user information (Name, Email, Phone).
///
/// This is the first step in the registration process. It validates inputs
/// and enables the "Continue" button only when the form is valid.
class BasicInfoScreen extends ConsumerStatefulWidget {
  static const path = '/basic-info';
  const BasicInfoScreen({super.key});

  @override
  ConsumerState<BasicInfoScreen> createState() => _BasicInfoScreenState();
}

class _BasicInfoScreenState extends ConsumerState<BasicInfoScreen> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();

  bool _isButtonEnabled = false;

  @override
  void initState() {
    super.initState();
    _firstNameController.addListener(_updateButtonState);
    _lastNameController.addListener(_updateButtonState);
    _emailController.addListener(_updateButtonState);
    _phoneController.addListener(_updateButtonState);
  }

  void _updateButtonState() {
    setState(() {
      _isButtonEnabled =
          _firstNameController.text.isNotEmpty &&
          _lastNameController.text.isNotEmpty &&
          _emailController.text.isNotEmpty &&
          _phoneController.text.isNotEmpty;
    });
  }

  @override
  void dispose() {
    _firstNameController.dispose();
    _lastNameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    super.dispose();
  }

  Widget _buildStepIndicator(String text, {bool isActive = false}) {
    return Expanded(
      child: CustomContainer(
        height: 38.h,
        leftMargin: 4.w,
        rightMargin: 4.w,
        backgroundColor: isActive ? const Color(0xff1D1D1D) : Colors.white,
        radius: 20.r,
        borderColor: isActive ? Colors.transparent : Colors.grey.shade300,
        child: Center(
          child: Text(
            text,
            style: AppTextTheme.regular12x4.copyWith(
              color: isActive ? Colors.white : Colors.grey.shade400,
              fontWeight: isActive ? FontWeight.w600 : FontWeight.w400,
            ),
          ),
        ),
      ),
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
                          color: Colors.black,
                          height: 1.5,
                        ),
                      ),
                      24.verticalSpace,

                      // Steps Indicator
                      Row(
                        children: [
                          _buildStepIndicator('Basic Info', isActive: true),
                          _buildStepIndicator('Username'),
                          _buildStepIndicator('Password'),
                        ],
                      ),
                      32.verticalSpace,

                      // Form
                      buildTextField(
                        label: 'First Name',
                        hint: 'Stephen',
                        controller: _firstNameController,
                        validator: RequiredValidator(
                          errorText: 'First name is required',
                        ).call,
                        keyboardType: TextInputType.name,
                      ),
                      16.verticalSpace,
                      buildTextField(
                        label: 'Last Name',
                        hint: 'Reign',
                        controller: _lastNameController,
                        validator: RequiredValidator(
                          errorText: 'Last name is required',
                        ).call,
                        keyboardType: TextInputType.name,
                      ),
                      16.verticalSpace,
                      buildTextField(
                        label: 'Email Address',
                        hint: 'stephenreign@gmail.com',
                        controller: _emailController,
                        validator: MultiValidator([
                          RequiredValidator(errorText: 'Email is required'),
                          EmailValidator(
                            errorText: 'Enter a valid email address',
                          ),
                        ]).call,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      16.verticalSpace,
                      buildTextField(
                        label: 'Phone Number',
                        hint: '000000000000',
                        controller: _phoneController,
                        validator: RequiredValidator(
                          errorText: 'Phone number is required',
                        ).call,
                        keyboardType: TextInputType.phone,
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
                            final success = await ref
                                .read(profileSetupNotifierProvider.notifier)
                                .registerStepOne(
                                  firstName: _firstNameController.text,
                                  lastName: _lastNameController.text,
                                  email: _emailController.text,
                                  phoneNumber: _phoneController.text,
                                  context: context,
                                );
                            if (success) {
                              context.push(UsernameScreen.path);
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

  Widget buildTextField({
    required String label,
    required String hint,
    required TextEditingController controller,
    required String? Function(String?) validator,
    TextInputType keyboardType = TextInputType.text,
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
          validator: validator,
          keyboardType: keyboardType,
          autovalidateMode: AutovalidateMode.onUserInteraction,
          decoration: InputDecoration(
            hintText: hint,
            hintStyle: AppTextTheme.regular14x4.copyWith(
              color: Color(0xff1e1e1e).withValues(alpha: 0.2),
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
