import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'color.dart';
import 'font_style.dart';

// Widget commonButton({
//   double? height,
//   double? width,
//   required String buttonText,
//   required Function()? onTap,
//   Color? textColor,
//   double? textSize,
//   Color? backgroundColor,
//   Color? borderColor,
//   EdgeInsetsGeometry? padding,
//   EdgeInsetsGeometry? margin,
//   double? borderRadius = 50.0,
//   bool? loading,
//   TextStyle? textStyle,
// }) {
//   return InkWell(
//     borderRadius: BorderRadius.all(
//       Radius.circular(borderRadius!),
//     ),
//     onTap: onTap,
//     child: Container(
//       padding: padding,
//       margin: margin,
//       decoration: BoxDecoration(
//         color: backgroundColor ?? BaseColor.white,
//         border: borderColor != null ? Border.all(color: borderColor) : null,
//         borderRadius: BorderRadius.all(
//           Radius.circular(borderRadius),
//         ),
//       ),
//       height: height ?? 55.h,
//       width: width,
//       clipBehavior: Clip.hardEdge,
//       alignment: Alignment.center,
//       child: loading == true
//           ? SizedBox(
//               height: 20.h,
//               width: 20.h,
//               child: CircularProgressIndicator(
//                 strokeWidth: 2.5,
//                 color: textColor,
//               ),
//             )
//           : Text(
//               buttonText,
//               style: textStyle?.copyWith(
//                 color: textColor,
//               ),
//             ),
//     ),
//   );
// }

Widget commonButton({
  double? height,
  double? width,
  bool fullWidth = true,
  EdgeInsetsGeometry? margin,
  required String buttonText,
  required Function()? onTap,
  Color? textColor,
  FontWeight? textWeight,
  double? textSize,
  Color? backgroundColor, Color? disabledBackgroundColor,
  double? borderRadius = 50.0,
  bool? loading,
  bool enable = true,
}) {
  return Container(
    margin: margin,
    height: height ?? 55.h,
    width: width ?? (fullWidth ? double.maxFinite : null),
    child: ElevatedButton(
      style: ElevatedButton.styleFrom(
        textStyle: AppFontStyle.poppinsMedium.copyWith(
          color: textColor ?? BaseColor.white,
          fontSize: 15.0,
        ),
        alignment: Alignment.center,
        backgroundColor: backgroundColor,
        disabledBackgroundColor: disabledBackgroundColor,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(borderRadius!),
          ),
        ),
      ),
      onPressed: enable ? onTap : null,
      child: loading == true
          ? SizedBox(
        height: 20.h,
        width: 20.h,
        child: CircularProgressIndicator(
          strokeWidth: 2.5,
          color: textColor ?? BaseColor.blueMain,
        ),
      )
          : Text(
        buttonText,
        style: AppFontStyle.poppinsSemiBold.copyWith(
          color: textColor ?? BaseColor.blueMain,
          fontWeight: textWeight,
          fontSize: textSize ?? 15.0,
        ),
      ),
    ),
  );
}
