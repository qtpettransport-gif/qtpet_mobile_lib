import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/widget/app_loader.dart';

class SettingTile extends StatelessWidget {
  const SettingTile({
    Key? key,
    required this.text,
    this.icon,
    this.press,
    required this.color,
  }) : super(key: key);

  final String? text, icon;
  final VoidCallback? press;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Row(
            children: [
              SvgPicture.asset(
                icon ?? '',
                // ignore: deprecated_member_use
                color: color,
                width: 20,
              ),
              20.toSpace(),
              Expanded(
                child: Text(
                  text ?? '',
                  style: AppFontStyle.poppinsMedium.copyWith(
                    fontSize: 17.0.sp,
                    color: BaseColor.black,
                  ),
                ),
              ),
              Icon(
                Icons.arrow_forward_ios,
                size: 18.sp,
                color: BaseColor.black,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class NotificationTile extends StatelessWidget {
  const NotificationTile({
    Key? key,
    required this.text,
    this.icon,
    this.press,
    required this.color,
    required this.value,
    required this.onChange,
    required this.isLoading,
  }) : super(key: key);
  final String? text, icon;
  final VoidCallback? press;
  final Function(bool)? onChange;
  final Color color;
  final bool value;
  final bool isLoading;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: press,
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 8),
        child: Container(
          decoration: BoxDecoration(borderRadius: BorderRadius.circular(10)),
          child: Row(
            children: [
              SvgPicture.asset(
                icon ?? '',
                // ignore: deprecated_member_use
                color: color,
                width: 20,
              ),
              20.toSpace(),
              Expanded(
                child: Text(
                  text ?? '',
                  style: AppFontStyle.poppinsMedium.copyWith(
                    fontSize: 17.0.sp,
                    color: BaseColor.black,
                  ),
                ),
              ),
              if (isLoading)
                SizedBox(
                  child: AppLoader(
                    color: BaseColor.blueMain,
                    radius: 15.0,
                  ),
                ),
              10.toSpace(
                vertical: false,
              ),
              Transform.scale(
                scale: 0.8,
                child: CupertinoSwitch(
                  value: value,
                  onChanged: onChange,
                  activeTrackColor: BaseColor.blueMain,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
