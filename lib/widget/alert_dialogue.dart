import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';
import 'package:qtpet_mobile_lib/widget/app_loader.dart';

class AlertDialogueWidget extends StatefulWidget {
  final String? title, subTitle, cancel, ok;
  final Color? titleColor, loaderColor;

  final VoidCallback onOk;
  final VoidCallback? onCancelPressed;
  final bool loading;
  final bool? isCross;
  final Widget? content;
  final double? titleBottomSpace;
  final double? loaderRadius;

  const AlertDialogueWidget({
    Key? key,
    this.title,
    this.loaderColor,
    this.titleColor,
    this.isCross,
    this.loaderRadius,
    this.subTitle,
    this.titleBottomSpace,
    this.cancel,
    this.ok,
    required this.onOk,
    this.onCancelPressed,
    this.loading = false,
    this.content,
  }) : super(key: key);

  @override
  State<AlertDialogueWidget> createState() => _AlertDialogueWidgetState();
}

class _AlertDialogueWidgetState extends State<AlertDialogueWidget> {
  static const double padding = 20;

  @override
  void initState() {
    super.initState();
  }

  @override
  void dispose() {
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(padding),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: contentBox(context),
    );
  }

  contentBox(context) {
    return SizedBox(
      width: double.infinity,
      child: Stack(
        children: <Widget>[
          Positioned(
            child: Container(
              margin: const EdgeInsets.all(
                10,
              ),
              padding: EdgeInsets.only(
                  left: 20.w, top: 15, right: 20.w, bottom: 5.h),
              decoration: BoxDecoration(
                shape: BoxShape.rectangle,
                color: BaseColor.white,
                borderRadius: BorderRadius.circular(padding),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  Text(
                    widget.title ?? '',
                    textAlign: TextAlign.start,
                    style: AppFontStyle.poppinsMedium.copyWith(
                      fontSize: 16,
                      color: widget.titleColor ?? BaseColor.black,
                    ),
                  ),
                  SizedBox(
                    height: widget.titleBottomSpace ?? 10.h,
                  ),
                  Text(
                    widget.subTitle ?? '',
                    textAlign: TextAlign.start,
                    style: AppFontStyle.poppinsRegular.copyWith(
                      fontSize: 15,
                      color: BaseColor.indicatorColor,
                    ),
                  ),
                  Container(
                    child: widget.content,
                  ),
                  SizedBox(
                    height: 10.h,
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      TextButton(
                        onPressed: () {
                          if (widget.onCancelPressed != null) {
                            widget.onCancelPressed!();
                          } else {
                            Navigator.of(context).pop();
                          }
                        },
                        child: Text(
                          widget.cancel ?? 'CANCEL',
                          style: AppFontStyle.poppinsMedium.copyWith(
                              fontSize: 14, color: BaseColor.blueMain),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          widget.onOk();
                        },
                        child: Center(
                          child: widget.loading
                              ? SizedBox(
                                  height: 10,
                                  width: 10,
                                  child: AppLoader(
                                    radius: widget.loaderRadius,
                                    color: widget.loaderColor ??
                                        BaseColor.blueMain,
                                  ),
                                )
                              : Text(
                                  widget.ok ?? 'OK',
                                  style: AppFontStyle.poppinsMedium.copyWith(
                                      fontSize: 14, color: BaseColor.blueMain),
                                ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          if (widget.isCross == true)
            Positioned(
              right: 0,
              top: 0,
              child: GestureDetector(
                onTap: () {
                  Navigator.of(context).pop();
                },
                child: Image.asset(
                  'packages/qtpet_mobile_lib/assets/img/cross_logo.png',
                  height: 45.h,
                ),
              ),
            ),
        ],
      ),
    );
  }
}
