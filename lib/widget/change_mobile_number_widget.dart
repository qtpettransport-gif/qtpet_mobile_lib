import 'package:country_picker/country_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/helper/scroll_behavior.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/services/localization/base_language_key.dart';
import 'package:qtpet_mobile_lib/widget/common_input_field_heading.dart';

class ChangeMobileWidget extends StatefulWidget {
  const ChangeMobileWidget(
      {Key? key, this.selectedCountry, this.onSelect, required this.onSubmit, this.btnLoading, this.onHeaderBack})
      : super(key: key);
  final void Function(String mobileNum) onSubmit;
  final bool? btnLoading;
  final VoidCallback? onHeaderBack;
  final Function(Country)? onSelect;
  final Country? selectedCountry;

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
      children: Scaffold(
        backgroundColor: BaseColor.transparent,
        body: centerWidget(context),
      ),
      padding: EdgeInsets.only(
        left: 15.h,
        right: 15.h,
        // top: 20.0,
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

  Widget mobile(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        commonHeading(
          title: 'New Mobile number',
          isRequired: true,
        ),
        10.toSpace(),
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            countryPicker(
              context,
              onSelect: widget.onSelect,
              selectedCountry: widget.selectedCountry,
            ),
            6.toSpace(),
            Expanded(
              child: CustomTextField(
                isRequired: true,
                showTitle: false,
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
              ),
            ),
          ],
        ),
      ],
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
    return SafeArea(
      child: Row(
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
      ),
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
                  headingWidget(context),
                  50.toSpace(),
                  infoWidget(),
                  50.toSpace(),
                  mobile(context),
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

Widget countryPicker(BuildContext context, {Country? selectedCountry, Function(Country)? onSelect}) {
  String? getFormattedCounter() {
    if (selectedCountry == null) return null;
    return '${selectedCountry.flagEmoji}  +${selectedCountry.phoneCode}';
  }

  return InkWell(
    /// commented as now it is fixed for US (United states)
    // onTap: () {
    //   showCountryPicker(
    //     context: context,
    //     onSelect: onSelect,
    //   );
    // },
    child: Container(
      height: 60.h,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.all(
          Radius.circular(50.r),
        ),
        color: BaseColor.white,
      ),
      padding: const EdgeInsets.symmetric(horizontal: 10),
      child: Row(
        children: [
          Text(getFormattedCounter() ?? '+1',
              style: AppFontStyle.poppinsRegular.copyWith(
                color: BaseColor.textColor,
                overflow: TextOverflow.clip,
                fontSize: 16.0,
                fontWeight: FontWeight.w500,
              )),
          6.toSpace(vertical: false),
          const Icon(
            Icons.arrow_drop_down_sharp,
          )
        ],
      ),
    ),
  );
}
