// ignore_for_file: use_build_context_synchronously

import 'dart:async';
import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:form_field_validator/form_field_validator.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/customSnackbar/customSnackbar.widget.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/models/profile_setup_model.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/register_step_one_usecase.dart';
import 'package:niklaar_fintech_smartrob/features/profile_setup/domain/usecases/register_step_two_usecase.dart';
import 'package:niklaar_fintech_smartrob/core/shared/service%20locator/service_locator.dart';

import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'profile_setup_notifier.g.dart';

@Riverpod(keepAlive: true)
///Notifier for handling everything regarding authentication; including API calls.
class ProfileSetupNotifier extends _$ProfileSetupNotifier {
  late final RegisterStepOneUseCase _registerStepOne;
  late final RegisterStepTwoUseCase _registerStepTwo;
  Timer? _resendTimer;

  @override
  ProfileSetupModel build() {
    _registerStepOne = sl<RegisterStepOneUseCase>();
    _registerStepTwo = sl<RegisterStepTwoUseCase>();

    // Clean up timer when provider is disposed
    ref.onDispose(() {
      _resendTimer?.cancel();
    });

    return ProfileSetupModel(
      emailValidator: MultiValidator([
        RequiredValidator(errorText: 'Email is required'),
        EmailValidator(errorText: 'Enter a valid email address'),
      ]),
      passwordValidator: MultiValidator([
        RequiredValidator(errorText: 'Password is required'),
        MinLengthValidator(
          8,
          errorText: 'Password must be at least 8 characters long',
        ),
        PatternValidator(
          r'(?=.*?[A-Z])',
          errorText: 'Must have an uppercase letter',
        ),
        PatternValidator(
          r'(?=.*?[a-z])',
          errorText: 'Must have a lowercase letter',
        ),
        PatternValidator(r'(?=.*?[0-9])', errorText: 'Must include a number'),
        PatternValidator(
          r'(?=.*?[#?!@$%^&*-])',
          errorText: 'Must have a special character',
        ),
      ]),
      nameValidator: MultiValidator([
        RequiredValidator(errorText: 'Full name is required'),
        MinLengthValidator(
          3,
          errorText: 'Name must be at least 3 characters long',
        ),
        PatternValidator(
          r'^[a-zA-Z\s]+$',
          errorText: 'Name can only contain letters and spaces',
        ),
      ]),
      isLoading: false,
    );
  }

  /// Used to update loading state.
  void setIsLoading(bool condition) {
    state = state.copyWith(isLoading: condition);
  }

  /// function to sign a user up.

  Future<bool> registerStepOne({
    required String firstName,
    required String lastName,
    required String email,
    required String phoneNumber,
    required BuildContext context,
  }) async {
    setIsLoading(true);
    try {
      await _registerStepOne(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
      );

      setIsLoading(false);
      return true;
    } catch (e) {
      setIsLoading(false);
      _handleAuthError(e, context);
      return false;
    }
  }

  Future<bool> registerStepTwo({
    required String username,
    required String password,
    required String passwordConfirmation,
    String? referralCode,
    required BuildContext context,
  }) async {
    setIsLoading(true);
    try {
      await _registerStepTwo(
        username: username,
        password: password,
        passwordConfirmation: passwordConfirmation,
        referralCode: referralCode,
      );

      setIsLoading(false);
      return true;
    } catch (e) {
      setIsLoading(false);
      _handleAuthError(e, context);
      return false;
    }
  }

  /// Handles and prints the error
  /// Returns a map with routing decision:
  /// - 'shouldRouteToLogin': true if should navigate to login
  /// - 'shouldRouteToVerification': true if should navigate to verification
  Map<String, bool> _handleAuthError(Object error, BuildContext context) {
    String? message;
    bool shouldRouteToLogin = false;
    bool shouldRouteToVerification = false;

    if (error is DioException) {
      final responseData = error.response?.data;

      if (responseData is Map<String, dynamic>) {
        final details = responseData['details'];
        final errors = responseData['errors'];
        final rawMessage =
            responseData['message'] ??
            'Connection timed out. Please try again.';

        // Check for is_verified flag in the response
        final isVerified = responseData['is_verified'];
        final data = responseData['data'];
        final dataIsVerified = data is Map<String, dynamic>
            ? data['is_verified']
            : null;
        final verifiedFlag = isVerified ?? dataIsVerified;

        // 1. Use first item from `details` list if available
        if (details is List && details.isNotEmpty) {
          message = details.first.toString();
        }
        // 2. Or use first field-level message from `errors`
        else if (errors is Map && errors.isNotEmpty) {
          final firstEntry = errors.entries.first;
          final firstMessages = firstEntry.value['messages'];
          if (firstMessages is List && firstMessages.isNotEmpty) {
            message = firstMessages.first.toString();
          }
        }
        // 3. Or use fallback messages
        else if (rawMessage == 'Authentication failed') {
          message = 'Login failed. Please try again.';
        } else {
          message = rawMessage;
        }

        // Handle "email already exists" scenario
        final emailAlreadyExists =
            message != null && message.toLowerCase().contains('already exist');

        if (emailAlreadyExists) {
          // If is_verified is false, redirect to verification
          if (verifiedFlag == false) {
            shouldRouteToVerification = true;
            message =
                'Email exists but not verified. Redirecting to verification...';
          }
          // If is_verified is true, redirect to login
          else if (verifiedFlag == true) {
            shouldRouteToLogin = true;
            message =
                'This email is already registered. Redirecting to login...';
          }
          // If no is_verified flag present, redirect to verification (default behavior)
          else {
            shouldRouteToVerification = true;
            message = 'Email exists. Redirecting to verification...';
          }
        }
      }
    } else {
      message = error.toString();
    }

    message ??= 'Something went wrong. Please try again later.';
    CustomSnackBar.error(context, message, duration: 2);

    return {
      'shouldRouteToLogin': shouldRouteToLogin,
      'shouldRouteToVerification': shouldRouteToVerification,
    };
  }
}
