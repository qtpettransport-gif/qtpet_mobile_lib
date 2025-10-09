import 'dart:developer';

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
  const NotificationCountWidget({Key? key, required this.child})
      : super(key: key);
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


class NewOrderCountNotifier extends ChangeNotifier {
  static final instance = NewOrderCountNotifier._();

  NewOrderCountNotifier._();

  int newOrderCounts = 0;

  updateNewOrderTotalCount(data) {
    newOrderCounts = int.tryParse(data.toString()) ?? 0;
    log(
        'Fire===> getOrderCounts Listen===> newOrderCounts with $newOrderCounts');
    notifyListeners();
  }
}

class NewOrderCountWidget extends StatelessWidget {
  const NewOrderCountWidget({Key? key, required this.child})
      : super(key: key);
  final Widget child;

  NewOrderCountNotifier get _newOrderModel => NewOrderCountNotifier.instance;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _newOrderModel,
      builder: (context, _) {
        return Badge(
          // isLabelVisible: false,
          isLabelVisible: _newOrderModel.newOrderCounts > 0,
          backgroundColor: BaseColor.orangeMain,
          label: Text(
            _newOrderModel.newOrderCounts.toString(),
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


class ResOrderCountNotifier extends ChangeNotifier {
  static final instance = ResOrderCountNotifier._();

  ResOrderCountNotifier._();

  int resOrderCounts = 0;

  updateResOrderTotalCount(data) {
    resOrderCounts = int.tryParse(data.toString()) ?? 0;
    log('ResOrderCounts===> $resOrderCounts');
    notifyListeners();
  }
}

class ResOrderCountWidget extends StatelessWidget {
  const ResOrderCountWidget({Key? key, required this.child})
      : super(key: key);
  final Widget child;

  ResOrderCountNotifier get _resOrderModel => ResOrderCountNotifier.instance;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: _resOrderModel,
      builder: (context, _) {
        return Badge(

          alignment: Alignment.center,
          isLabelVisible: _resOrderModel.resOrderCounts > 0,
          backgroundColor: BaseColor.transparent,
          child: Stack(
            children: [
              child,

              Visibility(
                visible: _resOrderModel.resOrderCounts > 0, child: Positioned(
                right: 0,
                top: 4.0,
                child: Container(
                  padding: const EdgeInsets.all(4.0),
                  decoration: BoxDecoration(
                    color: BaseColor.orangeMain,
                    shape: BoxShape.circle,
                  ), child: Text(
                  _resOrderModel.resOrderCounts.toString(),
                  style: AppFontStyle.poppinsBold.copyWith(
                    fontSize: 8.0,
                    color: BaseColor.white,
                  ),
                ),),),),

            ],
          ),
        );
      },
    );
  }
}

