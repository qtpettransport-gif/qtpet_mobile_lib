import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

Widget backgroundWidget({
  required Widget children,
  required EdgeInsets padding,
  required String image,
}) {
  return Container(
    padding: padding,
    height: double.infinity,
    width: double.infinity,
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(
          image,
        ),
        fit: BoxFit.fill,
      ),
      color: BaseColor.white,
    ),
    child: Padding(
      padding: padding,
      child: children,
    ),
  );
}
