import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

class SendImageView extends StatelessWidget {

  const SendImageView({
    Key? key,
    this.onSend,
    required this.path,
  }) : super(key: key);
  final String path;
  final VoidCallback? onSend;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      floatingActionButton: GestureDetector(
        onTap: () {
          Navigator.pop(context, path);
        },
        child: CircleAvatar(
          radius: 30,
          backgroundColor: BaseColor.white,
          child: Icon(Icons.send, color: BaseColor.blueMain),
        ),
      ),
      body: Stack(
        children: [
          PhotoView(
            imageProvider: FileImage(File(path)),
            backgroundDecoration: BoxDecoration(
              color: BaseColor.grayBackgroundColor,
            ),
          ),
          SafeArea(
            child: CupertinoNavigationBarBackButton(color: BaseColor.black),
          ),
        ],
      ),
    );
  }
}
