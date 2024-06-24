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
    // runSpacing: -10,
    children: members
        .map(
          (e) =>
          roundedCachedNetwork(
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
          userNameSize: 10
      ),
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
    // "08:45 AM"
    DateFormat('hh:mm a').format(time),
    style: AppFontStyle.poppinsMedium.copyWith(
      fontSize: 12,
      color: BaseColor.lightBlack,
    ),
  );
}

Widget textMsgContainer(String? text,
    {bool sendByMe = false, required BoxConstraints constraints}) {
  return Container(
    padding: EdgeInsets.symmetric(vertical: 14.h, horizontal: 16.w),
    constraints: constraints,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(10.r),
      color: sendByMe ? BaseColor.blueMain : BaseColor.white,
    ),
    child: Text(
      text ?? '',
      style: AppFontStyle.poppinsMedium.copyWith(
        fontSize: 14.5,
        color: sendByMe ? BaseColor.white : BaseColor.black,
      ),
    ),
  );
}

class ChatContainer extends StatelessWidget {
  const ChatContainer(
      {Key? key, required this.message, required this.sendByMe, required this.textBuilder, required this.imageBuilder})
      : super(key: key);
  final MessageModel message;
  final bool sendByMe;
  final Widget Function(MessageModel message, bool sendByMe) textBuilder,
      imageBuilder;

  @override
  Widget build(BuildContext context) {
    // return   Widget chatContainer() {
    return Container(
      alignment: sendByMe ? Alignment.centerRight : Alignment.centerLeft,
      child: Column(
        crossAxisAlignment: sendByMe
            ? CrossAxisAlignment.end
            : CrossAxisAlignment.start,
        children: [
          message.isText ? textBuilder(message, sendByMe) : imageBuilder(
              message, sendByMe),
          10.toSpace(),
          // if (sendByMe)
          //   time(DateTime.now())
          // else
          Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (!sendByMe) ...[
                sender(name: message.senderId?.name,
                    url: message.senderId?.profileImage),
                13.toSpace(vertical: false),
                Icon(
                  Icons.circle,
                  size: 5,
                  color: BaseColor.lightBlack,
                ),
                9.toSpace(vertical: false),
              ],
              chatSendTime(message.time),
              // chatSendTime(DateTime.now()),
              9.toSpace(vertical: false),
              if (message.sending)
                Icon(
                  Icons.watch_later_outlined,
                  size: 21,
                  color: BaseColor.grey,
                )
              else
                if (sendByMe)
                  PopupMenuButton(
                    position: PopupMenuPosition.under,
                    tooltip: 'Read by',
                    padding: EdgeInsets.zero,
                    itemBuilder: (_) {
                      return message.recieverId
                          ?.map(
                            (e) =>
                            PopupMenuItem(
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
                                    style: AppFontStyle.poppinsRegular.copyWith(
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
                      // message.recieverId ?? [],
                      (message.recieverId?.length ?? 0) <= 3 ? message
                          .recieverId ?? [] : [
                        ...?message.recieverId?.sublist(0, 3),
                        GroupMember(name: '+ ${((message.recieverId?.length ??
                            0) - 3).toString().split('').join(' ')}')
                      ],
                      userNameSize: 10,
                      // [GroupMember(name: '+ ${(message.recieverId?.length ?? 0) - 3}')
                      // Constants.profilePlaceHolder,
                      // 'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRtQNMJubFbMH8iF66GXW-zPaAunH2L2TRgHsr5Qasoyg&s',
                      // 'https://images.ctfassets.net/h6goo9gw1hh6/2sNZtFAWOdP1lmQ33VwRN3/24e953b920a9cd0ff2e1d587742a2472/1-intro-photo-final.jpg?w=1200&h=992&fl=progressive&q=70&fm=jpg',
                      // ],
                      size: 21,
                    ),
                  ),
            ],
          ),
        ],
      ),
    );
    // };
  }
}
