import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:qtpet_mobile_lib/constant/base_constants.dart';
import 'package:qtpet_mobile_lib/model/message_model.dart';
import 'package:qtpet_mobile_lib/qtpet_mobile_lib.dart';
import 'package:qtpet_mobile_lib/widget/cache_network_image.dart';

Widget imageGroup(List<GroupMember?> members,
    {double? size, double? userNameSize}) {
  return Wrap(
    spacing: -((size ?? 0) * .3),
    children: members
        .map(
          (e) => roundedCachedNetwork(
            url: e?.image ?? '',
            userNameSize: userNameSize,
            userName: getNameForImg(e?.name ?? ''),
            containerHeightWidth: size,
          ),
        )
        .toList(),
  );
}

Widget sender({String? url, String? name}) {
  return Row(
    mainAxisSize: MainAxisSize.min,
    children: [
      roundedCachedNetwork(
          url: url ?? '',
          userName: getNameForImg(name ?? ''),
          containerHeightWidth: 17.w,
          userNameSize: 10),
      10.toSpace(vertical: false),
      Text(
        name ?? '',
        style: AppFontStyle.poppinsMedium.copyWith(
          fontSize: 11,
          color: BaseColor.lightBlack,
        ),
      )
    ],
  );
}

Widget chatSendTime(DateTime? time) {
  if (time == null) return const SizedBox();
  return Text(
    DateFormat('hh:mm a').format(time),
    style: AppFontStyle.poppinsMedium.copyWith(
      fontSize: 12,
      color: BaseColor.lightBlack,
    ),
  );
}

Widget textMsgContainer(
  String? text, {
  bool sendByMe = false,
  required bool isCenter,
  required BoxConstraints constraints,
}) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
    constraints: constraints,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.r),
      color: isCenter
          ? BaseColor.grey.withValues(alpha: 0.4)
          : sendByMe
              ? BaseColor.blueMain
              : BaseColor.white,
    ),
    child: Text(
      text ?? '',
      textAlign: isCenter ? TextAlign.start : null,
      style: AppFontStyle.poppinsMedium.copyWith(
        fontSize: isCenter ? 12.0 : 14.5,
        color: isCenter
            ? BaseColor.black.withValues(alpha: 0.5)
            : sendByMe
                ? BaseColor.white
                : BaseColor.black,
      ),
    ),
  );
}

class ChatContainer extends StatelessWidget {
  const ChatContainer({
    Key? key,
    required this.message,
    required this.userRole,
    required this.sendByMe,
    required this.isCenter,
    required this.textBuilder,
    required this.imageBuilder,
  }) : super(key: key);
  final MessageModel message;
  final String userRole;
  final bool sendByMe;
  final bool isCenter;
  final Widget Function(MessageModel message, bool sendByMe) textBuilder,
      imageBuilder;

  @override
  Widget build(BuildContext context) {
    return Container(
      alignment: isCenter
          ? Alignment.center
          : sendByMe
              ? Alignment.centerRight
              : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: isCenter
            ? CrossAxisAlignment.center
            : sendByMe
                ? CrossAxisAlignment.end
                : CrossAxisAlignment.start,
        children: [
          isCenter
              ? textBuilder(message, sendByMe)
              : message.isText
                  ? textBuilder(message, sendByMe)
                  : imageBuilder(message, sendByMe),
          10.toSpace(),
          if (!isCenter)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                if (!sendByMe) ...[
                  Row(
                    children: [
                      sender(
                          name: message.senderId?.name,
                          url: message.senderId?.profileImage),
                      userRole != 'Admin'
                          ? Row(
                              children: [
                                5.toSpace(vertical: false),
                                Text(
                                  " - $userRole",
                                  style: AppFontStyle.poppinsRegular.copyWith(
                                    fontSize: 11,
                                    color: BaseColor.grey,
                                  ),
                                )
                              ],
                            )
                          : const SizedBox(),
                    ],
                  ),
                  13.toSpace(vertical: false),
                  Icon(
                    Icons.circle,
                    size: 5,
                    color: BaseColor.lightBlack,
                  ),
                  9.toSpace(vertical: false),
                ],
                chatSendTime(message.time),
                9.toSpace(vertical: false),
                if (message.sending)
                  Container()
                // Icon(
                //   Icons.watch_later_outlined,
                //   size: 21,
                //   color: BaseColor.grey,
                // )
                else if (sendByMe)
                  PopupMenuButton(
                    position: PopupMenuPosition.under,
                    tooltip: 'Read by',
                    padding: EdgeInsets.zero,
                    itemBuilder: (_) {
                      return message.recieverId
                              ?.map(
                                (e) => PopupMenuItem(
                                  enabled: false,
                                  child: Row(
                                    children: [
                                      roundedCachedNetwork(
                                        url: e.image ?? '',
                                        userName: getNameForImg(e.name ?? ''),
                                        userNameSize: 12,
                                        containerHeightWidth: 28,
                                      ),
                                      10.toSpace(vertical: false),
                                      Text(
                                        e.name ?? '',
                                        style: AppFontStyle.poppinsRegular
                                            .copyWith(
                                          fontSize: 16,
                                          color: BaseColor.black,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              )
                              .toList() ??
                          [];
                    },
                    child: imageGroup(
                      (message.recieverId?.length ?? 0) <= 3
                          ? message.recieverId ?? []
                          : [
                              ...?message.recieverId?.sublist(0, 3),
                              GroupMember(
                                  name:
                                      '+ ${((message.recieverId?.length ?? 0) - 3).toString().split('').join(' ')}')
                            ],
                      userNameSize: 10,
                      size: 21,
                    ),
                  ),
              ],
            ),
        ],
      ),
    );
  }
}
