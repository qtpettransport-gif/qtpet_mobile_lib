library qtpet_mobile_lib;

import 'package:flutter/material.dart';
import 'package:video_player/video_player.dart';

class SplashWidget extends StatefulWidget {
  final VoidCallback onInit;
  final int duration;
  final String video;

  const SplashWidget(
      {Key? key,
      required this.onInit,
      required this.duration,
      required this.video})
      : super(key: key);

  @override
  State<SplashWidget> createState() => _SplashWidgetState();
}

class _SplashWidgetState extends State<SplashWidget> {
  late VideoPlayerController controller;

  @override
  void initState() {
    controller = VideoPlayerController.asset(
      widget.video,
    );
    controller.initialize().then(
          (value) => controller.play(),
        );
    Future.delayed(
      Duration(seconds: widget.duration),
    ).then(
      (value) => widget.onInit(),
    );
    super.initState();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        height: double.infinity,
        width: double.infinity,
        child: AspectRatio(
          aspectRatio: controller.value.aspectRatio,
          child: VideoPlayer(
            controller,
          ),
        ),
        // Image.asset(
        //   AssetImages.splashVideo,
        //   height: double.infinity,
        //   width: double.infinity,
        //   fit: BoxFit.fill,
        // ),
      ),
    );
  }
}
