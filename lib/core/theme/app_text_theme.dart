import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

/// A centralized collection of text styles used throughout the application.
///
/// This class provides static accessors for various font sizes and weights,
/// ensuring design consistency. Naming convention follows: [weight][size]x[weight_index].
class AppTextTheme {
  // Helper method to create GoogleFonts Inter text styles
  /// Creates a [TextStyle] using the Nunito font family.
  static TextStyle _style({
    required double fontSize,
    required FontWeight fontWeight,
  }) {
    return GoogleFonts.nunito(fontSize: fontSize, fontWeight: fontWeight);
  }

  // Regular (w400)
  static final regular9x4 = _style(fontSize: 9.sp, fontWeight: FontWeight.w400);
  static final regular10x4 = _style(
    fontSize: 10.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular10x5 = _style(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
  );
  static final regular11x4 = _style(
    fontSize: 11.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular12x4 = _style(
    fontSize: 12.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular12x3 = _style(
    fontSize: 12.sp,
    fontWeight: FontWeight.w300,
  );
  static final regular13x4 = _style(
    fontSize: 13.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular14x4 = _style(
    fontSize: 14.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular15x4 = _style(
    fontSize: 15.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular16x4 = _style(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
  );
  static final regular28x4 = _style(
    fontSize: 28.sp,
    fontWeight: FontWeight.w400,
  );

  // Medium (w500)
  static final medium9x5 = _style(fontSize: 9.sp, fontWeight: FontWeight.w500);
  static final medium10x5 = _style(
    fontSize: 10.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium11x5 = _style(
    fontSize: 11.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium11x6 = _style(
    fontSize: 11.sp,
    fontWeight: FontWeight.w600,
  );
  static final medium12x5 = _style(
    fontSize: 12.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium13x5 = _style(
    fontSize: 13.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium14x5 = _style(
    fontSize: 14.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium14x6 = _style(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );
  static final medium15x5 = _style(
    fontSize: 15.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium16x5 = _style(
    fontSize: 16.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium17x5 = _style(
    fontSize: 17.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium18x5 = _style(
    fontSize: 18.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium19x5 = _style(
    fontSize: 19.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium20x5 = _style(
    fontSize: 20.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium21x5 = _style(
    fontSize: 21.sp,
    fontWeight: FontWeight.w500,
  );
  static final medium24x5 = _style(
    fontSize: 24.sp,
    fontWeight: FontWeight.w500,
  );

  // SemiBold (w600)
  static final semiBold14x6 = _style(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold13x6 = _style(
    fontSize: 13.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold11x6 = _style(
    fontSize: 11.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold10x6 = _style(
    fontSize: 10.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold12x6 = _style(
    fontSize: 12.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold15x6 = _style(
    fontSize: 15.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold16x6 = _style(
    fontSize: 16.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold18x6 = _style(
    fontSize: 18.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold8x6 = _style(
    fontSize: 8.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold20x6 = _style(
    fontSize: 20.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold22x6 = _style(
    fontSize: 22.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold23x6 = _style(
    fontSize: 23.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold24x6 = _style(
    fontSize: 24.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold25x6 = _style(
    fontSize: 25.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold26x6 = _style(
    fontSize: 26.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold27x6 = _style(
    fontSize: 27.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold28x6 = _style(
    fontSize: 28.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold29x6 = _style(
    fontSize: 29.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold30x6 = _style(
    fontSize: 30.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold31x6 = _style(
    fontSize: 31.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold32x6 = _style(
    fontSize: 32.sp,
    fontWeight: FontWeight.w600,
  );
  static final semiBold48x6 = _style(
    fontSize: 48.sp,
    fontWeight: FontWeight.w600,
  );

  // Bold (w700)
  static final bold24x7 = _style(fontSize: 24.sp, fontWeight: FontWeight.w700);
  static final bold16x7 = _style(fontSize: 16.sp, fontWeight: FontWeight.w700);
  static final bold18x7 = _style(fontSize: 18.sp, fontWeight: FontWeight.w700);
  static final bold20x7 = _style(fontSize: 20.sp, fontWeight: FontWeight.w700);
  static final bold13x7 = _style(fontSize: 13.sp, fontWeight: FontWeight.w700);
  static final bold14x7 = _style(fontSize: 14.sp, fontWeight: FontWeight.w700);
  static final bold32x7 = _style(fontSize: 32.sp, fontWeight: FontWeight.w700);
  static final bold32x8 = _style(fontSize: 32.sp, fontWeight: FontWeight.w800);
  static final bold35x7 = _style(fontSize: 35.sp, fontWeight: FontWeight.w700);
  static final bold36x7 = _style(fontSize: 36.sp, fontWeight: FontWeight.w700);
  static final bold40x7 = _style(fontSize: 40.sp, fontWeight: FontWeight.w700);
  static final bold48x7 = _style(fontSize: 48.sp, fontWeight: FontWeight.w700);
  static final bold45x7 = _style(fontSize: 45.sp, fontWeight: FontWeight.w700);

  static TextStyle withColor(TextStyle style, Color color) {
    return style.copyWith(color: color);
  }
}
