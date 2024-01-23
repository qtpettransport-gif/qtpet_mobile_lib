import 'package:flutter/material.dart';


Widget backgroundWidget({
  required Widget children,
  required EdgeInsets padding,
  required String image,
}) {
  return Container(
    padding: padding,
    height: double.infinity,
    width: double.infinity,
    decoration: BoxDecoration(
      image: DecorationImage(
        image: AssetImage(
          image,
        ),
        fit: BoxFit.fill,
      ),
    ),
    child: Padding(
      padding: padding,
      child: children,
    ),
  );
}
