import 'package:flutter/material.dart';
import 'package:qtpet_mobile_lib/constant/color.dart';
import 'package:qtpet_mobile_lib/constant/font_style.dart';

class NotificationCountNotifier extends ChangeNotifier {
  static final instance = NotificationCountNotifier._();

  NotificationCountNotifier._();

  int unreadTotalCount = 0;

  updateUnreadTotalCount(data) {
    unreadTotalCount = int.tryParse(data.toString()) ?? 0;
    notifyListeners();
  }
}

class NotificationCountWidget extends StatelessWidget {
  const NotificationCountWidget({Key? key, required this.child}) : super(key: key);
  final Widget child;

  NotificationCountNotifier get _model => NotificationCountNotifier.instance;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _model,
      builder: (context, _) {
        return Badge(
          // isLabelVisible: false,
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
