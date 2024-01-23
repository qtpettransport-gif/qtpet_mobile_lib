library qtpet_mobile_lib;

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';
import '../constant/custom_button.dart';
import '../model/welcome_model.dart';

Widget onBoardingWidget({
  required BuildContext context,
  required ScrollBehavior customScrollBehavior,
  int? itemCount,
  required List<WelcomeModel> items,
  void Function(int)? onPageChanged,
  PageController? controller,
  required String logo,
  required String qtPetTransportText,
  TextStyle? qtPetTransportStyle,
  TextStyle? headingStyle,
  TextStyle? descStyle,
  required int currentPage,
  Function()? handelNext,
  required String buttonText,
  Function()? onLogin,
  required String loginText,
  TextStyle? loginButtonStyle,
  TextStyle? nextButtonStyle,
}) {
  return Scaffold(
    body: ScrollConfiguration(
      behavior: customScrollBehavior,
      child: PageView.builder(
        itemCount: itemCount,
        itemBuilder: (context, index) {
          return centerWidget(
            items[index],
            logo,
            qtPetTransportText,
            qtPetTransportStyle,
            headingStyle,
            descStyle,
          );
        },
        onPageChanged: onPageChanged,
        controller: controller,
      ),
    ),
    bottomNavigationBar: bottomWidget(
      context,
      items,
      currentPage,
      handelNext,
      buttonText,
      onLogin,
      loginText,
      loginButtonStyle,
   nextButtonStyle,
    ),
  );
}

Widget centerWidget(
  WelcomeModel item,
  String logo,
  String qtPetTransportText,
  TextStyle? qtPetTransportStyle,
  TextStyle? headingStyle,
  TextStyle? descStyle,
) {
  return Container(
    alignment: Alignment.center,
    padding: EdgeInsets.only(left: 20.h, right: 20.h, top: 80.h, bottom: 20.0),
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Hero(
              tag: 1,
              child: Image.asset(
                logo,
                height: 50.h,
              ),
            ),
            SizedBox(
              width: 30.h,
            ),
            Text(
              qtPetTransportText,
              textAlign: TextAlign.center,
              style: qtPetTransportStyle,
            ),
          ],
        ),
        Image.asset(
          item.image ?? '',
          height: 200,
        ),
        Column(
          children: [
            Text(
              item.heading ?? '',
              textAlign: TextAlign.center,
              style: headingStyle,
            ),
            const SizedBox(
              height: 10.0,
            ),
            Text(
              item.desc ?? '',
              textAlign: TextAlign.center,
              style: descStyle,
            ),
          ],
        )
      ],
    ),
  );
}

Widget bottomWidget(
  BuildContext context,
  List<WelcomeModel> items,
  int currentPage,
  Function()? handelNext,
  String buttonText,
  Function()? onLogin,
  String loginText,
  TextStyle? loginButtonStyle,
    TextStyle? nextButtonStyle,
) {
  return Container(
    padding: const EdgeInsets.all(20.0),
    height: MediaQuery.of(context).size.height / 4.5,
    alignment: Alignment.bottomCenter,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        indicatorWidget(items, currentPage),
        nextButton(
          handelNext,
          buttonText,
 nextButtonStyle,
        ),
        logInButton(
          onLogin,
          loginText,
          loginButtonStyle,
        ),
      ],
    ),
  );
}

Widget indicatorWidget(
  List<WelcomeModel> items,
  int currentPage,
) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.center,
    children: List.generate(
      items.length,
      (index) => AnimatedContainer(
        margin: const EdgeInsets.all(2.0),
        height: currentPage == index ? 11.h : 10.h,
        width: currentPage == index ? 11.h : 10.h,
        duration: const Duration(
          milliseconds: 400,
        ),
        decoration: BoxDecoration(
            color: currentPage == index
                ? AppColors.blueMain
                : AppColors.lightGreyColor,
            shape: BoxShape.circle),
      ),
    ),
  );
}

Widget nextButton(
  Function()? handelNext,
  String buttonText,
  TextStyle? nextButtonStyle,
) {
  return commonButton(
    onTap: handelNext,
    padding: const EdgeInsets.all(8.0),
    buttonText: buttonText,
    textColor: AppColors.white,
    backgroundColor: AppColors.blueMain,
    textStyle: nextButtonStyle,
  );
}

Widget logInButton(
  Function()? onLogin,
  String loginText,
  TextStyle? loginButtonStyle,
) {
  return InkWell(
    onTap: onLogin,
    child: Text(
      loginText,
      textAlign: TextAlign.center,
      style: loginButtonStyle,
    ),
  );
}
