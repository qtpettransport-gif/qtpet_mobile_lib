import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';
import 'dart:async';

class DefaultAppBarController extends ChangeNotifier {
  static final instance = DefaultAppBarController._();

  DefaultAppBarController._();

  bool _activeCall = false;

  String? get heplerText {
    if (ringing) {
      return 'Ringing...';
    } else if (_timer?.isActive == false) {
      return 'Reconnecting...';
    }
    return null;
  }

  bool get activeCall => _activeCall;

  bool get ringing => _time == 0;
  int _time = 0;
  Timer? _timer;
  VoidCallback? onTapActiveCall;

  stopTimer() {
    _timer?.cancel();
    resetCallTime();
  }

  resetCallTime() {
    callTime = 0;
  }

  startTimer() {
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      callTime++;
      print('Call time $_time');
    });
  }

  int get callTime => _time;

  set callTime(int time) {
    _time = time;
    print('set timer----- $time');
    notifyListeners();
  }

  set activeCall(bool val) {
    _activeCall = val;
    notifyListeners();
  }
}

Widget availableCallWidget() {
  return Container(
    width: double.infinity,
    padding: const EdgeInsets.symmetric(
      horizontal: 5.0,
    ),
    child: Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Icon(
              Icons.call,
              color: BaseColor.white,
              size: 18.0,
            ),
            const SizedBox(
              width: 3.0,
            ),
            Text(
              'Tap to return to call ',
              textAlign: TextAlign.start,
              style: AppFontStyle.poppinsMedium.copyWith(
                fontSize: 15.0,
              ),
            ),
          ],
        ),
        ListenableBuilder(
            listenable: DefaultAppBarController.instance,
            builder: (context, _) {
              return Text(
                DefaultAppBarController.instance.heplerText ??
                    _getTime(DefaultAppBarController.instance._time),
                textAlign: TextAlign.start,
                style: AppFontStyle.poppinsMedium.copyWith(
                  fontSize: 15.0,
                ),
              );
            })
      ],
    ),
  );
}

String _getTime(int time) {
  return '${_formatTime(time / 60)} : ${_formatTime(time.remainder(60))}';
}

String _formatTime(num t) {
  return t.toInt().toString().padLeft(2, '0');
}

// ignore: camel_case_types
class defaultAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final bool showBack;
  final bool hideActiveCall;
  final Color? color;
  final Color? bgColor;
  final Widget? titleWidget;
  final Function()? onBackPressed, onTitleClick;
  final List<Widget>? actions;
  final Widget? flexibleSpace;

  const defaultAppBar(
    this.title, {
    Key? key,
    this.showBack = true,
    this.hideActiveCall = false,
    this.color,
    this.flexibleSpace,
    this.onTitleClick,
    this.bgColor,
    this.titleWidget,
    this.onBackPressed,
    this.actions,
  }) : super(key: key);

  bool get showActiveCall =>
      DefaultAppBarController.instance._activeCall && !hideActiveCall;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
        listenable: DefaultAppBarController.instance,
        builder: (context, _) {
          return showActiveCall
              ? GestureDetector(
                  onTap: DefaultAppBarController.instance.onTapActiveCall,
                  child: AppBar(
                    automaticallyImplyLeading: false,
                    title: availableCallWidget(),
                    backgroundColor: BaseColor.green,
                    bottom: PreferredSize(
                      preferredSize: const Size.fromHeight(kToolbarHeight),
                      child: GestureDetector(
                        onTap: () {},
                        child: _defaultAppBar(
                          title,
                          bgColor: bgColor == BaseColor.transparent
                              ? const Color(0xff4B89E0)
                              : bgColor,
                          titleWidget: titleWidget,
                          flexibleSpace: flexibleSpace,
                          color: color,
                          showBack: showBack,
                          actions: actions,
                          onBackPressed: onBackPressed,
                        ),
                      ),
                    ),
                  ),
                )
              : _defaultAppBar(
                  title,
                  onTitleClick: onTitleClick,
                  bgColor: bgColor,
                  titleWidget: titleWidget,
                  color: color,
                  showBack: showBack,
                  flexibleSpace: flexibleSpace,
                  actions: actions,
                  onBackPressed: onBackPressed,
                );
        });
  }

  @override
  Size get preferredSize =>
      Size.fromHeight(kToolbarHeight * (showActiveCall ? 2 : 1));
}

// /// we will update value from material app
// AppBar defaultAppBar2(
//   String title, {
//   bool showBack = true,
//   bool hideActiveCall = false,
//   Color? color,
//   Color? bgColor,
//   Widget? titleWidget,
//   Function()? onBackPressed,
//   List<Widget>? actions,
// }) {
//   final showActiveCall = DefaultAppBarController.instance._activeCall;
//   if (showActiveCall && !hideActiveCall) {
//     return AppBar(
//       automaticallyImplyLeading: false,
//       title: availableCallWidget(),
//       backgroundColor: BaseColor.green,
//       bottom: _defaultAppBar(
//         title,
//         bgColor: bgColor == BaseColor.transparent
//             ? const Color(0xff4B89E0)
//             : bgColor,
//         titleWidget: titleWidget,
//         color: color,
//         showBack: showBack,
//         actions: actions,
//         onBackPressed: onBackPressed,
//       ),
//     );
//   } else {
//     return _defaultAppBar(
//       title,
//       bgColor: bgColor,
//       titleWidget: titleWidget,
//       color: color,
//       showBack: showBack,
//       actions: actions,
//       onBackPressed: onBackPressed,
//     );
//   }
//   // return ;
// }

AppBar _defaultAppBar(String title,
    {bool showBack = true,
    Color? color,
    Color? bgColor,
    Widget? titleWidget,
    Widget? flexibleSpace,
    Function()? onBackPressed,
    Function()? onTitleClick,
    List<Widget>? actions}) {
  return AppBar(
    elevation: 0,
    scrolledUnderElevation: 0,
    // brightness: Brightness.light,
    backgroundColor: bgColor ?? BaseColor.headerBarColor,
    // systemOverlayStyle: SystemUiOverlayStyle(
    //   statusBarColor: Colors.black,
    // ),
    leading: showBack
        ? CupertinoNavigationBarBackButton(
            color: color ?? BaseColor.black,
            onPressed: onBackPressed,
          )
        : null,
    // leadingWidth: 40.w,
    centerTitle: false,
    flexibleSpace: flexibleSpace,
    actions: actions,
    title: titleWidget ??
        GestureDetector(
          onTap: onTitleClick,
          child: Text(
            title,
            style: AppFontStyle.poppinsMedium
                .copyWith(fontSize: 22, color: color ?? BaseColor.black),
          ),
        ),
  );
}
