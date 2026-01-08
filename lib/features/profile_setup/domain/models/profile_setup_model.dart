import 'package:form_field_validator/form_field_validator.dart';

class ProfileSetupModel {
  final MultiValidator emailValidator;
  final MultiValidator passwordValidator;
  final MultiValidator nameValidator;
  final bool isLoading;
  final int resendCountdown;
  final bool canResendOtp;

  ProfileSetupModel({
    required this.emailValidator,
    required this.isLoading,
    required this.passwordValidator,
    required this.nameValidator,
    this.resendCountdown = 0,
    this.canResendOtp = true,
  });

  ProfileSetupModel copyWith({
    MultiValidator? emailValidator,
    MultiValidator? passwordValidator,
    MultiValidator? nameValidator,
    bool? isLoading,
    int? resendCountdown,
    bool? canResendOtp,
  }) {
    return ProfileSetupModel(
      emailValidator: emailValidator ?? this.emailValidator,
      isLoading: isLoading ?? this.isLoading,
      passwordValidator: passwordValidator ?? this.passwordValidator,
      nameValidator: nameValidator ?? this.nameValidator,
      resendCountdown: resendCountdown ?? this.resendCountdown,
      canResendOtp: canResendOtp ?? this.canResendOtp,
    );
  }
}
