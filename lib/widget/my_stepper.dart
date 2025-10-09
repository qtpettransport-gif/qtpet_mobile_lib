import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';
import 'package:qtpet_mobile_lib/extensions/space_extension.dart';

class MyStepperData {
  // bool active(int? currentStep) => currentStep == null ? false : status <= currentStep;
  String? title, subTitle;
  int status;
  bool active;

  MyStepperData({
    this.title,
    required this.status,
    this.subTitle,
    this.active = false,
  });
}

class MyStepper extends StatelessWidget {
  const MyStepper(
      {Key? key,
      required this.list,
      this.isReversed = true,
      this.subTitleBuilder,
      this.itemHeight = 90})
      : super(key: key);
  final List<MyStepperData> list;
  final double itemHeight;
  final bool isReversed;

  // final void Function(int status)? onDoneTap;
  final Widget Function(MyStepperData stepperData)? subTitleBuilder;

  Widget _circle(bool active) => active
      ? Radio(
          activeColor: BaseColor.blueMain,
          value: 'value',
          groupValue: 'value',
          onChanged: (value) {},
        )
      // Icon(Icons.radio_button_on,color: BaseColors.blueMain,)
      : CircleAvatar(
          backgroundColor:
              active ? BaseColor.transparent : const Color(0xFF676666),
          radius: 10,
        );

  List<MyStepperData> get getList => isReversed ? list.reversed.toList() : list;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: List.generate(getList.length, (index) => stepperItem(index)),
    );
  }

  int get lastItemIndex => getList.length - 1;

  bool dividerIsActive(int index) {
    if (isReversed) {
      if (index == lastItemIndex) return false;
      return getList[index + 1].active;
    } else {
      return getList[index].active;
    }
  }

  Widget stepperItem(int index) {
    MyStepperData data = getList[index];
    return SizedBox(
      height: index == lastItemIndex ? null : itemHeight,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            children: <Widget>[
              SizedBox(
                height: 20,
                width: 20,
                child: _circle(data.active),
              ),
              //don't want to show divider at last element
              if (index !=
                  lastItemIndex) // if (index < lastItemIndex) both are same
                Expanded(
                  child: VerticalDivider(
                    width: 1,
                    color: dividerIsActive(index)
                        ? BaseColor.blueMain
                        : BaseColor.indicatorColor.withValues(alpha: .6),
                  ),
                ),
            ],
          ),
          13.toSpace(),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.title ?? '',
                style: AppFontStyle.poppinsMedium.copyWith(
                  color: data.active
                      ? BaseColor.blueMain
                      : BaseColor.indicatorColor.withValues(alpha: .8),
                  fontSize: 16,
                  height: 1,
                ),
              ),
              15.toSpace(),
              if (subTitleBuilder != null) subTitleBuilder!(data)
            ],
          ),
        ],
      ),
    );
  }
}
