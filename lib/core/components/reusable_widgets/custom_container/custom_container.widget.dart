import 'dart:ui'; // Needed for ImageFilter
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:niklaar_fintech_smartrob/core/components/constants.dart';

class CustomContainer extends StatelessWidget {
  const CustomContainer({
    super.key,
    this.height,
    this.width,
    this.leftMargin,
    this.rightMargin,
    this.backgroundColor,
    this.radius,
    this.borderColor,
    this.gradient,
    this.child,
    this.borderWidth,
    this.wantBoxShadow = false,
    this.onTap,
    this.padding,
    this.imagePath,
    this.boxShadow,
    this.blurSigmaX,
    this.blurSigmaY,
    this.customBorderRadius,
    this.topMargin,
    this.bottomMargin,
    this.isLoading = false,
    this.useInkWell = true,
  });

  final double? height;
  final double? width;
  final double? borderWidth;
  final Color? backgroundColor;
  final double? radius;
  final BorderRadius? customBorderRadius;
  final Color? borderColor;
  final Widget? child;
  final Gradient? gradient;
  final double? leftMargin;
  final double? topMargin;
  final List<BoxShadow>? boxShadow;
  final double? bottomMargin;
  final double? rightMargin;
  final EdgeInsetsGeometry? padding;
  final bool? wantBoxShadow;
  final Function()? onTap;
  final String? imagePath;
  final double? blurSigmaX;
  final double? blurSigmaY;
  final bool isLoading;
  final bool useInkWell;

  /// Factory that omits width
  factory CustomContainer.noWidth({
    Key? key,
    double? height,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    double? radius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    bool? wantBoxShadow = false,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      height: height,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor,
      radius: radius,
      borderColor: borderColor,
      gradient: gradient,
      child: child,
      wantBoxShadow: wantBoxShadow,
      onTap: onTap,
      padding: padding,
      imagePath: imagePath,
    );
  }

  /// Factory that omits width
  factory CustomContainer.noHeight({
    Key? key,
    double? width,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    double? radius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    bool? wantBoxShadow = false,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      width: width,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor,
      radius: radius,
      borderColor: borderColor,
      gradient: gradient,
      child: child,
      wantBoxShadow: wantBoxShadow,
      onTap: onTap,
      padding: padding,
      imagePath: imagePath,
    );
  }

  /// Factory that omits both height and width
  factory CustomContainer.noDimension({
    Key? key,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    double? radius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    bool? wantBoxShadow = false,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      imagePath: imagePath,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor,
      radius: radius,
      borderColor: borderColor,
      gradient: gradient,
      child: child,
      wantBoxShadow: wantBoxShadow,
      onTap: onTap,
      padding: padding,
      useInkWell: useInkWell,
    );
  }

  /// Factory for blurred background
  factory CustomContainer.withBlur({
    Key? key,
    double? height,
    double? width,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    double? radius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    double blurSigmaX = 2.1,
    double blurSigmaY = 2.1,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      height: height,
      width: width,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor?.withOpacity(0.5),
      radius: radius,
      borderColor: borderColor,
      gradient: gradient,
      child: child,
      onTap: onTap,
      padding: padding,
      imagePath: imagePath,
      blurSigmaX: blurSigmaX,
      blurSigmaY: blurSigmaY,
    );
  }

  /// Factory with custom BorderRadius and optional blur
  factory CustomContainer.withSeparateRadiusAndBlur({
    Key? key,
    double? height,
    double? width,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    BorderRadius? customBorderRadius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    bool? wantBoxShadow = false,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    double blurSigmaX = 2.1,
    double blurSigmaY = 2.1,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      height: height,
      width: width,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor?.withOpacity(0.5),
      customBorderRadius: customBorderRadius,
      borderColor: borderColor,
      gradient: gradient,
      child: child,
      wantBoxShadow: wantBoxShadow,
      onTap: onTap,
      padding: padding,
      imagePath: imagePath,
      blurSigmaX: blurSigmaX,
      blurSigmaY: blurSigmaY,
    );
  }

  /// Factory with custom BorderRadius and optional blur
  factory CustomContainer.withSeparateRadius({
    Key? key,
    double? height,
    double? width,
    double? leftMargin,
    double? rightMargin,
    Color? backgroundColor,
    BorderRadius? customBorderRadius,
    Color? borderColor,
    Gradient? gradient,
    Widget? child,
    bool? wantBoxShadow = false,
    Function()? onTap,
    EdgeInsetsGeometry? padding,
    String? imagePath,
    bool useInkWell = true,
  }) {
    return CustomContainer(
      key: key,
      height: height,
      width: width,
      leftMargin: leftMargin,
      rightMargin: rightMargin,
      backgroundColor: backgroundColor?.withOpacity(0.5),
      customBorderRadius: customBorderRadius,
      borderColor: borderColor,
      gradient: gradient,
      wantBoxShadow: wantBoxShadow,
      onTap: onTap,
      padding: padding,
      imagePath: imagePath,
      child: child,
      useInkWell: useInkWell,
    );
  }

