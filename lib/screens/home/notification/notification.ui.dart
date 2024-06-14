import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-card.dart';

import '../../../data/model/notification-response.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'notification.vm.dart';

class NotificationScreen extends StatelessWidget {
  const NotificationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<NotificationViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: const Text("Notification"),
        ),
        body: StreamBuilder(
          stream: model.getNotifications(),
          builder: (context, snapshot) {
            return ListView.builder(
              itemCount: model.notifications.length,
              padding: EdgeInsets.only(top: 8.sp, left: 16.sp, right: 16.sp),
              itemBuilder: (_, i){
                // Convert the string to the enum
                NotificationEntity? notificationEntity = notificationEntityFromString(model.notifications[i].type??"");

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
                  child: AppText(notificationText),
                );
              }
            );
          }
        ),
      ),
    );
  }
}
