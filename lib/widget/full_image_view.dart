import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:photo_view/photo_view.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/widget/app_loader.dart';
import 'package:qtpet_mobile_lib/widget/cache_network_image.dart';

class FullImageView extends StatelessWidget {
  const FullImageView({Key? key, required this.path}) : super(key: key);

  // String?  path => (Get.arguments is String?) ? Get.arguments : null;
  final String? path;

  static const route = '/imageView';

  @override
  Widget build(BuildContext context) {
    if (path == null) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(
        content: Text('Unable to Load image'),
      ));
      Navigator.pop(context);
    }
    return ColoredBox(
      color: BaseColor.white,
      child: Scaffold(
        backgroundColor: BaseColor.grayBackgroundColor,
        body: Stack(
          children: [
            Hero(
              tag: 'Profile',
              child: PhotoView(
                imageProvider: getProvider(),
                loadingBuilder: (context, event) {
                  return const AppLoader();
                },
                backgroundDecoration: BoxDecoration(
                  color: BaseColor.grayBackgroundColor,
                ),
              ),
            ),
            SafeArea(
              child: CupertinoNavigationBarBackButton(color: BaseColor.black),
            )
          ],
        ),
      ),
    );
  }

  ImageProvider getProvider() {
    if (path!.contains('http')) {
      // return NetworkImage(path!);
      return CachedNetworkImageProvider(path!,cacheKey: getAWSCacheKey(path!));
    } else if (path!.contains('data')) {
      ///for android
      return FileImage(File(path!));
    } else if (path!.contains('/var/mobile')) {
      ///for ios
      return FileImage(File(path!));
    } else if (path!.contains('assets/')) {
      return AssetImage(path!);
    }
    return const AssetImage('');
  }
}