  @override
  Widget build(BuildContext context) {
    final borderRadius =
        customBorderRadius ?? BorderRadius.circular(radius ?? 0.r);

    final container = Container(
      margin: EdgeInsets.only(
        right: rightMargin ?? 0,
        left: leftMargin ?? 0,
        top: topMargin ?? 0,
        bottom: bottomMargin ?? 0,
      ).r,
      padding: padding,
      height: height,
      width: width,
      decoration: BoxDecoration(
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: wantBoxShadow == true
                    ? Colors.black26
                    : Colors.transparent,
                spreadRadius: 0.2,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
        image: (imagePath?.isNotEmpty ?? false)
            ? DecorationImage(image: AssetImage(imagePath!), fit: BoxFit.cover)
            : null,
        color: backgroundColor ?? primaryColor,
        borderRadius: borderRadius,
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderWidth ?? 1.w,
        ),
        gradient: gradient,
      ),
      child: useInkWell
          ? Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: isLoading ? null : onTap,
                borderRadius: borderRadius,
                child: child,
              ),
            )
          : GestureDetector(onTap: isLoading ? null : onTap, child: child),
    );

    // Wrap in blur if blur is enabled
    if (blurSigmaX != null && blurSigmaY != null) {
      return Opacity(
        opacity: isLoading ? 0.5 : 1.0,
        child: ClipRRect(
          borderRadius: borderRadius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: blurSigmaX!, sigmaY: blurSigmaY!),
            child: container,
          ),
        ),
      );
    }

    return Opacity(opacity: isLoading ? 0.5 : 1.0, child: container);
  }
}

class AnimatedCustomContainer extends StatelessWidget {
  const AnimatedCustomContainer({
    super.key,
    this.height,
    this.width,
    this.leftMargin,
    this.rightMargin,
    this.backgroundColor,
    this.radius,
    this.borderColor,
    this.gradient,
    this.child,
    this.borderWidth,
    this.wantBoxShadow = false,
    this.onTap,
    this.padding,
    this.imagePath,
    this.boxShadow,
    this.blurSigmaX,
    this.blurSigmaY,
    this.customBorderRadius,
    this.topMargin,
    this.bottomMargin,
    this.duration,
  });

  final double? height;
  final double? width;
  final double? borderWidth;
  final Color? backgroundColor;
  final double? radius;
  final BorderRadius? customBorderRadius;
  final Color? borderColor;
  final Widget? child;
  final Gradient? gradient;
  final double? leftMargin;
  final double? topMargin;
  final List<BoxShadow>? boxShadow;
  final double? bottomMargin;
  final double? rightMargin;
  final EdgeInsetsGeometry? padding;
  final bool? wantBoxShadow;
  final Function()? onTap;
  final String? imagePath;
  final double? blurSigmaX;
  final double? blurSigmaY;
  final Duration? duration;

  @override
  Widget build(BuildContext context) {
    final borderRadius =
        customBorderRadius ?? BorderRadius.circular(radius ?? 0.r);

    final container = AnimatedContainer(
      margin: EdgeInsets.only(
        right: rightMargin ?? 0,
        left: leftMargin ?? 0,
        top: topMargin ?? 0,
        bottom: bottomMargin ?? 0,
      ).r,
      padding: padding,
      height: height,
      width: width,
      decoration: BoxDecoration(
        boxShadow:
            boxShadow ??
            [
              BoxShadow(
                color: wantBoxShadow == true
                    ? Colors.black26
                    : Colors.transparent,
                spreadRadius: 0.2,
                blurRadius: 3,
                offset: const Offset(0, 2),
              ),
            ],
        image: (imagePath?.isNotEmpty ?? false)
            ? DecorationImage(image: AssetImage(imagePath!), fit: BoxFit.cover)
            : null,
        color: backgroundColor ?? primaryColor,
        borderRadius: borderRadius,
        border: Border.all(
          color: borderColor ?? Colors.transparent,
          width: borderWidth ?? 1.w,
        ),
        gradient: gradient,
      ),
      duration: duration ?? Duration(milliseconds: 500),
      child: Material(
        color: Colors.transparent,
        child: InkWell(onTap: onTap, borderRadius: borderRadius, child: child),
      ),
    );

    // Wrap in blur if blur is enabled
    if (blurSigmaX != null && blurSigmaY != null) {
      return ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blurSigmaX!, sigmaY: blurSigmaY!),
          child: container,
        ),
      );
    }

    return container;
  }
}
