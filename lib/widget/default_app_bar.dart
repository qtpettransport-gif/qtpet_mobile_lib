import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';

AppBar defaultAppBar(String title, {bool showBack = true, Color? color, Color? bgColor,Function()? onBackPressed, List<Widget>? actions}) {
  return AppBar(
    elevation: 0,
    scrolledUnderElevation: 0,
    // brightness: Brightness.light,
    backgroundColor: bgColor ?? BaseColor.headerBarColor,
    // systemOverlayStyle: SystemUiOverlayStyle(
    //   statusBarColor: Colors.black,
    // ),
    leading: showBack
        ? CupertinoNavigationBarBackButton(
      color: color ?? BaseColor.black,
      onPressed: onBackPressed,
    )
        : null,
    // leadingWidth: 40.w,
    centerTitle: false,
    actions: actions,
    title: Text(
      title,
      style: AppFontStyle.poppinsMedium.copyWith(fontSize: 22, color: color ?? BaseColor  .black),
    ),
  );
}
