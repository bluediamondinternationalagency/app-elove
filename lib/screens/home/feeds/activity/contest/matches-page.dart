import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:e_love_lounge/data/model/match-response.dart';
import 'package:e_love_lounge/screens/base.ui.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../../data/cache/app-images.dart';
import '../../../../../data/model/user.model.dart';
import '../../../../../data/services/local/user.service.dart';
import '../../../../../utils/shimmer_loaders.dart';
import '../../../../../widget/app-card.dart';
import 'contest.vm.dart';

class ContestMatchPage extends StatelessWidget {
  const ContestMatchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ContestViewModel>(
      onModelReady: (m)=> m.initMatchScreen(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 25.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    "Send partnership request", size: 16.sp, weight: FontWeight.w700, color: Colors.black,
                  ),
                  3.sp.sbH,
                  AppText(
                    "You can only partner with someone in your matched list.",
                    size: 13.sp,
                    weight: FontWeight.w700,
                  )
                ],
              ),
            ),
            40.sp.sbH,
            Expanded(
              child:model.isLoading && model.matchResponses.isEmpty?
              ListView.builder(
                padding: EdgeInsets.only(left: 25.sp, right: 25.sp),
                itemCount: 3,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (_, i){
                  return AppCard(
                    heights: 100.sp,
                    margin: 10.sp.padB,
                    padding: 5.sp.padA,
                    bordered: true,
                    borderWidth: 1.sp,
                    borderColor: Theme.of(context).dividerColor,
                    child: const ShimmerCard(),
                  );
                }
              ): ListView.builder(
                padding: EdgeInsets.only(left: 25.sp, right: 25.sp),
                itemCount: model.matchResponses.length,
                itemBuilder: (_, index){
                  User? showOther = userService.user.id == model.matchResponses[index].initiatorId? model.matchResponses[index].match: model.matchResponses[index].initiator;
                  return Container(
                    padding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 20.sp),
                    decoration: BoxDecoration(
                      border: model.matchResponses[index] == model.matchResponses.last? null: Border(
                        bottom: BorderSide(color: const Color(0xFFF0EBEB), width: 1.sp)
                      )
                    ),
                    child: Row(
                      children: [
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                width: 44.sp,
                                height: 51.84.sp,
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(3.62.sp),
                                  image: DecorationImage(
                                    image: CachedNetworkImageProvider(
                                      showOther?.basicDetails?.profileImage?? showOther?.basicDetails?.uploads?.first??""
                                    )
                                  )
                                ),
                              ),
                              16.sp.sbW,
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  AppText(
                                    showOther?.name??"",
                                    size: 12.sp,
                                    weight: FontWeight.w700,
                                  ),
                                  10.sp.sbH,
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        AppImages.locationRed,
                                        height: 16.sp,
                                        width: 16.sp,
                                      ),
                                      4.sp.sbW,
                                      AppText(showOther?.basicDetails?.state??"", size: 10.sp)
                                    ],
                                  )
                                ],
                              )
                            ],
                          ),
                        ),
                        InkWell(
                          onTap: ()=> model.selectMatch(showOther),
                          child: Padding(
                            padding: EdgeInsets.symmetric(vertical: 10.sp),
                            child: SvgPicture.asset(
                              showOther == model.selectedMatch? AppImages.selectedCheckbox: AppImages.unselectedCheckbox,
                              height: 26.sp,
                              width: 26.sp,
                            ),
                          ),
                        )
                      ],
                    ),
                  );
                },
              ),
            ),
            16.sp.sbH,
            Padding(
              padding: 25.sp.padH,
              child: AppButton(
                isLoading: false,
                onTap: model.selectedMatch != null? model.navigateToSendRequest : null,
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