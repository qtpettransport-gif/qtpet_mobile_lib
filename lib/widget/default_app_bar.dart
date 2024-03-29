import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';

Widget _availableCallWidget() {
  return Container(
    width: double.infinity,
    padding: EdgeInsets.symmetric(
      horizontal: 5.0,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icons.call,
              color: BaseColor.white,
              size: 18.0,
            ),
            const SizedBox(
              width: 3.0,
            ),
            Text(
              'Tap to return to call',
              textAlign: TextAlign.start,
              style: AppFontStyle.poppinsMedium.copyWith(
                fontSize: 15.0,
              ),
            ),

          ],
        ),
        Text(
          '0:00',
          textAlign: TextAlign.start,
          style: AppFontStyle.poppinsMedium.copyWith(
            fontSize: 15.0,
          ),
        )
      ],
    ),
  );
}

AppBar defaultAppBar(String title,
    {bool showBack = true,
      Color? color,
      Color? bgColor,
      Widget? titleWidget,
      Function()? onBackPressed,
      List<Widget>? actions}) {
  final showActiveCall = true;
  if (showActiveCall)
    return AppBar(
      automaticallyImplyLeading: false,
      title: _availableCallWidget(),
      backgroundColor: BaseColor.green,
      bottom: _defaultAppBar(
        title,
        bgColor: bgColor == BaseColor.transparent ? Color(0xff4B89E0) : bgColor,
        titleWidget: titleWidget,
        color: color,
        showBack: showBack,
        actions: actions,
        onBackPressed: onBackPressed,
      ),
    );
  else {
    return _defaultAppBar(
      title,
      bgColor: bgColor,
      titleWidget: titleWidget,
      color: color,
      showBack: showBack,
      actions: actions,
      onBackPressed: onBackPressed,
    );
  }
  // return ;
}

AppBar _defaultAppBar(String title,
    {bool showBack = true,
      Color? color,
      Color? bgColor,
      Widget? titleWidget,
      Function()? onBackPressed,
      List<Widget>? actions}) {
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
    title: titleWidget ?? Text(
      title,
      style: AppFontStyle.poppinsMedium
          .copyWith(fontSize: 22, color: color ?? BaseColor.black),
    ),
  );
}
