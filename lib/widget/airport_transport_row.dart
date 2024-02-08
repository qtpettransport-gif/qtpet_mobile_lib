import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:qtpet_mobile_lib/constant/app_assets.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';

class AirportTransportRow extends StatelessWidget {
  const AirportTransportRow({Key? key, this.tackOffAirportName = 'Airport 1', this.landingAirportName = 'Airport 2'})
      : super(key: key);
  final String tackOffAirportName, landingAirportName;

  Widget _icon({required String svg, required String name}) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(svg),
        5.toSpace(),
        Text(
          name,
          textAlign: TextAlign.center,
          style: AppFontStyle.poppinsMedium.copyWith(
            fontSize: 12,
            color: BaseColor.black,
          ),
        ),
        // 6.toSpace(),
        // 2.5.toSpace(),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      // mainAxisAlignment: MainAxisAlignment.end,
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        _icon(svg: BaseSvg.airplaneTackOff, name: tackOffAirportName),
        5.toSpace(vertical: false),
        Flexible(
          child: Stack(
            alignment: Alignment.center,
            children: [
              const MySeparator(
                color: Color(0xFF707070),
                height: 1.5,
                dashWidth: 2.5,
              ),
              Icon(
                CupertinoIcons.airplane,
                color: BaseColor.blueMain,
                size: 20.h,
              )
            ],
          ),
        ),
        5.toSpace(vertical: false),
        _icon(svg: BaseSvg.airplaneLanding, name: landingAirportName),
      ],
    );
  }
}

class MySeparator extends StatelessWidget {
  const MySeparator({Key? key, this.height = 1, this.dashWidth = 10.0, this.color = Colors.black}) : super(key: key);
  final double height;
  final Color color;
  final double dashWidth;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (BuildContext context, BoxConstraints constraints) {
        final boxWidth = constraints.constrainWidth();
        final dashHeight = height;
        final dashCount = (boxWidth / (2 * dashWidth)).floor();
        return Flex(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          direction: Axis.horizontal,
          children: List.generate(
            dashCount,
            (_) {
              return SizedBox(
                width: dashWidth,
                height: dashHeight,
                child: DecoratedBox(
                  decoration: BoxDecoration(color: color),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
