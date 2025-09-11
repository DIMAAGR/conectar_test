import 'package:flutter/widgets.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:web_app/src/core/theme/app_colors.dart';

abstract class AppTextStyles {
  static TextStyle h5 = GoogleFonts.roboto(
    fontSize: 24,
    color: AppColors.black,
    fontWeight: FontWeight.w600,
    height: 32 / 24,
  );

  static TextStyle body1Regular = GoogleFonts.roboto(
    fontSize: 16,
    color: AppColors.grey,
    fontWeight: FontWeight.w400,
    height: 24 / 16,
  );

  static TextStyle body1Bold = GoogleFonts.roboto(
    fontSize: 16,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
    height: 24 / 16,
  );

  static TextStyle body2Regular = GoogleFonts.roboto(
    fontSize: 14,
    color: AppColors.grey,
    fontWeight: FontWeight.w400,
    height: 20 / 14,
  );

  static TextStyle body2Bold = GoogleFonts.roboto(
    fontSize: 14,
    color: AppColors.grey,
    fontWeight: FontWeight.w600,
    height: 20 / 14,
  );

  static TextStyle button = GoogleFonts.roboto(
    fontSize: 14,
    color: AppColors.darkGrey,
    fontWeight: FontWeight.w500,
    height: 16 / 14,
    letterSpacing: 1.25,
  );

  static TextStyle caption = GoogleFonts.roboto(
    fontSize: 12,
    color: AppColors.grey,
    fontWeight: FontWeight.w400,
    height: 16 / 12,
    letterSpacing: 0.4,
  );
}
