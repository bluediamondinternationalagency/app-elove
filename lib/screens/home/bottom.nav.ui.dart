import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:r4m/utils/widget_extensions.dart';

import '../../data/cache/app-images.dart';
import '../../data/cache/palette.dart';
import '../../widget/apptexts.dart';
import '../base.ui.dart';
import 'bottom.nav.vm.dart';

class BottomNavigationScreen extends StatelessWidget {
  final int? initialIndex;
  const BottomNavigationScreen({super.key, this.initialIndex});

  @override
  Widget build(BuildContext context) {
    return BaseView<BottomNavigationViewModel>(
      onModelReady: (m)=> m.init(initialIndex: initialIndex),
      builder: (_, model, theme, child)=> Scaffold(
        body: Stack(
          alignment: Alignment.bottomRight,
          children: [
            SizedBox(
              height: height(context),
              width: width(context),
              child: model.pages[model.selectedPage]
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
      padding: 20.0.padH,
      child: Padding(
        padding: 5.sp.padV,
        child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _NavigationBarItem(
                icon: CupertinoIcons.search,
                label: 'Explore',
                isSelected: (selectedIndex == 0),
                index: 0,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: Iconsax.messages_24,
                label: 'Feed',
                isSelected: (selectedIndex == 1),
                index: 1,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: CupertinoIcons.heart_fill,
                label: 'Match',
                isSelected: (selectedIndex == 2),
                index: 2,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: CupertinoIcons.chat_bubble_text_fill,
                label: 'Chat',
                isSelected: (selectedIndex == 3),
                index: 3,
                onTap: onItemSelected,
              ),
              _NavigationBarItem(
                icon: Iconsax.archive_15,
                label: 'Crush',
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
    required this.onTap
  }) : super(key: key);

  final String label;
  final IconData icon;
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
                    child: Icon(icon, size: 24.sp, color: isSelected? primaryColor : Theme.of(context).dividerColor)
                ),
                AppText(label, size: 12.sp ,align: TextAlign.center, weight: FontWeight.w700, color:  isSelected? primaryColor : Theme.of(context).dividerColor,)
              ],
            ),
          ],
        ),
      ),
    );
  }
}