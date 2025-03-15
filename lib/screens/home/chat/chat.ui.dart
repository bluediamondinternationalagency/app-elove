import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:image_picker/image_picker.dart';
import 'package:e_love_lounge/data/services/web/chat.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';


import '../../../data/cache/app-images.dart';
import '../../../data/cache/palette.dart';
import '../../../data/model/get-chat-response.dart';
import '../../../data/model/match-response.dart';
import '../../../locator.dart';
import '../../../utils/utils.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/text_field.dart';
import '../../base.ui.dart';
import 'chat.vm.dart';

class ChatScreen extends StatelessWidget {
  final MatchResponse match;
  const ChatScreen({super.key, required this.match});

  @override
  Widget build(BuildContext context) {
    return BaseView<ChatViewModel>(
      onModelReady: (m)=> m.init(match),
      onDisposeModel: (m)=> locator<ChatServices>().changeUserInChatToFalse(),
      builder: (_, model, theme, child) => Scaffold(
        appBar: AppBar(
          title: Row(
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    height: 48.sp,
                    width: 48.sp,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(24.sp),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(model.showOther?.basicDetails?.profileImage??model.showOther?.basicDetails?.uploads?[0]??""),
                        fit: BoxFit.cover
                      )
                    ),
                  ),
                  16.sp.sbW,
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        "${(model.showOther?.name??'').split(" ").first}, ${model.calculateAge(model.showOther?.basicDetails?.dob == null? DateTime.now(): DateTime.parse(model.showOther?.basicDetails?.dob??""))}",
                        weight: FontWeight.w600,
                        size: 13.sp,
                      ),
                      2.sp.sbH,
                      StreamBuilder(
                        stream: model.isUserTyping(),
                        builder: (context, snapshot) {
                          return AppText(
                            model.isMatchTyping?"Typing": model.onlineStatus,
                            size: 10.sp,
                            color: const Color(0xFF626C7B),
                          );
                        }
                      ),
                    ],
                  ),
                ],
              )
            ],
          ),
        ),
        body: Padding(
          padding: EdgeInsets.only(bottom: 30.sp, left: 20.sp, right: 20.sp),
          child: Column(
            children: [
              Expanded(
                child:
                StreamBuilder<List<GetChatResponse>?>(
                  stream: model.chatService.messageStream.stream,
                  builder: (context, snapshot) {

                    List<GetChatResponse> chatResponse = snapshot.data??model.chatResponse;

                    model.updateChat(chatResponse);

                    // Sort the chatResponse list by timestamp
                    chatResponse.sort((a, b) {
                      DateTime dateA = Utils.utcTimestampToDateTime(a.timestamp??0);
                      DateTime dateB = Utils.utcTimestampToDateTime(b.timestamp??0);
                      return dateA.compareTo(dateB);
                    });

                    // Group the messages by date
                    Map<String, List<GetChatResponse>> groupedMessages = {};
                    for (var chat in chatResponse) {
                      String dateKey = model.formatDateString(Utils.utcTimestampToDateTime(chat.timestamp??0).toString());
                      if (groupedMessages[dateKey] == null) {
                        groupedMessages[dateKey] = [];
                      }
                      groupedMessages[dateKey]?.add(chat);
                    }

                    // Flatten the map into a list with date headers and messages
                    List<Widget> messageWidgets = [];
                    groupedMessages.forEach((date, messages) {
                      messageWidgets.add(
                        Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Center(
                            child: Container(
                              padding: 16.sp.padA,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(30.sp),
                                color: secondaryColor.withOpacity(0.1)
                              ),
                              child: AppText(
                                date,
                                size: 12.sp,
                                color: (theme.isDark? Colors.white: Colors.black).withOpacity(0.8),
                              ),
                            ),
                          ),
                        ),
                      );
                      for (int i = 0; i < messages.length; i++) {
                        GetChatResponse chat = messages[i];
                        bool isLastFromUser = i == messages.length - 1 || messages[i + 1].senderId != chat.senderId;
                        messageWidgets.add(buildChatMessage(context, chat, model.userService.user.id??"", isLastFromUser));
                      }
                    });

                    return model.chatResponse.isEmpty && !model.isLoading?
                    Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        10.sp.sbH,
                        AppText(
                          "No Chat",
                          size: 13.sp,
                          weight: FontWeight.w400,
                          align: TextAlign.center,
                        ),
                      ],
                    ):  ListView.builder(
                      itemCount: messageWidgets.length,
                      controller: model.controller,
                      itemBuilder: (_, i) {
                        return messageWidgets[i];
                      },
                    );
                  },
                ),
              ),
              Padding(
                padding: 16.sp.padH,
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: ()=> model.selectImage(source: ImageSource.gallery),
                        child: Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: SvgPicture.asset(
                            AppImages.gallery,
                            height: 26.sp,
                            width: 26.sp,
                          ),
                        ),
                      ),
                    ),
                    10.sp.sbW,
                    Expanded(
                      child: AppTextField(
                        fillColor: const Color(0xFFF0EBEB),
                        controller: model.textController,
                        textInputAction: TextInputAction.newline,
                        keyboardType: TextInputType.multiline,
                        contentPadding: 14.sp.padA,
                        radius: 25.sp,
                        suffixIcon: model.isLoading && model.chatResponse.isEmpty? null :
                        InkWell(
                          borderRadius: BorderRadius.circular(100.sp),
                          onTap: model.textController.text.trim().isEmpty? model.selectImage: model.sendChat,
                          child: Container(
                            margin: 5.sp.padA,
                            height: 40.sp, width: 40.sp,
                            decoration: ShapeDecoration(
                              color: model.textController.text.trim().isEmpty? Theme.of(context).disabledColor: primaryColor,
                              shape: const OvalBorder()
                            ),
                            child: model.textController.text.trim().isEmpty?  Icon(
                              CupertinoIcons.camera,
                              size: 20.sp,
                              color: Theme.of(context).cardColor,
                            ) : Icon(
                              CupertinoIcons.arrow_up,
                              size: 24.sp,
                              weight: 20.sp,
                              color: Colors.white,
                            ),
                          ),
                        ),
                        onChanged: model.onChange,
                      )
                    )
                  ],
                ),
              )
            ],
          ),
        ),
      ),
    );
  }



  // Function to build chat message widget

  Widget buildChatMessage(BuildContext context, GetChatResponse chat, String userID, bool isLastFromUser) {
    return Align(
      alignment: userID == chat.senderId ? Alignment.bottomRight : Alignment.bottomLeft,
      child: SizedBox(
        width: width(context) * 0.8,
        child: Column(
          crossAxisAlignment: userID == chat.senderId ? CrossAxisAlignment.end : CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: userID == chat.senderId ? MainAxisAlignment.end : MainAxisAlignment.start,
              children: [
                if (userID == chat.senderId)
                  Container(
                    padding: 5.sp.padA,
                    child: chat.matchId != null && (chat.received == true || chat.received == true)
                        ? buildPicture(
                      image: AppImages.doubleTicks,
                      size: 12.sp,
                      color: chat.viewed == true ? successColor : const Color(0xFF626C7B),
                    )
                        : buildSvgPicture(
                      image: chat.tempId != null
                          ? AppImages.loading
                          : chat.matchId != null && chat.received == false
                          ? AppImages.tick
                          : chat.matchId != null && chat.received == true
                          ? AppImages.doubleTick
                          : AppImages.doubleTick,
                      size: 8.sp,
                      color: const Color(0xFF626C7B),
                    ),
                  ),
                Flexible(
                  child: Container(
                    padding: 13.sp.padA,
                    margin: 5.sp.padB,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.only(
                        bottomLeft: Radius.circular(8.sp),
                        bottomRight: Radius.circular(8.sp),
                        topLeft: Radius.circular(userID == chat.senderId ? 8.sp : 0.sp),
                        topRight: Radius.circular(userID == chat.senderId ? 0.sp : 8.sp),
                      ),
                      color: userID != chat.senderId ? primaryColor : const Color(0xFF626C7B),
                    ),
                    child: AppText(
                      chat.content?.message ?? "",
                      color: Colors.white,
                      size: 13.sp,
                    ),
                  ),
                ),
              ],
            ),
            if (isLastFromUser) ...[
              5.sp.sbH,
              AppText(
                Utils.toTime(Utils.utcTimestampToDateTime(chat.timestamp??0)),
                size: 12.sp,
                color: Theme.of(context).disabledColor,
              ),
              15.sp.sbH,
            ]
          ],
        ),
      ),
    );
  }
}
