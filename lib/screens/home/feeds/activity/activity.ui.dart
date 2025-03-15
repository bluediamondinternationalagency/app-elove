import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/model/user.model.dart';
import 'package:e_love_lounge/utils/shimmer_loaders.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/default-profile-pic.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/svg_builder.dart';
import '../../../base.ui.dart';
import 'activity.vm.dart';

class ActivityScreen extends StatelessWidget {
  const ActivityScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ActivityViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        body: Stack(
          children: [
            Padding(
              padding: 16.sp.padH,
              child: ListView(
                children: [
                  // Challenges
                  AppCard(
                    bordered: true,
                    borderColor: const Color(0xFFE5DEDE),
                    borderWidth: 1.sp,
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            AppText(
                              "Today’s Challenge",
                              size: 16.sp,
                              weight: FontWeight.w700,
                            ),
                            Container(
                              alignment: Alignment.center,
                              height: 22.36.sp,
                              padding: 4.sp.padH,
                              decoration: BoxDecoration(
                                color: const Color(0xFFDDDDDD),
                                borderRadius: BorderRadius.circular(4.sp)
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(
                                    AppImages.materialPoint,
                                    width: 13.09.sp,
                                    height: 16.36.sp,
                                    fit: BoxFit.cover,
                                  ),
                                  2.sp.sbW,
                                  AppText(
                                    "${model.userService.user.materialPoints?.total} ${LocaleData.materialPoints.convertString()}",
                                    size: 10.sp,
                                    weight: FontWeight.w700,
                                  )
                                ],
                              ),
                            )
                          ],
                        ),
                        16.sp.sbH,
                        AppCard(
                          bordered: true,
                          borderColor: const Color(0xFFE5DEDE),
                          color: theme.isDark? Theme.of(context).cardColor: const Color(0xFFF0EBEB),
                          borderWidth: 1.sp,
                          // padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 25.sp),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              AppText(
                                "Daily Task Progress",
                                size: 12.sp,
                                weight: FontWeight.w700,
                              ),
                              5.sp.sbH,
                              AppText(
                                "You will be rewarded with material points immediately after completing each task.",
                                size: 10.sp,
                              ),
                              16.sp.sbH,
                              !model.isChallengeLoading && model.challenges.isEmpty?
                              Container(
                                padding: EdgeInsets.only(
                                    top: 15.sp,
                                    bottom: 10.sp
                                ),
                                decoration: BoxDecoration(
                                  border: Border(
                                    top: BorderSide(
                                      color: const Color(0x5A535366),
                                      width: 0.4.sp,
                                    ),
                                  ),
                                ),
                                child: const Center(
                                  child: AppText("No challenge added for today"),
                                ),
                              ):
                              model.isChallengeLoading && model.challenges.isEmpty?
                              ListView.builder(
                                itemCount: 3,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (_, i){
                                  return Container(
                                    padding: EdgeInsets.only(
                                        top: 15.sp,
                                        bottom: 10.sp
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          color: const Color(0x5A535366),
                                          width: 0.4.sp,
                                        ),
                                      ),
                                    ),
                                    child: SizedBox(
                                      height: 32.sp,
                                      width: width(context),
                                      child: const ShimmerCard(),
                                    ),
                                  );
                                }
                              ):
                              ListView.builder(
                                itemCount: model.challenges.length,
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemBuilder: (_, i){
                                  return Container(
                                    padding: EdgeInsets.only(
                                      top: 15.sp,
                                      bottom: 10.sp
                                    ),
                                    decoration: BoxDecoration(
                                      border: Border(
                                        top: BorderSide(
                                          color: const Color(0x665A5353),
                                          width: 0.4.sp,
                                        ),
                                      ),
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        Expanded(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              AppText(model.challenges[i].title??"", size: 11.sp, weight: FontWeight.w700,),
                                              Row(
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  SvgPicture.asset(
                                                    AppImages.materialPoint,
                                                    width: 8.sp,
                                                    height: 10.sp,
                                                    fit: BoxFit.cover,
                                                  ),
                                                  2.sp.sbW,
                                                  AppText(
                                                    "${model.challenges[i].reward} ${LocaleData.materialPoints.convertString()}",
                                                    size: 8.sp,
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                        model.isNowLoading && model.clamingIndex == i? AppText("loading...", size: 10.sp,):
                                        // model.challenges[i].claimed==true?
                                        // SvgPicture.asset(AppImages.claimed) : model.challenges[i].completed==true?
                                        AppCard(
                                          expandable: true,
                                          onTap: ()=> model.claimChallenges(model.challenges[i].id??"", i),
                                          radius: 6.sp,
                                          backgroundColor: primaryColor,
                                          heights: 20.sp,
                                          padding: EdgeInsets.symmetric(horizontal: 6.sp, vertical: 2),
                                          child: Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              AppText(
                                                "Claim", color: Colors.white, size: 8.sp, weight: FontWeight.w700,
                                              ),
                                            ],
                                          ),
                                        )
                                            // :0.0.sbW
                                      ],
                                    ),
                                  );
                                }
                              )
                            ],
                          ),
                        ),
                        16.sp.sbH,
                        InkWell(
                          onTap: model.navigateToContest,
                          child: Image.asset(AppImages.coupleCard)
                        ),
                      ],
                    ),
                  ),
                  // FEEDS
                  Padding(
                    padding: 16.sp.padA,
                    child: AppText(
                      "Community Feed",
                      size: 13.sp,
                      weight: FontWeight.w700,
                    ),
                  ),
                  !model.isLoading && model.questions.isEmpty? Container(
                    height: 60.sp,
                    width: width(context),
                    child: const Center(
                      child: AppText("No Feed from Community yet"),
                    ),
                  ):
                  model.isLoading && model.questions.isEmpty?
                  ListView.builder(
                    itemCount: 3,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, i){
                      return AppCard(
                        heights: 150.sp,
                        margin: 16.sp.padB,
                        bordered: true,
                        borderWidth: 1.sp,
                        borderColor: Theme.of(context).dividerColor,
                        child: const ShimmerCard(),
                      );
                    }
                  ):
                  ListView.builder(
                    itemCount: model.questions.length,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemBuilder: (_, i){
                      return Padding(
                        padding: 20.sp.padB,
                        child: Hero(
                          tag: model.questions[i].id??"",
                          child: GestureDetector(
                            onTap: ()=> model.goToDetails(model.questions[i]),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  children: [
                                    DefaultProfilePic(
                                      user: model.questions[i].author,
                                      size: 40.sp,
                                    ),
                                    10.sp.sbW,
                                    model.questions[i].author == null?
                                    AppText("Ready For Marriage Admin", size: 13.sp, weight: FontWeight.w700,):
                                    Column(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      children: [
                                        AppText(model.questions[i].author?.name??"", size: 13.sp, weight: FontWeight.w700,),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              AppImages.materialPoint,
                                              width: 13.09.sp,
                                              height: 16.36.sp,
                                              fit: BoxFit.cover,
                                            ),
                                            2.sp.sbW,
                                            AppText(
                                              "${model.questions[i].author?.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
                                              size: 10.sp,
                                              color: appPurple,
                                            )
                                          ],
                                        )
                                      ],
                                    )
                                  ],
                                ),
                                10.sp.sbH,
                                AppCard(
                                  padding: 20.sp.padA,
                                  bordered: true,
                                  borderWidth: 1.sp,
                                  borderColor: const Color(0xFFE5DEDE),
                                  radius: 16.sp,
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          AppText(
                                            "Question",
                                            size: 13.sp,
                                            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.7),
                                          ),
                                          16.sp.sbW,
                                          model.questions[i].state == "SUBMITTED"? SvgPicture.asset(
                                            AppImages.underReview,
                                            height: 19.sp,
                                            width: 83.sp,
                                          ): 0.0.sbW
                                        ],
                                      ),
                                      5.sp.sbH,
                                      AppText(
                                        (model.questions[i].content??""),
                                        size: 20.sp,
                                        // color: const Color(0xFF3B3434),
                                        weight: FontWeight.w600,
                                      ),
                                      15.sp.sbH,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.start,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            height: 25.sp,
                                            width: 61.sp,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                              color: const Color(0xFFF0EBEB),
                                              borderRadius: BorderRadius.circular(4.sp)
                                            ),
                                            child: AppText(
                                              "Answers",
                                              size: 11.sp,
                                              weight: FontWeight.w700,
                                              color: primaryColor,
                                            ),
                                          ),
                                          16.sp.sbW,
                                          AppText(
                                            "${model.questions[i].cCount?.answers??0} ${model.questions[i].cCount?.answers == 0 || model.questions[i].cCount?.answers == 1?"comment":"comments"}",
                                            size: 10.sp,
                                            color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
                                          )
                                        ],
                                      )
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                  200.sp.sbH
                ],
              ),
            ),
            Align(
              alignment: Alignment.bottomRight,
              child: Padding(
                padding: EdgeInsets.only(bottom: 110.sp, right: 25.sp),
                child: FloatingActionButton.extended(
                  label: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      buildSvgPicture(image: AppImages.send, size: 25.sp, color: Colors.white),
                      3.sp.sbW,
                      AppText("Create", color: Colors.white, weight: FontWeight.w700, size: 15.sp,)
                    ],
                  ),
                  onPressed: model.goToCreate,
                ),
              ),
            ),
            // model.isNowLoading? Container(
            //   height: height(context),
            //   width: width(context),
            //   color: Theme.of(context).cardColor.withOpacity(0.3),
            //   child: const SmallLoader(),
            // ): 0.0.sbH
          ],
        ),
      ),
    );
  }
}



