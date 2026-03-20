import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'app_colors.dart';

class AppStyles {

  static TextStyle regular12Text =
  GoogleFonts.poppins(fontSize: 12);

  static TextStyle regular11SalePrice =
  GoogleFonts.poppins(fontSize: 12);

  static TextStyle regular14Text =
  GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w400,
      color: AppColors.primaryColor);

  static TextStyle regular18White =
  GoogleFonts.poppins(
      fontSize: 18,
      color: AppColors.whiteColor);

  static TextStyle light14SearchHint =
  GoogleFonts.poppins(
      fontSize: 14,
      fontWeight: FontWeight.w300,
      color: AppColors.searchHintColor);

  static TextStyle light16White =
  GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w300,
      color: AppColors.whiteColor);

  static TextStyle light18HintText =
  GoogleFonts.poppins(
      fontSize: 18,
      fontWeight: FontWeight.w300,
      color: AppColors.hintTextColor);

  static TextStyle semi16TextWhite =
  GoogleFonts.poppins(
      fontSize: 16,
      fontWeight: FontWeight.w600,
      color: AppColors.whiteColor);

  static TextStyle semi20Primary =
  GoogleFonts.poppins(
      fontSize: 20,
      fontWeight: FontWeight.w600,
      color: AppColors.primaryColor);

  static TextStyle medium18Header =
  GoogleFonts.poppins(
    fontSize: 18,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );

  static TextStyle medium16White =
  GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.whiteColor,
  );

  static TextStyle medium16Primary =
  GoogleFonts.poppins(
    fontSize: 16,
    fontWeight: FontWeight.w500,
    color: AppColors.primaryColor,
  );

  static TextStyle light14White =
  GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: AppColors.whiteColor,
  );

  static TextStyle light14HintText =
  GoogleFonts.poppins(
    fontSize: 14,
    fontWeight: FontWeight.w300,
    color: AppColors.hintTextColor,
  );

  static TextStyle semi20White =
  GoogleFonts.poppins(
    fontSize: 20,
    fontWeight: FontWeight.w600,
    color: AppColors.whiteColor,
  );
}