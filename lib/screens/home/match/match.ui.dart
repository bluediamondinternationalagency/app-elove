import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/data/cache/palette.dart';
import 'package:r4m/utils/widget_extensions.dart';

import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'match.vm.dart';

class MatchHomeScreen extends StatelessWidget {
  const MatchHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<MatchHomeViewModel>(
      onModelReady: (m)=> m.init(0),
      builder: (_, model, theme, child)=> Scaffold(
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: 252.sp,
                height: 44.sp,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(30.sp),
                  color: const Color(0xFFF0EBEB),
                  border: Border.all(width: 1.sp, color: const Color(0xFF594D4D))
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
                              Container(
                                width: 25.sp,
                                height: 17.sp,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(25.sp)
                                ),
                                child: AppText("00", size: 8.sp, weight: FontWeight.w700,),
                              ),
                              10.sp.sbW,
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
              30.sp.sbH,
              Expanded(
                child: Container(
                  color: Colors.red,
                  width: width(context),
                  margin: EdgeInsets.symmetric(horizontal: 16.sp),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
