import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/screens/base.ui.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../../widget/text-detail.dart';
import 'contest.vm.dart';

class PriceWinningPage extends StatelessWidget {
  const PriceWinningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ContestViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.only(left: 25.sp, right: 25.sp),
                children: [
                  AppText(
                    "What is the \nPrize?", size: 39.sp, weight: FontWeight.w700
                  ),
                  16.sp.sbH,
                  const TextDetail(
                    title: "Winners",
                    body: "This is a Duo contest, you will need a partner to enter this contest.",
                  ),
                ],
              ),
            ),
            16.sp.sbH,
            Padding(
              padding: 25.sp.padH,
              child: AppButton(
                isLoading: false,
                onTap: model.navigateToFindMatch,
                text: "Find a partner",
              ),
            ),
            30.sp.sbH,
          ],
        ),
      ),
    );
  }
}