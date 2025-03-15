import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../data/cache/palette.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'feed-home.vm.dart';

class FeedHomeScreen extends StatelessWidget {
  const FeedHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<FeedHomeViewModel>(
      onModelReady: (m)=> m.init(m.appCache.feedInitialIndex),
      builder: (_, model, theme, child)=> Scaffold(
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            children: [
              30.sp.sbH,
              Container(
                width: width(context)-32.sp,
                height: 44.sp,
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(30.sp),
                    color: const Color(0xFFF0EBEB),
                    border: Border.all(width: 1.sp, color: const Color(0xFF594D4D).withOpacity(0.3))
                ),
                child: Row(
                  mainAxisSize: MainAxisSize.max,
                  children: List.generate(model.data.length, (i) {
                    return Expanded(
                        child: Container(
                          height: height(context),
                          margin: EdgeInsets.symmetric(vertical: 1.sp, horizontal: 1.sp),
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(30.sp),
                              color: model.initialText == model.data[i]? primaryColor: Colors.transparent
                          ),
                          child: InkWell(
                            onTap:()=> model.changeTab(i),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                AppText(
                                  model.data[i],
                                  size: 13.sp,
                                  weight: FontWeight.w700,
                                  color: i == model.initialSelection? Colors.white: null,
                                )
                              ],
                            ),
                          ),
                        )
                    );
                  }),
                ),
              ),
              10.sp.sbH,
              Expanded(
                child: model.screens[model.initialSelection]
              )
            ],
          ),
        ),
      ),
    );
  }
}
