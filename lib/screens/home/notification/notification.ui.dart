import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-card.dart';
import 'package:r4m/widget/svg_builder.dart';

import '../../../data/model/notification-response.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'notification.vm.dart';

class NotificationScreen extends StatelessWidget {
  final List<NotificationResponse> notifications;
  const NotificationScreen({super.key, required this.notifications});

  @override
  Widget build(BuildContext context) {
    return BaseView<NotificationViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: const Text("Notification"),
        ),
        body: ListView.builder(
          itemCount: notifications.length,
          padding: EdgeInsets.only(top: 8.sp, left: 16.sp, right: 16.sp),
          itemBuilder: (_, i){
            // Convert the string to the enum
            NotificationEntity? notificationEntity = notificationEntityFromString(notifications[i].type??"");

            // Get the text value of the enum
            String notificationText = notificationEntity?.value ?? 'Unknown Notification';

            return AppCard(
              onTap: (){},
              margin: 8.sp.padV,
              bordered: true,
              borderWidth: 1,
              borderColor: const Color (0xFFE5DEDE),
              radius: 16.sp,
              padding: 20.sp.padA,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  notifications[i].data?.type != null?
                  buildSvgPicture(image: model.notificationImage(notifications[i].data?.type??""), size: 16.sp):
                  notifications[i].type!.toLowerCase().contains("match_request") ?
                  buildSvgPicture(image: AppImages.handShake, size: 16.sp):
                  16.sp.sbW,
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
