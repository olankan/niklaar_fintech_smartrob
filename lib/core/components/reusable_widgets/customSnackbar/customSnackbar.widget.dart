import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:niklaar_fintech_smartrob/core/components/image_constant.dart';
import 'package:niklaar_fintech_smartrob/core/components/reusable_widgets/custom_container/custom_container.widget.dart';

class CustomSnackBar {
  final BuildContext context;
  final String message;
  final Color bgColor;
  final Color textColor;
  final Color borderColor;
  final bool? isError;
  final int? duration;

  CustomSnackBar._({
    required this.context,
    required this.message,
    required this.bgColor,
    required this.textColor,
    required this.borderColor,
    this.isError,
    this.duration,
  });

  static void error(
    BuildContext context,
    String message, {
    bool? isError,
    int? duration,
  }) {
    CustomSnackBar._(
      context: context,
      isError: true,
      message: message,
      bgColor: const Color(0xFF674441),
      textColor: Colors.white,
      borderColor: Colors.transparent,
    )._show(duration: duration);
  }

  static void normal(BuildContext context, String message, {int? duration}) {
    CustomSnackBar._(
      context: context,
      message: message,
      duration: duration,
      isError: false,
      bgColor: Colors.white,
      textColor: Colors.black,
      borderColor: Colors.white,
    )._show(duration: duration);
  }

  static void success(BuildContext context, String message, {int? duration}) {
    CustomSnackBar._(
      isError: false,
      context: context,
      message: message,
      duration: duration,
      bgColor: Colors.white,
      textColor: Colors.black,
      borderColor: Colors.white,
    )._show();
  }

  void _show({int? duration}) {
    final overlay = Overlay.of(context);
    final overlayEntry = OverlayEntry(
      builder: (context) => Positioned(
        top: MediaQuery.of(context).padding.top + 16.h,
        left: 16.w,
        right: 16.w,
        child: Material(
          elevation: isError == true ? 0 : 8,
          color: Colors.transparent,
          child: CustomContainer(
            width: 427.w,
            height: 76.h,
            backgroundColor: bgColor,
            radius: 15.r,
            borderColor: borderColor,
            child: Row(
              children: [
                9.horizontalSpace,
                SvgPicture.asset(
                  ImageConstant.imgLogo,
                  width: 30.w,
                  height: 30.h,
                ),
                11.horizontalSpace,
                Expanded(
                  child: Text(
                    message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w500,
                      color: textColor,
                    ),
                  ),
                ),
                9.horizontalSpace,
              ],
            ),
          ),
        ),
      ),
    );

    overlay.insert(overlayEntry);

    Future.delayed(Duration(seconds: duration ?? 1), () {
      overlayEntry.remove();
    });
  }
}
