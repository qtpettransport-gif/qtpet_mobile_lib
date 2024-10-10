library qtpet_mobile_lib;

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';
import '../constant/custom_button.dart';
import '../constant/font_style.dart';
import 'common_input_field.dart';

Widget signInWidget({
  required ScrollBehavior behavior,
  required String logo,
  required String qtPet,
  required String transport,
  required String signIn,
  required String loginToContinue,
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
  required bool signInLoading,
  required Function()? onSignIn,
  required String signInButtonText,
  required String noAccountText,
  required void Function()? onNoAccountClick,
  required String clickableSignUp,
  required String orConnectWith,
  required bool isSocialLogin,
  required Widget socialLoginWidget,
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
            style: AppFontStyle.poppinsBold.copyWith(
              fontSize: 25.0,
            ),
          ),
          Text(
            transport,
            textAlign: TextAlign.center,
            style: AppFontStyle.poppinsBold.copyWith(
              fontSize: 25.0,
            ),
          ),
          SizedBox(
            height: 40.h,
          ),
          Text(
            signIn,
            textAlign: TextAlign.center,
            style: AppFontStyle.poppinsRegular.copyWith(
              fontSize: 20,
            ),
          ),
          Text(
            loginToContinue,
            textAlign: TextAlign.center,
            style: AppFontStyle.poppinsRegular.copyWith(
              fontSize: 15,
            ),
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
          ),
          SizedBox(
            height: 8.h,
          ),
          forgotPassword(
            onForgotPassword,
            forgotPasswordText,
          ),
          SizedBox(
            height: 30.h,
          ),
          signInButton(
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
          ),
          isSocialLogin == true
              ? Column(
                  children: [
                    Text(
                      "\n\n$orConnectWith",
                      style: AppFontStyle.poppinsRegular.copyWith(
                        fontSize: 13,
                      ),
                    ),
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
    textInputAction: TextInputAction.next,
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
        color: BaseColor.suffixIconColor,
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
  );
}

Widget forgotPassword(
  Function()? onForgotPassword,
  String forgotPasswordText,
) {
  return Align(
    alignment: Alignment.centerRight,
    child: InkWell(
      onTap: onForgotPassword,
      child: Text(
        forgotPasswordText,
        textAlign: TextAlign.right,
        style: AppFontStyle.poppinsRegular.copyWith(
          fontSize: 14,
          color: BaseColor.yellow,
        ),
      ),
    ),
  );
}

Widget signInButton(
  bool signInLoading,
  Function()? onSignIn,
  String signInButtonText,
) {
  return commonButton(
    loading: signInLoading,
    onTap: onSignIn,
    backgroundColor: BaseColor.white,
    // padding: const EdgeInsets.all(8.0),
    buttonText: signInButtonText,
  );
}

Widget noAccountWidget(
  String noAccountText,
  void Function()? onNoAccountClick,
  String clickableSignUp,
) {
  return RichText(
    textAlign: TextAlign.center,
    text: TextSpan(
      text: noAccountText,
      style: AppFontStyle.poppinsRegular.copyWith(fontSize: 15),
      children: <TextSpan>[
        TextSpan(
          recognizer: TapGestureRecognizer()..onTap = onNoAccountClick,
          text: clickableSignUp,
          style: AppFontStyle.poppinsBold.copyWith(
            fontSize: 15,
            color: BaseColor.yellow,
          ),
        ),
      ],
    ),
  );
}
