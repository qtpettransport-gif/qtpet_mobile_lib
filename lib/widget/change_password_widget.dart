import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/helper/scroll_behavior.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/services/localization/base_language_key.dart';

class ChangePasswordWidget extends StatefulWidget {
  const ChangePasswordWidget({
    Key? key,
    this.btnLoading,
    required this.onSubmit,
    this.clearText,
  }) : super(key: key);

  final bool? btnLoading, clearText;
  final void Function(String newPass, String confirmPass) onSubmit;

  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  final FocusNode passwordFocus = FocusNode();
  final TextEditingController passwordController = TextEditingController();
  final FocusNode newPasswordFocus = FocusNode();
  final TextEditingController newPasswordController = TextEditingController();

  bool obscure = true;
  bool newObscure = true;

  @override
  void dispose() {
    passwordFocus.dispose();
    newPasswordFocus.dispose();
    passwordController.dispose();
    newPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.clearText == true) {
      passwordController.clear();
      newPasswordController.clear();
    }

    return backgroundWidget(
      children: Scaffold(
        backgroundColor: BaseColor.transparent,
        appBar: defaultAppBar(
          BaseLanguageKey.changePassword.tr1,
          color: BaseColor.white,
          bgColor: BaseColor.transparent,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 15.h),
          child: ScrollConfiguration(
            behavior: CustomScrollBehavior(),
            child: SingleChildScrollView(
              padding: EdgeInsets.zero,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  SizedBox(height: 50),
                  infoWidget(),
                  SizedBox(height: 50),
                  password(),
                  SizedBox(height: 20),
                  newPassword(),
                  SizedBox(height: 50),
                  submitButton(),
                ],
              ),
            ),
          ),
        ),
      ),
      padding: EdgeInsets.zero,
      image: BaseAssetImages.mainPage,
    );
  }

  Widget infoWidget() {
    return Text(
      BaseLanguageKey.changePasswordContent.tr1,
      style: AppFontStyle.poppinsRegular.copyWith(
        fontSize: 15,
      ),
    );
  }

  Widget password() {
    return CustomTextField(
      title: 'Current Password',
      isRequired: true,
      showTitle: true,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            obscure = !obscure;
          });
        },
        icon: Image.asset(
          obscure ? BaseAssetImages.icEyeOpen : BaseAssetImages.icEyeClose,
          color: BaseColor.hintColor,
          height: 30.h,
          width: 30.w,
        ),
      ),
      keyBordType: TextInputType.visiblePassword,
      controller: passwordController,
      hintTexts: BaseLanguageKey.enterPassword.tr1,
      onFieldSubmitted: (value) {
        FocusScope.of(context).requestFocus(
            newPasswordFocus); // Focus on new password
      },
      focusNode: passwordFocus,
      onChanges: (value) {},
      obscureText: obscure,
      validateFunction: (value) {},
      textInputAction: TextInputAction.next,
    );
  }

  Widget newPassword() {
    return CustomTextField(
      title: 'New Password',
      isRequired: true,
      showTitle: true,
      suffixIcon: IconButton(
        onPressed: () {
          setState(() {
            newObscure = !newObscure;
          });
        },
        icon: Image.asset(
          newObscure ? BaseAssetImages.icEyeOpen : BaseAssetImages.icEyeClose,
          color: BaseColor.hintColor,
          height: 30.h,
          width: 30.w,
        ),
      ),
      keyBordType: TextInputType.visiblePassword,
      controller: newPasswordController,
      hintTexts: BaseLanguageKey.enterNewPassword.tr1,
      onFieldSubmitted: (value) {
        widget.onSubmit(passwordController.text.trim(),
            newPasswordController.text.trim()); // Submit on last field
      },
      focusNode: newPasswordFocus,
      onChanges: (value) {},
      obscureText: newObscure,
      validateFunction: (value) {},
      textInputAction: TextInputAction.done,
    );
  }

  Widget submitButton() {
    return commonButton(
      loading: widget.btnLoading,
      onTap: () {
        widget.onSubmit(passwordController.text, newPasswordController.text);
      },
      buttonText: BaseLanguageKey.submit.tr1,
      textColor: BaseColor.blueMain,
      backgroundColor: BaseColor.white,
    );
  }
}
