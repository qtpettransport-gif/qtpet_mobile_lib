library qtpet_mobile_lib;

import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';
import '../constant/font_style.dart';

// ignore: must_be_immutable
class CustomDropDown<T> extends StatefulWidget {
  final String? title;

  final double? heights;

  final String? hintTexts;

  final double? width;
  final bool showTitle;
  final bool isRequired;

  final Color? backgroundColor;
  final Color? borderColor;
  final BorderRadiusGeometry? borderRadius;
  final EdgeInsetsGeometry? padding;
  final List<T> itemList;
  T? selectedValue;

  // final Function(T) onChanged;
  final ValueChanged<T?> onChanged;
  double? titleFontSize;
  Color? titleColor;
  Color? hintTextColor;
  double? hintTextSize;
  Color? inputFieldTextColor;
  double? inputFieldTextSize;

  CustomDropDown({
    this.selectedValue,
    this.padding,
    this.heights,
    this.title,
    this.hintTexts,
    this.width,
    this.showTitle = false,
    this.isRequired = false,
    Key? key,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    required this.itemList,
    required this.onChanged,
    this.titleFontSize,
    this.titleColor,
    this.hintTextColor,
    this.hintTextSize,
    this.inputFieldTextSize,
    this.inputFieldTextColor,
  }) : super(key: key);

  @override
  State<CustomDropDown> createState() => _CustomTextFieldState<T>();
}

class _CustomTextFieldState<T> extends State<CustomDropDown<T>> {
  DateTime selectedDateTime = DateTime.now();

  @override
  initState() {
    log('T type $T');
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        widget.showTitle
            ? RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  text: widget.title ?? "",
                  style: AppFontStyle.poppinsMedium.copyWith(
                    fontSize: widget.titleFontSize ?? 15,
                    color: widget.titleColor ?? BaseColor.white,
                    overflow: TextOverflow.ellipsis,
                  ),
                  children: <TextSpan>[
                    widget.isRequired
                        ? TextSpan(
                            text: "*",
                            style: AppFontStyle.poppinsBold.copyWith(
                              color: BaseColor.red,
                              fontSize: 15.0,
                            ))
                        : const TextSpan(),
                  ],
                ),
              )
            : const SizedBox.shrink(),
        Container(
          margin: EdgeInsets.only(top: widget.showTitle ? 10.h : 0),
          decoration: BoxDecoration(
            border: Border.all(color: widget.borderColor ?? BaseColor.white),
            color: widget.backgroundColor ?? BaseColor.white,
            borderRadius:
                widget.borderRadius ?? BorderRadius.all(Radius.circular(50.r)),
          ),
          height: widget.heights ?? 60.h,
          width: widget.width ?? double.infinity,
          clipBehavior: Clip.hardEdge,
          alignment: Alignment.center,
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: DropdownButtonHideUnderline(
                  child: DropdownButton<T>(
                    onTap: widget.itemList.isEmpty
                        ? () {
                            log('itemList is empty');
                            ScaffoldMessenger.of(context).showSnackBar(
                              SnackBar(
                                content: Text(
                                  'No ${widget.title ?? 'item'} Found',
                                ),
                              ),
                            );
                          }
                        : null,
                    padding: widget.padding ??
                        EdgeInsets.only(
                            left: 15.h, right: 10.h, top: 10.h, bottom: 10.h),
                    hint: Padding(
                      padding: EdgeInsets.only(left: 3.w),
                      child: Text(
                        widget.hintTexts ?? "",
                        style: AppFontStyle.poppinsRegular.copyWith(
                          color: widget.hintTextColor ?? BaseColor.hintColor,
                          overflow: TextOverflow.clip,
                          fontSize: widget.hintTextSize ?? 15.0,
                        ),
                      ),
                    ),
                    icon: Padding(
                      padding: EdgeInsets.only(right: 3.w),
                      child: Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: BaseColor.black,
                          size: 30,
                        ),
                      ),
                    ),
                    isExpanded: true,
                    itemHeight: 50,
                    value: widget.selectedValue,
                    onChanged: (T? newValue) {
                      setState(() => widget.selectedValue = newValue);
                      widget.onChanged(newValue);
                    },
                    selectedItemBuilder: (BuildContext context) {
                      return widget.itemList.map((value) {
                        return Padding(
                          padding: EdgeInsets.only(left: 4.w),
                          child: Align(
                            alignment: Alignment.centerLeft,
                            child: Text(widget.selectedValue?.toString() ?? '',
                                textAlign: TextAlign.left,
                                style: AppFontStyle.poppinsMedium.copyWith(
                                  color: widget.inputFieldTextColor ??
                                      BaseColor.textColor,
                                  overflow: TextOverflow.clip,
                                  fontSize: widget.inputFieldTextSize ?? 15.0,
                                )),
                          ),
                        );
                      }).toList();
                    },
                    items: widget.itemList.map(
                      (value) {
                        return DropdownMenuItem<T>(
                          value: value,
                          child: Padding(
                            padding: EdgeInsets.only(left: 4.w, top: 5.h),
                            child: Text(value.toString(),
                                textAlign: TextAlign.left,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: AppFontStyle.poppinsMedium.copyWith(
                                  color: widget.inputFieldTextColor ??
                                      BaseColor.textColor,
                                  overflow: TextOverflow.clip,
                                  fontSize: widget.inputFieldTextSize ?? 15.0,
                                )),
                          ),
                        );
                      },
                    ).toList(),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
