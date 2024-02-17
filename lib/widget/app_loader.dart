import 'package:flutter/cupertino.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({Key? key, this.color,this.radius}) : super(key: key);
  final Color? color;
  final double? radius;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoActivityIndicator(
        radius:radius?? 20,
        color: color ?? BaseColor.blueMain,
      ),
      // child: CircularProgressIndicator(),
    );
  }
}
