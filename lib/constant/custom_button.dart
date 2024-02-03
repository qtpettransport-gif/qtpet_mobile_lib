import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color.dart';

Widget commonButton({
  double? height,
  double? width,
  required String buttonText,
  required Function()? onTap,
  Color? textColor,
  double? textSize,
  Color? backgroundColor,
  Color? borderColor,
  EdgeInsetsGeometry? padding,
  EdgeInsetsGeometry? margin,
  double? borderRadius = 50.0,
  bool? loading,
  TextStyle? textStyle,
}) {
  return InkWell(
    borderRadius: BorderRadius.circular(borderRadius!),
    onTap: onTap,
    child: Container(
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: backgroundColor ?? AppColors.white,
        border: borderColor!=null?Border.all(color: borderColor):null,
        borderRadius: BorderRadius.all(Radius.circular(borderRadius)),
      ),
      height: height ?? 55.h,
      width: width,
      clipBehavior: Clip.hardEdge,
      alignment: Alignment.center,
      child: loading == true
          ? SizedBox(
              height: 20.h,
              width: 20.h,
              child: CircularProgressIndicator(
                strokeWidth: 2.5,
                color: textColor,
              ),
            )
          : Text(
              buttonText,
              style: textStyle?.copyWith(
                color: textColor,
              ),
            ),
    ),
  );
}
