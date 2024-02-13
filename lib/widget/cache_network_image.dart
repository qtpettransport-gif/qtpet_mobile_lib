import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../constant/color.dart';

Widget commonCachedNetwork(String image, {Color? loaderColor}) {
  return CachedNetworkImage(
    fit: BoxFit.cover,
    imageUrl: image,
    placeholder: (context, url) => Center(
        child: SizedBox(
      height: 15.0,
      width: 15.0,
      child: CircularProgressIndicator(
        color: loaderColor ?? BaseColor.white,
        strokeWidth: 1,
      ),
    )),
    errorWidget: (context, url, error) => const Icon(
      Icons.error,
    ),
  );
}
