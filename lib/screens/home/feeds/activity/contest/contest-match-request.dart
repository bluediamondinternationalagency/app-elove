import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/screens/base.ui.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/stack-widget.dart';

import '../../../../../data/model/user.model.dart';
import '../../../../../widget/text-detail.dart';
import 'contest.vm.dart';

class ContestMatchRequestPage extends StatelessWidget {
  final User recipient;
  const ContestMatchRequestPage({super.key, required this.recipient});

  @override
  Widget build(BuildContext context) {
    return BaseView<ContestViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Expanded(
              child: Padding(
                padding: 35.sp.padH,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppText(
                      "You’ve sent a\nrequest",
                      size: 31.sp, weight: FontWeight.w700,
                      align: TextAlign.center,
                    ),
                    16.sp.sbH,
                    AppText(
                      "You will get a notification when your request gets accepted",
                      align: TextAlign.center,
                      size: 13.sp,
                    ),
                    30.sp.sbH,
                    AppCard(
                      widths: 182.sp,
                      heights: 187.sp,
                      bordered: true,
                      borderColor: const Color(0xFFE5DEDE),
                      borderWidth: 1.sp,
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          PictureStackWidget(
                            paidPeople: [
                              (model.userService.user.basicDetails?.profileImage?? model.userService.user.basicDetails?.uploads?[0]??""),
                              (recipient.basicDetails?.profileImage?? recipient.basicDetails?.uploads?[0]??""),
                            ],
                            size: 68.56.sp
                          ),
                          16.sp.sbH,
                          AppText(
                            "Let’s become\npartners",
                            align: TextAlign.center,
                            size: 13.sp,
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ),
            16.sp.sbH,
            Padding(
              padding: 25.sp.padH,
              child: AppButton(
                isLoading: false,
                onTap: model.navigateBackToFeed,
                text: "Continue",
              ),
            ),
            30.sp.sbH,
          ],
        ),
      ),
    );
  }
}