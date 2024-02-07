import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

class AppFontStyle {
  static const String poppins = 'packages/qtpet_mobile_lib/Poppins';

  ///poppins
  static const poppinsBold = TextStyle(
    fontFamily: poppins,
    fontSize: 30.0,
    fontWeight: FontWeight.w700,
    color: AppColors.white,
  );
  static const poppinsSemiBold = TextStyle(
    // fontFamily: 'packages/qtpet_mobile_lib/Protest',
    fontFamily: poppins,
    fontSize: 19.0,
    // backgroundColor: AppColors.red,
    fontWeight: FontWeight.w600,
    color: AppColors.white,
  );
  static const poppinsMedium = TextStyle(
    fontFamily: poppins,
    fontSize: 16.0,
    fontWeight: FontWeight.w500,
    color: AppColors.white,
  );
  static const poppinsRegular = TextStyle(
    fontFamily: poppins,
    fontSize: 13.0,
    fontWeight: FontWeight.w400,
    color: AppColors.white,
  );
}
