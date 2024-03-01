import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/helper/scroll_behavior.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/services/localization/base_language_key.dart';

class ChangePasswordWidget extends StatefulWidget {
  const ChangePasswordWidget(
      {Key? key, this.btnLoading, required this.onSubmit, this.clearText})
      : super(key: key);
  final bool? btnLoading, clearText;
  final void Function(String newPass, String confrimPass) onSubmit;

  @override
  State<ChangePasswordWidget> createState() => _ChangePasswordWidgetState();
}

class _ChangePasswordWidgetState extends State<ChangePasswordWidget> {
  FocusNode passwordFocus = FocusNode();
  TextEditingController passwordController = TextEditingController();
  FocusNode newpasswordFocus = FocusNode();
  TextEditingController newpasswordController = TextEditingController();

  bool obscure = true;
  bool newObscure = true;

  @override
  Widget build(BuildContext context) {
    if (widget.clearText == true) {
      passwordController.clear();
      newpasswordController.clear();
    }
    return backgroundWidget(
      children: Scaffold(
        backgroundColor: BaseColor.transparent,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(kToolbarHeight),
          child: headingWidget(),
        ),
        body: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: ScrollConfiguration(
                behavior: CustomScrollBehavior(),
                child: SingleChildScrollView(
                  padding: EdgeInsets.zero,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      50.toSpace(),
                      infoWidget(),
                      50.toSpace(),
                      password(),
                      20.toSpace(),
                      newPassword(),
                      50.toSpace(),
                      submitButton(),
                    ],
                  ),
                ),
              ),
            )
          ],
        ),
      ),
      padding: EdgeInsets.only(
        left: 15.h,
        right: 15.h,
        // top: 20.0,
      ),
      image: BaseAssetImages.mainPage,
    );
  }

  Widget headingWidget() {
    return SafeArea(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {
              Navigator.pop(context);
            },
            child: Icon(
              Icons.arrow_back_ios,
              color: BaseColor.white,
              size: 24.h,
            ),
          ),
          10.toSpace(),
          Text(
            BaseLanguageKey.changePassword.tr1,
            style: AppFontStyle.poppinsBold.copyWith(fontSize: 18.0),
          ),
        ],
      ),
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
      onFieldSubmitted: (p0) {
        passwordFocus.requestFocus();
      },
      focusNode: passwordFocus,
      onChanges: (value) {},
      obscureText: obscure,
      validateFunction: (value) {},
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
      controller: newpasswordController,
      hintTexts: BaseLanguageKey.enterNewPassword.tr1,
      onFieldSubmitted: (p0) {
        newpasswordFocus.requestFocus();
      },
      focusNode: newpasswordFocus,
      onChanges: (value) {},
      obscureText: newObscure,
      validateFunction: (value) {},
    );
  }

  Widget submitButton() {
    return commonButton(
      loading: widget.btnLoading,
      onTap: () {
        widget.onSubmit(passwordController.text, newpasswordController.text);
      },
      // padding: const EdgeInsets.all(8.0),
      buttonText: BaseLanguageKey.submit.tr1,
      textColor: BaseColor.blueMain,
      backgroundColor: BaseColor.white,
    );
  }
}
