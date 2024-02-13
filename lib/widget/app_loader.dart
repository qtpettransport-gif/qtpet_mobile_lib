import 'package:flutter/cupertino.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';

class AppLoader extends StatelessWidget {
  const AppLoader({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Center(
      child: CupertinoActivityIndicator(
        radius: 20,
        color: BaseColor.blueMain,
      ),
      // child: CircularProgressIndicator(),
    );
  }
}
