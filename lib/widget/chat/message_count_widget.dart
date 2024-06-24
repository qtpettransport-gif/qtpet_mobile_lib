import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';
import 'dart:developer';

class MessageCountNotifier extends ChangeNotifier {
  static final instance = MessageCountNotifier._();

  MessageCountNotifier._();

  int unreadTotalCount = 0;

  updateUnreadTotalCount(data) {
    unreadTotalCount = int.tryParse(data.toString()) ?? 0;
    log("unreadTotalCount=====> $unreadTotalCount");
    notifyListeners();
  }
}

class MessageCountWidget extends StatelessWidget {
  const MessageCountWidget({Key? key, required this.child}) : super(key: key);
  final Widget child;

  MessageCountNotifier get _model => MessageCountNotifier.instance;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _model,
      builder: (context, _) {
        return Badge(
          isLabelVisible: _model.unreadTotalCount > 0,
          backgroundColor: BaseColor.orangeMain,
          label: Text(

            _model.unreadTotalCount.toString(),
            style: AppFontStyle.poppinsBold.copyWith(
              fontSize: 8.0,
              color: BaseColor.white,
            ),
          ),
          child: child,
        );
      },
    );
  }
}
