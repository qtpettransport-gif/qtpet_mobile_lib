import 'package:flutter/material.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
export 'package:pull_to_refresh/pull_to_refresh.dart';
class QTSmartRefresher extends StatelessWidget {
  const QTSmartRefresher({
    Key? key,
    required this.refreshCtr,
    this.child,
    required this.onLoadMore,
    this.showNoData = true,
    required this.onRefresh,
  }) : super(key: key);
  final Widget? child;
  final RefreshController refreshCtr;
  final Future<bool> Function() onRefresh, onLoadMore;
  final bool showNoData;

  @override
  Widget build(BuildContext context) {
    return SmartRefresher(
      controller: refreshCtr,
      enablePullUp: true,
      onRefresh: _onRefresh,
      onLoading: _onLoadMore,
      footer: CustomFooter(
        // height: refreshCtr.footerStatus == LoadStatus.idle?10:55,
        builder: (BuildContext context, LoadStatus? mode) {
          Widget? body;
          switch (mode) {
            case null:
              break;
            case LoadStatus.idle:
              body = const Text("pull up load");
              break;
            case LoadStatus.canLoading:
              body = const Text("release to load more");
              break;
            case LoadStatus.loading:
              body = const CircularProgressIndicator();
              break;
            case LoadStatus.noMore:
              if (showNoData) body = const Text("No more Data");
              break;
            case LoadStatus.failed:
              body = InkWell(
                  onTap: () {
                    refreshCtr.requestLoading();
                  },
                  child: const Text("Load Failed!Click retry!"));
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

  void _onRefresh() async {
    final apiResult = await onRefresh();
    if (apiResult) {
      refreshCtr.refreshCompleted();
      refreshCtr.resetNoData();
    }
  }

  void _onLoadMore() async {
    final apiResult = await onLoadMore();
    if (apiResult) refreshCtr.loadComplete();
  }
}
