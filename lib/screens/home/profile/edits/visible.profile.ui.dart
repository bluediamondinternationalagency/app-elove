import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../widget/app-card.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class YourProfileVisibleScreen extends StatelessWidget {
  const YourProfileVisibleScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.religionInit(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: 18.sp.padA,
          child: SizedBox(
            width: width(context),
            child: Column(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppText(
                        LocaleData.yourProfileIsNowVisible.convertString(),
                        size: 16.sp,
                        isBold: true,
                      ),
                      10.sp.sbH,
                      AppText(
                        LocaleData.addMoreInfoToIncrease.convertString(),
                        color: const Color(0xFF776767),
                      ),
                      30.sp.sbH,
                      SizedBox(
                        height: 200.sp,
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            Container(
                              height: 158.sp,
                              width: 158.sp,
                              margin: 16.sp.padA,
                              decoration: const ShapeDecoration(
                                shape: OvalBorder(),
                                color: Color(0xFFF0EBEB)
                              ),
                            ),
                            Column(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Image.asset(
                                  AppImages.basicCard,
                                  height: 105.sp,
                                  width: 80.88.sp,
                                ),
                                20.sp.sbH,
                                Container(
                                  width: 254.sp,
                                  height: 70.sp,
                                  padding: 16.sp.padH,
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(15.sp),
                                    border: Border.all(width: 1.sp, color: const Color(0xFFE5DEDE)),
                                    color: Theme.of(context).cardColor
                                  ),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      AppText(
                                        LocaleData.basicProfile.convertString(),
                                        size: 12.sp,
                                        isBold: true,
                                      ),
                                      2.sp.sbH,
                                      LayoutBuilder(
                                        builder: (_, constraints){
                                          double width = constraints.maxWidth;
                                          return SizedBox(
                                            height: 14.sp,
                                            child: Stack(
                                              alignment: Alignment.centerLeft,
                                              children: [
                                                AppCard(
                                                  heights: 14.sp,
                                                  widths: width,
                                                  color: const Color(0xFFF0EBEB),
                                                ),
                                                AppCard(
                                                  heights: 14.sp,
                                                  widths: width * ((model.userService.user.basicDetails?.completion??0)/100),
                                                  color: const Color(0xFFB194DD),
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    AppText(
                                                      "${model.userService.user.basicDetails?.completion??0}%",
                                                      color: Colors.white, size: 10.sp,
                                                      isBold: true,
                                                    )
                                                  ],
                                                )
                                              ],
                                            ),
                                          );
                                        },
                                      )
                                    ],
                                  ),
                                )
                              ],
                            )
                          ],
                        ),
                      )

                    ],
                  ),
                ),
                AppButton(
                  isLoading: false,
                  onTap: model.goToProfile,
                  text: LocaleData.goToProfile.convertString(),
                ),
                16.sp.sbH,
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: LocaleData.illFinishLater.convertString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp),
                      ),
                      TextSpan(
                        text: LocaleData.returnToExplore.convertString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp, color: orange, fontWeight: FontWeight.w600),
                        recognizer: TapGestureRecognizer()
                          ..onTap = model.goToExplore,
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
