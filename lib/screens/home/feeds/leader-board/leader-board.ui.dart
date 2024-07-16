import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/data/model/recommendation-response.dart';
import 'package:r4m/data/model/user.model.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/apptexts.dart';
import 'package:r4m/widget/default-profile-pic.dart';

import '../../../../data/cache/palette.dart';
import '../../../../utils/utils.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/svg_builder.dart';
import '../../../base.ui.dart';
import 'leader-board.vm.dart';

class LeaderBoardHomeScreen extends StatelessWidget {
  const LeaderBoardHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<LeaderBoardViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        body: PageView.builder(
          controller: model.pageController,
          itemCount: model.data.length,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, i){
            DateTime startDate = DateTime.tryParse(model.data[i]["startDate"])??DateTime.now();
            DateTime endDate = DateTime.tryParse(model.data[i]["endDate"])??DateTime.now();
            int totalDuration = endDate.difference(startDate).inHours;
            int currentDuration = endDate.difference(DateTime.now()).inHours;
            return Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(left: 16.sp, right: 16.sp, top: 13.sp),
                  child: Column(
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: i==0? null : ()=> model.goToPrevious(i),
                              child: SizedBox(
                                height: 125.sp,
                                width: 50.sp,
                                child: Center(
                                  child: Icon(Icons.arrow_back_ios, color: i==0?Colors.grey.withOpacity(0.5): null ),
                                ),
                              ),
                            ),
                          ),
                          SvgPicture.asset(
                            model.data[i]["image"],
                            height: 125.sp,
                            width: 125.sp,
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: i==(model.data.length - 1)? null : ()=> model.goToNext(i),
                              child: SizedBox(
                                height: 125.sp,
                                width: 50.sp,
                                child: Center(
                                  child: Icon(Icons.arrow_forward_ios, color: i==(model.data.length - 1)?Colors.grey.withOpacity(0.5): null ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      10.sp.sbH,
                      AppText(
                        model.data[i]["name"],
                        size: 16.sp,
                        weight: FontWeight.w700,
                      ),
                      7.sp.sbH,
                      AppText(
                        model.data[i]["description"],
                        size: 10.sp,
                      ),
                      16.sp.sbH,
                      SizedBox(
                        width: 181.59.sp,
                        height: 11.sp,
                        child: LayoutBuilder(
                          builder: (_, constraints){
                            double width = constraints.maxWidth;
                            return SizedBox(
                              height: 6,
                              child: Stack(
                                alignment: Alignment.centerLeft,
                                children: [
                                  AppCard(
                                    heights: 11,
                                    widths: width,
                                    color: const Color(0xFFF0EBEB),
                                    bordered: true,
                                    borderWidth: 0.4,
                                    borderColor: Colors.black26,
                                  ),
                                  AppCard(
                                    margin: 2.sp.padH,
                                    heights: 7,
                                    widths: width * (currentDuration/totalDuration),
                                    color: primaryColor,
                                  )
                                ],
                              ),
                            );
                          },
                        ),
                      ),
                      2.sp.sbH,
                      AppText(
                        "Ending ${Utils.toDates(endDate).split(",").first}",
                        size: 8.sp,
                      ),
                      30.sp.sbH,
                      Expanded(
                        child: Padding(
                          padding: 16.sp.padH,
                          child: ListView.builder(
                            itemCount: model.data[i]["rankings"].length,
                            padding: 150.sp.padB,
                            itemBuilder: (_, index){
                              Map<String, dynamic> body =  model.data[i]["rankings"][index];
                              return AppCard(
                                bordered: true,
                                heights: 48.sp,
                                padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 8.sp),
                                margin: 12.sp.padB,
                                borderWidth: 1.sp,
                                borderColor: const Color(0xFFF0EBEB),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Row(
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                          height: 20.sp,
                                          width: 20.sp,
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              index == 0? SvgPicture.asset(
                                                AppImages.crown,
                                                height: 20.sp,
                                                width: 20.sp,
                                              ):0.0.sbH,
                                              AppText(
                                                "${index + 1}",
                                                size: 12.sp,
                                                weight: FontWeight.w700,
                                                color: index == 0? Colors.white: Colors.black,
                                              )
                                            ],
                                          ),
                                        ),
                                        10.sp.sbW,
                                        Container(
                                          height: 32.sp,
                                          width: 32.sp,
                                          decoration: BoxDecoration(
                                            shape: BoxShape.circle,
                                            image: DecorationImage(
                                              image: CachedNetworkImageProvider(
                                                  body["image"]
                                              ),
                                              fit: BoxFit.cover
                                            )
                                          ),
                                        ),
                                        // DefaultProfilePic(
                                        //   user: User(basicDetails: BasicDetails(profileImage:body["image"])),
                                        //   size: 32.sp,
                                        // ),
                                        16.sp.sbW,
                                        AppText(
                                          body["name"],
                                          size: 12.sp,
                                          weight: FontWeight.w700,
                                        )
                                      ],
                                    ),
                                    AppText(
                                      "${body["vote"]} Votes",
                                      size: 13.sp,
                                      color: const Color(0xFF4F4F4F),
                                    )
                                  ],
                                ),
                              );
                            }
                          ),
                        )
                      )
                    ],
                  ),
                ),
                model.data[i]["rankings"].any((element) => element["name"] == model.userService.user.name) ?
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 100.sp),
                    child: AppCard(
                      onTap: ()=> model.goToLeaderDetail(
                        model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name),
                        model.data[i]["rankings"][model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name)]
                      ),
                      bordered: true,
                      color: primaryColor,
                      heights: 48.sp,
                      padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 8.sp),
                      margin: 30.sp.padH,
                      borderWidth: 1.sp,
                      borderColor: const Color(0xFFF0EBEB),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              SizedBox(
                                height: 20.sp,
                                width: 20.sp,
                                child: AppText(
                                  "${model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name) + 1}",
                                  size: 12.sp,
                                  weight: FontWeight.w700,
                                  color: Colors.white,
                                ),
                              ),
                              10.sp.sbW,
                              Container(
                                height: 32.sp,
                                width: 32.sp,
                                decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    image: DecorationImage(
                                        image: CachedNetworkImageProvider(
                                            model.userService.user.basicDetails?.profileImage?? model.userService.user.basicDetails?.uploads?[0]??""
                                        ),
                                        fit: BoxFit.cover
                                    )
                                ),
                              ),
                              16.sp.sbW,
                              AppText(
                                "You",
                                size: 12.sp,
                                weight: FontWeight.w700,
                                color: Colors.white,
                              )
                            ],
                          ),
                          AppText(
                            "${model.data[i]["rankings"][model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name)]["vote"]} Votes",
                            size: 16.sp,
                            color: Colors.white,
                            weight: FontWeight.w600,
                          )
                        ],
                      ),
                    ),
                  ),
                ) : 0.0.sbW,
              ],
            );
          }
        ),
      ),
    );
  }
}
