import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class MiniCustomContainer extends StatelessWidget {
  const MiniCustomContainer({
    super.key,
    this.backgroundColor,
    this.radius,
    this.child,
    this.height,
    this.width,
    this.onTap,
    this.onTapDown,
    this.isLoading = false,
  });

  final Color? backgroundColor;
  final BorderRadius? radius;
  final double? height;
  final VoidCallback? onTap;
  final double? width;
  final Widget? child;
  final Function(TapDownDetails)? onTapDown;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: isLoading ? 0.5 : 1.0,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTapDown: isLoading ? null : onTapDown,
        onTap: isLoading ? null : onTap,
        child: ClipRRect(
          borderRadius: radius ?? BorderRadius.circular(30.r),
          child: ColoredBox(
            color: backgroundColor ?? Colors.white,
            child: SizedBox(
              height: height,
              width: width ?? 50.w,
              child: child ?? SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
