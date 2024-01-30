library qtpet_mobile_lib;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';
import '../constant/custom_button.dart';
import 'common_input_field.dart';

Widget forgotPasswordWidget({
  required ScrollBehavior customScrollBehavior,
  void Function()? onBackClick,
  required String logo,
  required String forgotPasswordText,
  TextStyle? forgotPasswordStyle,
  required String informationText,
  TextStyle? infoStyle,
  TextStyle? titleStyle,
  TextStyle? spanStyle,
  TextStyle? textInputTextStyle,
  TextStyle? hintTextStyle,
  required TextEditingController emailController,
  required String hintTexts,
  void Function(String)? onFieldSubmitted,
  FocusNode? emailFocus,
  required TextStyle buttonTextStyle,
  required bool buttonLoading,
  dynamic Function()? onButtonClick,
  required String buttonText,
}) {
  return Column(
    mainAxisAlignment: MainAxisAlignment.start,
    crossAxisAlignment: CrossAxisAlignment.center,
    children: [
      Expanded(
        child: ScrollConfiguration(
          behavior: customScrollBehavior,
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                headingWidget(
                  onBackClick,
                  logo,
                  forgotPasswordText,
                  forgotPasswordStyle,
                ),
                SizedBox(
                  height: 50.h,
                ),
                Align(
                  alignment: Alignment.center,
                  child: Hero(
                    tag: 1,
                    child: Image.asset(
                      logo,
                      height: 120.h,
                    ),
                  ),
                ),
                SizedBox(
                  height: 40.h,
                ),
                infoWidget(informationText, infoStyle),
                SizedBox(
                  height: 50.h,
                ),
                inputFieldWidget(
                  titleStyle,
                  spanStyle,
                  textInputTextStyle,
                  hintTextStyle,
                  emailController,
                  hintTexts,
                  onFieldSubmitted,
                  emailFocus,
                ),
                SizedBox(
                  height: 50.h,
                ),
                submitButton(
                  buttonTextStyle,
                  buttonLoading,
                  onButtonClick,
                  buttonText,
                ),
                SizedBox(
                  height: 20.h,
                ),
              ],
            ),
          ),
        ),
      )
    ],
  );
}

Widget headingWidget(
  void Function()? onBackClick,
  String logo,
  String forgotPasswordText,
  TextStyle? forgotPasswordStyle,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.start,
    children: [
      InkWell(
        onTap: onBackClick,
        child: Icon(
          Icons.arrow_back_ios,
          color: AppColors.white,
          size: 24.h,
        ),
      ),
      SizedBox(
        width: 10.w,
      ),
      Text(
        forgotPasswordText,
        style: forgotPasswordStyle,
      ),
    ],
  );
}

Widget infoWidget(String informationText, TextStyle? infoStyle) {
  return Text(
    informationText,
    style: infoStyle,
  );
}

Widget inputFieldWidget(
  TextStyle? titleStyle,
  TextStyle? spanStyle,
  TextStyle? textInputTextStyle,
  TextStyle? hintTextStyle,
  TextEditingController emailController,
  String hintTexts,
  void Function(String)? onFieldSubmitted,
  FocusNode? emailFocus,
) {
  return CustomTextField(
    textInputAction: TextInputAction.done,
    titleStyle: titleStyle,
    spanStyle: spanStyle,
    textInputTextStyle: textInputTextStyle,
    hintTextStyle: hintTextStyle,
    suffixIcon: const Icon(Icons.email_outlined),
    controller: emailController,
    hintTexts: hintTexts,
    keyBordType: TextInputType.emailAddress,
    onFieldSubmitted: onFieldSubmitted,
    focusNode: emailFocus,
    onChanges: (value) {},
    validateFunction: (value) {},
  );
}

Widget submitButton(
  TextStyle buttonTextStyle,
  bool buttonLoading,
  dynamic Function()? onButtonClick,
  String buttonText,
) {
  return commonButton(
    textStyle: buttonTextStyle,
    loading: buttonLoading,
    onTap: onButtonClick,
    padding: const EdgeInsets.all(8.0),
    buttonText: buttonText,
    textColor: AppColors.blueMain,
    backgroundColor: AppColors.white,
  );
}
