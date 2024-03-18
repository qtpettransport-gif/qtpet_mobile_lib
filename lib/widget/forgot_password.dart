library qtpet_mobile_lib;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/services/localization/base_language_key.dart';

import '../constant/color.dart';
import '../constant/custom_button.dart';
import 'common_input_field.dart';

Widget forgotPasswordWidget({
  required TextEditingController emailController,
  FocusNode? emailFocus,
  required bool buttonLoading,
  required Function() onButtonClick,
}) {
  return backgroundWidget(
    padding: EdgeInsets.only(
      left: 10.h,
      right: 10.h,
      // top: 20.0,
      bottom: 10.h,
    ),
    image: BaseAssetImages.mainPage,
    children: Scaffold(
      backgroundColor: Colors.transparent,
      // appBar: PreferredSize(
      //   preferredSize: const Size.fromHeight(kToolbarHeight),
      //   child: headingWidget(
      //     onBackClick,
      //     logo,
      //     forgotPasswordText,
      //     forgotPasswordStyle,
      //   ),
      // ),
      appBar: defaultAppBar(BaseLanguageKey.forgotPassword.tr1, bgColor: BaseColor.transparent,color: BaseColor.white),
      body: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: ScrollConfiguration(
              behavior: CustomScrollBehavior(),
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(
                      height: 80.h,
                    ),
                    Align(
                      alignment: Alignment.center,
                      child: Hero(
                        tag: 1,
                        child: Image.asset(
                          BaseAssetImages.logo,
                          height: 120.h,
                        ),
                      ),
                    ),
                    SizedBox(
                      height: 40.h,
                    ),
                    infoWidget(
                      BaseLanguageKey.forgotPasswordContent.tr1,
                      AppFontStyle.poppinsRegular.copyWith(
                        fontSize: 15,
                      ),
                    ),
                    SizedBox(
                      height: 50.h,
                    ),
                    inputFieldWidget(
                      emailController,
                      BaseLanguageKey.enterEmail.tr1,
                      (str) => onButtonClick(),
                      emailFocus,
                    ),
                    SizedBox(
                      height: 50.h,
                    ),
                    submitButton(
                      buttonLoading,
                      onButtonClick,
                      BaseLanguageKey.submit.tr1,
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
      ),
    ),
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
          color: BaseColor.white,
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
  TextEditingController emailController,
  String hintTexts,
  void Function(String)? onFieldSubmitted,
  FocusNode? emailFocus,
) {
  return CustomTextField(
    textInputAction: TextInputAction.done,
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
  bool buttonLoading,
  dynamic Function()? onButtonClick,
  String buttonText,
) {
  return commonButton(
    loading: buttonLoading,
    onTap: onButtonClick,
    // padding: const EdgeInsets.all(8.0),
    buttonText: buttonText,
    textColor: BaseColor.blueMain,
    backgroundColor: BaseColor.white,
  );
}
