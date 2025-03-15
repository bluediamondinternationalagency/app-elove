import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/screens/base.ui.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../../widget/text-detail.dart';
import 'contest.vm.dart';

class ContestRuleOnePage extends StatelessWidget {
  const ContestRuleOnePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ContestViewModel>(
      notDefaultLoading: true,
      onModelReady: (m)=> m.initContest(),
      builder: (_, model, theme, child)=> model.isLoading? Container(
        height: height(context),
        width: width(context),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              AppImages.coupleBackground
            ),
            fit: BoxFit.cover
          )
        ),
      ): Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(left: 25.sp, right: 25.sp),
                children: [
                  AppText(
                    "Joining the contest", size: 39.sp, weight: FontWeight.w700
                  ),
                  16.sp.sbH,
                  const TextDetail(
                    title: "Select a partner to join together",
                    body: "This is a Duo contest, you will need a partner to enter this contest.",
                  ),
                  const TextDetail(
                    title: "Complete the application form",
                    body: "You and your partner must complete the application form to enter the contest",
                  ),
                  const TextDetail(
                    title: "Win the Contest",
                    body: "The Duo with the heights votes after the contest ends will be the winners.",
                  ),
                ],
              ),
            ),
            16.sp.sbH,
            Padding(
              padding: 25.sp.padH,
              child: AppButton(
                isLoading: false,
                onTap: model.navigateToPrice,
                text: "Next",
              ),
            ),
            30.sp.sbH,
          ],
        ),
      ),
    );
  }
}