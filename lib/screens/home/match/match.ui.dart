import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'components/match.view.dart';
import 'components/recieved.match.view.dart';
import 'components/sent.match.view.dart';
import 'match.vm.dart';

class MatchHomeScreen extends StatelessWidget {
  const MatchHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<MatchHomeViewModel>(
      onModelReady: (m)=> m.initialize(m.appCache.matchInitialIndex),
      builder: (_, model, theme, child)=> Scaffold(
        body: SafeArea(
          top: true,
          bottom: false,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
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
                              Container(
                                width: 25.sp,
                                height: 17.sp,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  borderRadius: BorderRadius.circular(25.sp)
                                ),
                                child: AppText(i == 1?"${model.sendResponses.length}":i == 0?"${model.receivedResponses.length}":"${model.matchResponses.length}", size: 8.sp, weight: FontWeight.w700,),
                              ),
                              5.sp.sbW,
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
                  width: width(context),
                  margin: EdgeInsets.symmetric(horizontal: 16.sp),
                  child: model.initialText == "Sent"?
                  SentMatchView(
                    isLoading: model.isLoading,
                    sendResponses: model.sendResponses,
                    goToUser: model.navigateToSenderWave,
                  ): model.initialText == "Received"?
                  ReceivedMatchView(
                    isLoading: model.isLoading,
                    sendResponses: model.receivedResponses,
                    goToReceivedMatchDetail: model.goToReceivedMatchDetail,
                  ): MatchView(
                    isLoading: model.isLoading,
                    matchResponses: model.matchResponses,
                    goToMatchDetail: model.goToMatchDetail,
                  ),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
