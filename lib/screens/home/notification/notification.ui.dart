import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/default-profile-pic.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../data/model/notification-response.dart';
import '../../../data/model/user.model.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import '../bottom.nav.ui.dart';
import 'notification.vm.dart';

class NotificationScreen extends StatelessWidget {
  final List<NotificationResponse> notifications;
  const NotificationScreen({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    return BaseView<NotificationViewModel>(
      onModelReady: (m)=> m.storeNotificationLengthViewed(notifications.length),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: const Text("Notification"),
        ),
        body: notifications.isEmpty? const Center(
          child: Text("No notification"),
        ): ListView.builder(
          itemCount: notifications.length,
          padding: EdgeInsets.only(top: 8.sp, left: 16.sp, right: 16.sp),
          itemBuilder: (_, i){
            // Convert the string to the enum
            NotificationEntity? notificationEntity = notificationEntityFromString(notifications[i].type??"");

            // Get the text value of the enum
            String notificationText = notificationEntity?.value ?? 'Unknown Notification';

            return AppCard(
              onTap:
              notificationEntity == NotificationEntity.sent_match_request?
              (){
                model.appCache.matchInitialIndex = 1;
                navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
              }:
              notifications[i].type == "question_approved"?
              (){
                navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 1,));
              }:
              notificationEntity == NotificationEntity.sent_match_request?
                  (){
                model.navigateToSentRequest(notifications[i].data?.recipient?? User(), i);
              } :
              notificationEntity == NotificationEntity.match?
              (){
                model.appCache.matchInitialIndex = 2;
                navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
              }:
              notificationEntity == NotificationEntity.received_gesture && notifications[i].data?.type == 'wave'?
              ()=> model.navigateToSenderWave(notifications[i].data?.sender??User(), 'wave', i):
              notificationEntity == NotificationEntity.received_gesture && notifications[i].data?.type == 'heart'?
              ()=> model.navigateToSenderWave(notifications[i].data?.sender??User(),'heart', i):
              notificationEntity == NotificationEntity.received_match_request?
              (){
                model.appCache.matchInitialIndex = 0;
                navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
              }
              :(){},
              margin: 8.sp.padV,
              bordered: true,
              borderWidth: 1,
              borderColor: const Color (0xFFE5DEDE),
              radius: 16.sp,
              padding: 20.sp.padA,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  notifications[i].data?.sender == null && notifications[i].data?.recipient == null? 0.0.sbH: Hero(
                    tag: (notifications[i].data?.sender == null? notifications[i].data?.recipient?.id??"":notifications[i].data?.sender?.id??"")+i.toString(),
                    child: DefaultProfilePic(
                        user: notifications[i].data?.sender == null? notifications[i].data?.recipient?? User() : notifications[i].data?.sender?? User()
                    ),
                  ),
                  10.sp.sbW,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(
                          notifications[i].title??"",
                          weight: FontWeight.w600,
                        ),
                        notifications[i].body == null || "${notifications[i].body}".isEmpty? 0.0.sbW: 5.sp.sbH,
                        notifications[i].body == null || "${notifications[i].body}".isEmpty? 0.0.sbW: AppText(
                          notifications[i].body??"",
                          size: 12.sp,
                          color: const Color(0xFF948181),
                        ),
                      ],
                    ),
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Container(
                        child: notifications[i].data?.type != null?
                        buildSvgPicture(image: model.notificationImage(notifications[i].data?.type??""), size: 16.sp):
                        notifications[i].title!.toLowerCase().contains("match") ?
                        buildSvgPicture(image: AppImages.handShake, size: 16.sp):
                        16.sp.sbW,
                      ),
                    ],
                  )

                ],
              ),
            );
          }
        ),
      ),
    );
  }
}
