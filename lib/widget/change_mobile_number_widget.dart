import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/helper/scroll_behavior.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/services/localization/base_language_key.dart';

class ChangeMobileWidget extends StatefulWidget {
  const ChangeMobileWidget(
      {Key? key, required this.onSubmit, this.btnLoading, this.onHeaderBack})
      : super(key: key);
  final void Function(String mobileNum) onSubmit;
  final bool? btnLoading;
  final VoidCallback? onHeaderBack;

  @override
  State<ChangeMobileWidget> createState() => _ChangeMobileWidgetState();
}

class _ChangeMobileWidgetState extends State<ChangeMobileWidget> {
  final FocusNode mobileFocus = FocusNode();

  // final String
  final TextEditingController mobileController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return backgroundWidget(
      children: SafeArea(
        child: Scaffold(
          backgroundColor: BaseColor.transparent,
          appBar: PreferredSize(
            preferredSize: const Size.fromHeight(kToolbarHeight),
            child: headingWidget(context),
          ),
          body: centerWidget(context),
        ),
      ),
      padding: EdgeInsets.only(
        left: 15.h,
        right: 15.h,
      ),
      image: BaseAssetImages.mainPage,
    );
  }

  Widget submitButton() {
    return commonButton(
      loading: widget.btnLoading,
      onTap: () => widget.onSubmit(mobileController.text),
      // padding: const EdgeInsets.all(8.0),
      buttonText: BaseLanguageKey.submit.tr1,
      textColor: BaseColor.blueMain,
      backgroundColor: BaseColor.white,
    );
  }

  Widget mobile() {
    return CustomTextField(
      title: 'New Mobile Number',
      isRequired: true,
      showTitle: true,
      suffixIcon: IconButton(
        onPressed: () {},
        icon: const Icon(
          Icons.call_outlined,
        ),
      ),
      keyBordType: TextInputType.number,
      controller: mobileController,
      hintTexts: BaseLanguageKey.mobile.tr1,
      onFieldSubmitted: (p0) {
        mobileFocus.requestFocus();
      },
      focusNode: mobileFocus,
      onChanges: (value) {},
      validateFunction: (value) {},
    );
  }

  Widget infoWidget() {
    return Text(
      BaseLanguageKey.changeMobileNumberInfo.tr1,
      style: AppFontStyle.poppinsRegular.copyWith(
        fontSize: 15,
      ),
    );
  }

  Widget headingWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        InkWell(
          onTap: widget.onHeaderBack ??
              () {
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
          BaseLanguageKey.changeMobileNumber.tr1,
          style: AppFontStyle.poppinsBold.copyWith(fontSize: 18.0),
        ),
      ],
    );
  }

  Widget centerWidget(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: ScrollConfiguration(
            behavior: CustomScrollBehavior(),
            child: SingleChildScrollView(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  50.toSpace(),
                  infoWidget(),
                  50.toSpace(),
                  mobile(),
                  50.toSpace(),
                  submitButton(),
                ],
              ),
            ),
          ),
        )
      ],
    );
  }
}
