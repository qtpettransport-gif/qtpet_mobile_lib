import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:qtpet_mobile_lib/widget/app_loader.dart';
import '../constant/color.dart';
import '../constant/font_style.dart';
export 'package:cached_network_image/cached_network_image.dart';

Widget commonCachedNetwork(String image, {Color? loaderColor}) {
  return CachedNetworkImage(
    fit: BoxFit.cover,
    cacheKey: getAWSCacheKey(image),
    imageUrl: image,
    placeholder: (context, url) =>
        Center(
          child: SizedBox(
            height: 15.0,
            width: 15.0,
            child: AppLoader(
              color: loaderColor ?? BaseColor.white,
            ),
          ),
        ),
    errorWidget: (context, url, error) =>
    const Icon(
      Icons.error,
    ),
  );
}

String? getAWSCacheKey(String url) {
  return url.contains('s3.amazonaws.com') ? url
      .split('?')
      .firstOrNull : null;
}

Widget roundedCachedNetwork({
  required String url,
  Color? loaderColor,
  Color? color,
  double? imageRadius,
  String? userName,
  String? placeHolderPath,
  double? userNameSize,
  double? containerHeightWidth,
  double? placeHolderHeightWidth,
}) {
  final placeHolderIMGWidget = Center(
    child: Image.asset(
      placeHolderPath ?? '',
      width: placeHolderHeightWidth,
      height: placeHolderHeightWidth,
      fit: BoxFit.cover,
      alignment: Alignment.center,
    ),
  );
  final textWidget = Center(
    child: Text(
      userName ?? '',
      textAlign: TextAlign.center,
      style: AppFontStyle.poppinsSemiBold.copyWith(
        color: BaseColor.blueMain,
        fontSize: userNameSize ?? 20.0,
      ),
    ),
  );
  return Container(
    height: containerHeightWidth ?? 100,
    width: containerHeightWidth ?? 100,
    alignment: Alignment.center,
    decoration: BoxDecoration(
      color: color ?? BaseColor.white,
      shape: BoxShape.circle,
    ),
    child: ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: (url.isEmpty)
          ? (placeHolderPath?.isNotEmpty ?? false)
          ? placeHolderIMGWidget
          : textWidget
          : CachedNetworkImage(
        cacheKey: getAWSCacheKey(url),
        alignment: Alignment.center,
        fadeInCurve: Curves.bounceInOut,
        fadeOutCurve: Curves.bounceInOut,
        width: containerHeightWidth ?? 100,
        height: containerHeightWidth ?? 100,
        fit: BoxFit.cover,
        imageUrl: url,
        placeholder: (context, url) =>
            Center(
              child: AppLoader(
                color: loaderColor ?? BaseColor.blueMain,
                radius: imageRadius ?? 10,
              ),
            ),
        errorWidget: (context, url, error) {
          if (placeHolderPath != null) {
            return placeHolderIMGWidget;
          }
          return textWidget;
        },
      ),
    ),
  );
}
