import 'package:flutter/cupertino.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({Key? key, this.color}) : super(key: key);
  final Color? color;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoActivityIndicator(
        radius: 20,
        color: color ?? BaseColor.blueMain,
      ),
      // child: CircularProgressIndicator(),
    );
  }
}
