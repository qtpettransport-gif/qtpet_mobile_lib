import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

// ignore: must_be_immutable
class CustomTextField extends StatefulWidget {
  final TextEditingController? controller;
  String? title;
  bool obscureText;

  bool readOnly;

  final TextInputType keyBordType;
  int? maxLines;
  int? minLines;
  double? heights;
  TextAlign? textAligns;
  List<TextInputFormatter>? inputFormatters;
  bool isDigitOnly = false;
  bool expands = false;
  final FocusNode? focusNode;
  TextStyle? textStyles;
  final String? hintTexts;
  Function(String)? onChanges;
  TextStyle? textInputTextStyle;
  TextStyle? hintTextStyle;
  Color? textFieldBackground;
  double? width;
  bool showTitle;
  bool isRequired;
  bool? autoFocus = false;
  final Function()? handler;
  Function()? onTap;

  Color? backgroundColor;
  Color? borderColor;
  final TextInputAction? textInputAction;
  BorderRadius? borderRadius;
  Color? cursorColor;
  TextCapitalization? textCapitalization;
  final void Function(String)? onFieldSubmitted;
  final dynamic suffixIcon;
  final dynamic validateFunction;
  TextStyle? titleStyle;
  TextStyle? spanStyle;
  int? maxLength;
  String? initialValue;

  CustomTextField({
    @required this.controller,
    this.autoFocus,
    this.heights,
    this.title,
    this.maxLines,
    this.minLines,
    this.focusNode,
    this.readOnly = false,
    this.expands = false,
    this.isDigitOnly = false,
    this.obscureText = false,
    this.keyBordType = TextInputType.text,
    this.inputFormatters,
    this.textAligns,
    this.textStyles,
    this.hintTexts,
    this.onChanges,
    this.textInputTextStyle,
    this.hintTextStyle,
    this.textFieldBackground,
    this.width,
    this.showTitle = false,
    this.isRequired = false,
    Key? key,
    this.handler,
    this.textCapitalization,
    this.onTap,
    this.suffixIcon,
    this.textInputAction = TextInputAction.next,
    this.onFieldSubmitted,
    this.backgroundColor,
    this.borderColor,
    this.borderRadius,
    this.cursorColor,
    this.validateFunction,
    this.titleStyle,
    this.spanStyle,
    this.maxLength,
    this.initialValue,
  }) : super(key: key);

  @override
  State<CustomTextField> createState() => _CustomTextFieldState();
}

class _CustomTextFieldState extends State<CustomTextField> {
  DateTime selectedDateTime = DateTime.now();

  InputBorder get border => OutlineInputBorder(
        borderSide: const BorderSide(
          color: AppColors.transparent,
        ),
        borderRadius: widget.borderRadius ?? BorderRadius.circular(50.r),
      );

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        widget.showTitle
            ? RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                  text: widget.title ?? "",
                  style: widget.titleStyle,
                  children: <TextSpan>[
                    widget.isRequired
                        ? TextSpan(
                            text: "*",
                            style: widget.spanStyle,
                          )
                        : const TextSpan(),
                  ],
                ),
              )
            : const SizedBox.shrink(),
        Container(
          margin: EdgeInsets.only(
            top: widget.showTitle ? 10.h : 0,
          ),
          // decoration: BoxDecoration(
          //   border: Border.all(
          //     color: widget.borderColor ?? AppColors.transparent,
          //   ),
          //   // color: widget.backgroundColor ?? AppColors.white,
          //   borderRadius: widget.borderRadius ?? BorderRadius.circular(50.r),
          // ),
          height: widget.heights ?? 60.h,
          width: widget.width ?? double.infinity,
          // clipBehavior: Clip.hardEdge,
          alignment: Alignment.centerLeft,
          padding: EdgeInsets.only(
            left: 6.w,
            right: 4.w,
          ),
          child: TextFormField(
            initialValue: widget.initialValue,
            maxLength: widget.maxLength,
            autofocus: widget.autoFocus ?? false,
            validator: widget.validateFunction,
            cursorColor: widget.cursorColor ?? AppColors.black,
            textCapitalization:
                widget.textCapitalization ?? TextCapitalization.none,
            enableInteractiveSelection: true,
            onFieldSubmitted: widget.onFieldSubmitted,
            // scrollPadding:
            //     EdgeInsets.only(bottom: (widget.heights ?? 60.0) + 10),

            readOnly: widget.readOnly,
            onChanged: widget.onChanges,
            keyboardAppearance: Brightness.light,
            textAlign: widget.textAligns ?? TextAlign.start,
            expands: widget.expands,
            focusNode: widget.focusNode,
            inputFormatters: widget.inputFormatters,
            keyboardType: widget.keyBordType,
            maxLines: widget.maxLines ?? 1,
            minLines: widget.minLines ?? 1,
            obscureText: widget.obscureText,
            controller: widget.controller,
            textInputAction: widget.textInputAction,
            style: widget.textInputTextStyle,
            decoration: InputDecoration(
              filled: true,
              fillColor: widget.backgroundColor ?? AppColors.white,
              errorStyle: TextStyle(
                color: Theme.of(context).colorScheme.error,
                // fontFamily: FontFamily.INTER_REGULAR,
                fontSize: 12.sp,
              ),
              suffixIcon: widget.suffixIcon,
              suffixIconColor: AppColors.suffixColor,
              contentPadding: const EdgeInsets.symmetric(horizontal: 12.0),
              hintStyle: widget.hintTextStyle,
              hintText: widget.hintTexts,
              border: border,
              focusedBorder: border,
              enabledBorder: border,
              errorBorder: border,
              disabledBorder: border,
            ),
            onTap: widget.onTap,
          ),
        ),
      ],
    );
  }
}
