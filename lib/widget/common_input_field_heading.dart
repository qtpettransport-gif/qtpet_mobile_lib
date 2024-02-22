import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

import 'package:qtpet_mobile_lib/constant/font_style.dart';

Widget commonHeading({String? title, required bool isRequired}) {
  return RichText(
    textAlign: TextAlign.start,
    text: TextSpan(
      text: title ?? "",
      style: AppFontStyle.poppinsRegular.copyWith(
        fontSize: 15,
        color: BaseColor.white,
        overflow: TextOverflow.ellipsis,
      ),
      children: <TextSpan>[
        isRequired
            ? TextSpan(
                text: "*",
                style: AppFontStyle.poppinsBold.copyWith(
                  color: BaseColor.red,
                  fontSize: 15.0,
                ),
              )
            : const TextSpan(),
      ],
    ),
  );
}
