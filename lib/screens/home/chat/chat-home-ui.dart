import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/model/match-response.dart';
import 'package:e_love_lounge/utils/shimmer_loaders.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../data/model/get-chat-response.dart';
import '../../../data/model/user.model.dart';
import '../../../data/services/local/user.service.dart';
import '../../base.ui.dart';
import 'chat-home-vm.dart';

class ChatHome extends StatelessWidget {
  const ChatHome({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ChatHomeViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text("Chats"),
          centerTitle: true,
        ),
        body: model.isLoading == false && model.matchResponses.isEmpty? const Center(
          child: AppText("You have no matches to chat with"),
        ): model.isLoading && model.matchResponses.isEmpty? ListView.builder(
            itemCount: model.matchResponses.length,
            itemBuilder: (_, i){
              return AppCard(
                padding: 10.sp.padA,
                child: SizedBox(
                  height: 40.sp,
                  child: const ShimmerCard(),
                ),
              );
            }
        ):
        ListView.builder(
          itemCount: model.matchResponses.length,
          itemBuilder: (_, i){
            User? showOther = userService.user.id == model.matchResponses[i].initiatorId? model.matchResponses[i].match: model.matchResponses[i].initiator;
            GetChatResponse lastChat = GetChatResponse();
            // LoggerForApp.debug(model.allChats.length);
            // LoggerForApp.debug(model.allChats.any((element) => element.matchId == model.matchResponses[i].id));
            if(model.allChats.any((element) => element.matchId == model.matchResponses[i].id)){
              ChatResponse chatResponse = model.allChats.firstWhere((element) => element.matchId == model.matchResponses[i].id);
              List<GetChatResponse> userChat = chatResponse.chats??[];
              // LoggerForApp.debug(userChat.length);
              if(userChat.isNotEmpty){
                lastChat = userChat.last;
              }else{
                lastChat = GetChatResponse();
              }
            }

            return AppCard(
              onTap: ()=> model.goToChat(model.matchResponses[i]),
              margin: EdgeInsets.only(left: 16.sp, right: 16.sp, bottom: 10.sp),
              bordered: true,
              borderWidth: 0.1.sp,
              radius: 0.sp,
              borderColor: successColor,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        CircleAvatar(
                          radius: 16.sp,
                          foregroundImage: CachedNetworkImageProvider(
                            showOther?.basicDetails?.profileImage??showOther?.basicDetails?.uploads?[0]??"",
                          ),
                        ),
                        10.sp.sbW,
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                "${showOther?.name??''}, ${model.calculateAge(showOther?.basicDetails?.dob == null? DateTime.now(): DateTime.parse(showOther?.basicDetails?.dob??""))}",
                                weight: FontWeight.w600,
                                size: 13.sp,
                              ),
                              lastChat.content == null?0.0.sbH: 10.sp.sbH,
                              lastChat.content == null?0.0.sbH : lastChat.senderId == model.userService.user.id? AppText(
                                "You: ${lastChat.content?.message??""}",
                                color: Theme.of(context).disabledColor,
                                size: 11.sp,
                              ) :
                              AppText(
                                lastChat.content?.message??"",
                                size: 11.sp,
                                weight: lastChat.viewed == true? null: FontWeight.w600,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                  10.sp.sbW,
                  Icon(Icons.arrow_forward_ios, size: 16.sp,)
                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
