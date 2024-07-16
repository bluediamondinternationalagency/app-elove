import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:r4m/data/services/web/chat.service.dart';
import 'package:r4m/locator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/text_field.dart';

import '../../data/cache/app-images.dart';
import '../../data/cache/palette.dart';
import '../../widget/apptexts.dart';
import '../base.ui.dart';
import 'bottom.nav.vm.dart';
import 'chat/chat-home-ui.dart';
import 'explore/explore.ui.dart';
import 'feeds/feed-home.ui.dart';
import 'match/match.ui.dart';
import 'notification/notification.ui.dart';

class BottomNavigationScreen extends StatelessWidget {
  final int? initialIndex;
  const BottomNavigationScreen({super.key, this.initialIndex});

  @override
  Widget build(BuildContext context) {
    return BaseView<BottomNavigationViewModel>(
      onModelReady: (m)=> m.init(initialIndex: initialIndex),
      onDisposeModel: (m)=> locator<ChatServices>().closeSocket(),
      builder: (_, model, theme, child)=> Scaffold(
        // appBar: AppBar(
        //   title: AppTextField(
        //     controller: model.tokenController,
        //     maxLines: 1,
        //   ),
        // ),
        body: Stack(
          alignment: Alignment.bottomRight,
          children: [
            StreamBuilder(
              stream: model.getNotifications(),
              builder: (context, snapshot) {
                return SizedBox(
                  height: height(context),
                  width: width(context),
                  child: model.selectedPage == 0?
                  const ExploreHomeScreen():
                  model.selectedPage == 1?
                  const FeedHomeScreen():
                  model.selectedPage == 2?
                  const MatchHomeScreen():
                  model.selectedPage == 3?
                  const ChatHome():
                  model.selectedPage == 4?
                  NotificationScreen(notifications: model.notifications,):
                  const Placeholder()

                );
              }
            ),
            Padding(
              padding: 30.sp.padA,
              child: _BottomNavigationBar(
                onItemSelected: model.onNavigationItem,
                selectedIndex: model.selectedPage,
                isDark: theme.isDark,
              ),
            )
          ],
        ),
      ),
    );
  }
}

class _BottomNavigationBar extends StatelessWidget {
  final bool isDark;
  const _BottomNavigationBar({
    Key? key, required this.onItemSelected, required this.selectedIndex, required this.isDark,
  }) : super(key: key);

  final Function(int) onItemSelected;
  final int selectedIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.all(0),
      decoration: BoxDecoration(
        color: isDark? Colors.black87: Colors.white,
        borderRadius: BorderRadius.circular(20.sp),
        border: Border.all(color: Theme.of(context).disabledColor)
      ),
      padding: 16.0.padH,
      child: Padding(
        padding: 5.sp.padV,
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavigationBarItem(
                icon: AppImages.explore,
                iconActive: AppImages.exploreActive,
                label: 'Explore',
                isSelected: (selectedIndex == 0),
                index: 0,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: AppImages.feed,
                iconActive: AppImages.feedActive,
                label: 'Feed',
                isSelected: (selectedIndex == 1),
                index: 1,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: AppImages.match,
                iconActive: AppImages.matchActive,
                label: 'Match',
                isSelected: (selectedIndex == 2),
                index: 2,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: AppImages.chat,
                iconActive: AppImages.chatActive,
                label: 'Chat',
                isSelected: (selectedIndex == 3),
                index: 3,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: AppImages.notification,
                iconActive: AppImages.notificationActive,
                label: 'Notification',
                isSelected: (selectedIndex == 4),
                index: 4,
                onTap: onItemSelected,
              ),
            ]
        ),
      ),
    );
  }
}

class _NavigationBarItem extends StatelessWidget {
  _NavigationBarItem({
    Key? key,
    required this.label,
    required this.icon,
    required this.index,
    this.isSelected = false,
    required this.onTap,
    required this.iconActive
  }) : super(key: key);

  final String label;
  final String icon;
  final String iconActive;
  final int index;
  final bool isSelected;
  ValueChanged<int> onTap;

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: (){
          onTap(index);
        },
        child: Column(
          mainAxisSize: MainAxisSize.min,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                    height: 40.sp ,
                    width: 40.sp,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20.sp),
                      color: isSelected? Theme.of(context).primaryColor.withOpacity(0.02): Colors.transparent,
                    ),
                    child: SvgPicture.asset(
                      isSelected? iconActive: icon,
                      height: 24.sp, width: 24.sp,
                    )
                ),
                FittedBox(
                  child: AppText(
                    label, size: 10.sp ,align: TextAlign.center, weight: FontWeight.w400, color:  isSelected? primaryColor : Theme.of(context).dividerColor,
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }
}