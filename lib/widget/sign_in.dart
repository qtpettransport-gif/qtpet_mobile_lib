library qtpet_mobile_lib;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';
import '../constant/custom_button.dart';
import 'common_input_field.dart';

Widget signInWidget({
  required ScrollBehavior behavior,
  required String logo,
  required String qtPet,
  required TextStyle qtPetStyle,
  required String transport,
  required TextStyle transportStyle,
  required String signIn,
  required TextStyle signInStyle,
  required String loginToContinue,
  required TextStyle loginToContinueStyle,
  required TextEditingController? emailController,
  required String emailHint,
  required String emailTitle,
  required String passwordTitle,
  required FocusNode emailFocus,
  required Function(String)? onEmailFieldSubmitted,
  required TextEditingController? passwordController,
  required String passwordHint,
  required Function(String)? onPasswordFieldSubmitted,
  required FocusNode passwordFocus,
  required bool obscure,
  required String openEye,
  required String closeEye,
  required Function()? onPressedObscure,
  required Function()? onForgotPassword,
  required String forgotPasswordText,
  required TextStyle? forgotPasswordStyle,
  required TextStyle? signInButtonStyle,
  required bool signInLoading,
  required Function()? onSignIn,
  required String signInButtonText,
  required String noAccountText,
  required void Function()? onNoAccountClick,
  required String clickableSignUp,
  required String orConnectWith,
  required bool isSocialLogin,
  required Widget socialLoginWidget,
  TextStyle? textInputTextStyle,
  TextStyle? hintTextStyle,
  TextStyle? titleStyle,
  TextStyle? spanStyle,
  TextStyle? noAccountStyle,
  TextStyle? noAccountStyle2,
  TextStyle? noAccountStyle3,
}) {
  return ScrollConfiguration(
    behavior: behavior,
    child: SingleChildScrollView(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Hero(
            tag: 1,
            child: Image.asset(
              logo,
              height: 100.h,
              width: 170.h,
            ),
          ),
          SizedBox(
            height: 6.h,
          ),
          Text(
            qtPet,
            textAlign: TextAlign.center,
            style: qtPetStyle,
          ),
          Text(
            transport,
            textAlign: TextAlign.center,
            style: transportStyle,
          ),
          SizedBox(
            height: 40.h,
          ),
          Text(
            signIn,
            textAlign: TextAlign.center,
            style: signInStyle,
          ),
          Text(
            loginToContinue,
            textAlign: TextAlign.center,
            style: loginToContinueStyle,
          ),
          SizedBox(
            height: 20.h,
          ),
          email(
            emailController,
            emailHint,
            emailTitle,
            onEmailFieldSubmitted,
            emailFocus,
            textInputTextStyle,
            hintTextStyle,
            titleStyle,
            spanStyle,
          ),
          SizedBox(
            height: 20.h,
          ),
          password(
            passwordController,
            passwordHint,
            passwordTitle,
            onPasswordFieldSubmitted,
            passwordFocus,
            obscure,
            openEye,
            closeEye,
            onPressedObscure,
            textInputTextStyle,
            hintTextStyle,
            titleStyle,
            spanStyle,
          ),
          SizedBox(
            height: 8.h,
          ),
          forgotPassword(
            onForgotPassword,
            forgotPasswordText,
            forgotPasswordStyle,
          ),
          SizedBox(
            height: 30.h,
          ),
          signInButton(
            signInButtonStyle,
            signInLoading,
            onSignIn,
            signInButtonText,
          ),
          SizedBox(
            height: 25.h,
          ),
          noAccountWidget(
            noAccountText,
            onNoAccountClick,
            clickableSignUp,
            noAccountStyle,
            noAccountStyle2,
          ),
          isSocialLogin == true
              ? Column(
                  children: [
                    Text("\n\n$orConnectWith", style: noAccountStyle3),
                    const SizedBox(
                      height: 20.0,
                    ),
                    socialLoginWidget,
                  ],
                )
              : const SizedBox(),
        ],
      ),
    ),
  );
}

Widget email(
  TextEditingController? emailController,
  String emailHint,
  String emailTitle,
  Function(String)? onEmailFieldSubmitted,
  FocusNode emailFocus,
  TextStyle? textInputTextStyle,
  TextStyle? hintTextStyle,
  TextStyle? titleStyle,
  TextStyle? spanStyle,
) {
  return CustomTextField(
    title: emailTitle,
    isRequired: true,
    showTitle: true,
    suffixIcon: const Icon(Icons.email_outlined),
    controller: emailController,
    hintTexts: emailHint,
    keyBordType: TextInputType.emailAddress,
    onFieldSubmitted: onEmailFieldSubmitted,
    focusNode: emailFocus,
    onChanges: (value) {},
    validateFunction: (value) {},
    textInputTextStyle: textInputTextStyle,
    hintTextStyle: hintTextStyle,
    titleStyle: titleStyle,
    spanStyle: spanStyle,
  );
}

Widget password(
  TextEditingController? passwordController,
  String passwordHint,
  String passwordTitle,
  Function(String)? onPasswordFieldSubmitted,
  FocusNode passwordFocus,
  bool obscure,
  String openEye,
  String closeEye,
  Function()? onPressedObscure,
  TextStyle? textInputTextStyle,
  TextStyle? hintTextStyle,
  TextStyle? titleStyle,
  TextStyle? spanStyle,
) {
  return CustomTextField(
    title: passwordTitle,
    isRequired: true,
    showTitle: true,
    textInputAction: TextInputAction.done,
    suffixIcon: IconButton(
      onPressed: onPressedObscure,
      icon: Image.asset(
        obscure ? openEye : closeEye,
        color: AppColors.hintColor,
        height: 30.h,
        width: 30.w,
      ),
    ),
    keyBordType: TextInputType.visiblePassword,
    controller: passwordController,
    hintTexts: passwordHint,
    onFieldSubmitted: onPasswordFieldSubmitted,
    focusNode: passwordFocus,
    onChanges: (value) {},
    obscureText: obscure,
    validateFunction: (value) {},
    textInputTextStyle: textInputTextStyle,
    hintTextStyle: hintTextStyle,
    titleStyle: titleStyle,
    spanStyle: spanStyle,
  );
}

Widget forgotPassword(
  Function()? onForgotPassword,
  String forgotPasswordText,
  TextStyle? forgotPasswordStyle,
) {
  return Align(
    alignment: Alignment.centerRight,
    child: InkWell(
      onTap: onForgotPassword,
      child: Text(
        forgotPasswordText,
        textAlign: TextAlign.right,
        style: forgotPasswordStyle,
      ),
    ),
  );
}

Widget signInButton(
  TextStyle? signInButtonStyle,
  bool signInLoading,
  Function()? onSignIn,
  String signInButtonText,
) {
  return commonButton(
    textStyle: signInButtonStyle,
    loading: signInLoading,
    onTap: onSignIn,
    padding: const EdgeInsets.all(8.0),
    buttonText: signInButtonText,
  );
}

Widget noAccountWidget(
  String noAccountText,
  void Function()? onNoAccountClick,
  String clickableSignUp,
  TextStyle? noAccountStyle,
  TextStyle? noAccountStyle2,
) {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      text: noAccountText,
      style: noAccountStyle,
      children: <TextSpan>[
        TextSpan(
          recognizer: TapGestureRecognizer()..onTap = onNoAccountClick,
          text: clickableSignUp,
          style: noAccountStyle2,
        ),
      ],
    ),
  );
}
