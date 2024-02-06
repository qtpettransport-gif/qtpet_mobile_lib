library qtpet_mobile_lib;

import 'dart:developer';

import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constant/color.dart';

// ignore: must_be_immutable
class CustomDropDown<T> extends StatefulWidget {
  final String? title;

  final double? heights;

  final String? hintTexts;

  final TextStyle textInputTextStyle;
  final TextStyle hintTextStyle;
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
  final TextStyle? titleStyle;
  final TextStyle? spanStyle;

  CustomDropDown({
    this.selectedValue,
    this.padding,
    this.heights,
    this.title,
    this.hintTexts,
    required this.textInputTextStyle,
    required this.hintTextStyle,
    this.width,
    this.showTitle = false,
    this.isRequired = false,
    Key? key,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    required this.itemList,
    required this.onChanged,
    required this.titleStyle,
    required this.spanStyle,
  }) : super(key: key);

  @override
  State<CustomDropDown> createState() => _CustomTextFieldState<T>();
}

class _CustomTextFieldState<T> extends State<CustomDropDown<T>> {
  DateTime selectedDateTime = DateTime.now();

  @override
  initState() {
    print('T type $T');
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
                  style: widget.titleStyle,
                  children: <TextSpan>[
                    widget.isRequired
                        ? TextSpan(text: "*", style: widget.spanStyle)
                        : const TextSpan(),
                  ],
                ),
              )
            : const SizedBox.shrink(),
        Container(
          margin: EdgeInsets.only(top: widget.showTitle ? 10.h : 0),
          decoration: BoxDecoration(
            border: Border.all(color: widget.borderColor ?? AppColors.white),
            color: widget.backgroundColor ?? AppColors.white,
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
                    padding: widget.padding??EdgeInsets.only(
                        left: 15.h, right: 10.h, top: 10.h, bottom: 10.h),
                    hint: Padding(
                      padding: EdgeInsets.only(left: 3.w),
                      child: Text(
                        widget.hintTexts ?? "",
                        style: widget.hintTextStyle,
                      ),
                    ),
                    icon: Padding(
                      padding: EdgeInsets.only(right: 3.w),
                      child: const Align(
                        alignment: Alignment.centerRight,
                        child: Icon(
                          Icons.keyboard_arrow_down_rounded,
                          color: AppColors.black,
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
                                style: widget.textInputTextStyle),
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
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                style: widget.textInputTextStyle),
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
