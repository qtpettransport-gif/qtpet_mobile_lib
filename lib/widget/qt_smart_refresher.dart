import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/widget/app_loader.dart';
export 'package:pull_to_refresh/pull_to_refresh.dart';

class QTSmartRefresher extends StatelessWidget {
  const QTSmartRefresher({
    Key? key,
    required this.refreshCtr,
    this.child,
    required this.onLoadMore,
    this.showNoData = true,
    this.enable = true,
    this.scrollController,
    this.reverse = false,
    required this.onRefresh,
  }) : super(key: key);
  final Widget? child;
  final RefreshController refreshCtr;
  final Future Function()? onRefresh;
  final Future Function()? onLoadMore;
  final bool showNoData, reverse,enable;
  final ScrollController? scrollController;

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      scrollController: scrollController,
      reverse: reverse,
      controller: refreshCtr,
      enablePullUp: onLoadMore != null&&enable,
      enablePullDown: onRefresh != null&&enable,
      onRefresh: onRefresh,
      onLoading: onLoadMore,
      footer: CustomFooter(
        // height: refreshCtr.footerStatus == LoadStatus.idle?10:55,
        builder: (BuildContext context, LoadStatus? mode) {
          final style = AppFontStyle.poppinsMedium.copyWith(
            fontSize: 14,
            color: BaseColor.black,
          );
          Widget? body;
          switch (mode) {
            case null:
              break;
            case LoadStatus.idle:
              body = Text(
                "pull up load",
                style: style,
              );
              break;
            case LoadStatus.canLoading:
              body = Text(
                "release to load more",
                style: style,
              );
              break;
            case LoadStatus.loading:
            // body = const CircularProgressIndicator();
              body = const AppLoader();
              break;
            case LoadStatus.noMore:
              if (showNoData) {
                body = Text(
                  "No more Data",
                  style: style,
                );
              }
              break;
            case LoadStatus.failed:
              body = InkWell(
                onTap: () {
                  refreshCtr.requestLoading();
                },
                child: Text(
                  "Load Failed!Click retry!",
                  style: style,
                ),
              );
              break;
          }
          return SizedBox(
            height: 55.0,
            child: Center(child: body),
          );
          // }
        },
      ),
      child: child,
    );
  }

// void _onRefresh() async {
//   final apiResult = await onRefresh();
//   if (apiResult) {
//     refreshCtr.refreshCompleted();
//     refreshCtr.resetNoData();
//   }else{
//     refreshCtr.refreshFailed();
//   }
// }
//
// void _onLoadMore() async {
//   final apiResult = await onLoadMore();
//   if (apiResult) refreshCtr.loadComplete();
//   else refreshCtr.loadFailed();
// }
}
