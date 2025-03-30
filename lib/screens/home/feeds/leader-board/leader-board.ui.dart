import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/model/recommendation-response.dart';
import 'package:e_love_lounge/data/model/user.model.dart';
import 'package:e_love_lounge/utils/shimmer_loaders.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/default-profile-pic.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/get-vote-response.dart';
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
      onModelReady: (m)=> m.getLeaderBoard(),
      builder: (_, model, theme, child)=> Scaffold(
        body:

        !model.isLoading && model.leaderBoards.isEmpty?
        const Center(
          child: AppText("No leaderboard available at the moment"),
        ):
        model.isLoading && model.leaderBoards.isEmpty?
        PageView.builder(
            itemCount: 3,
            scrollDirection: Axis.horizontal,
            itemBuilder: (_, i){
              return Stack(
                children: [
                  Padding(
                    padding: EdgeInsets.only(left: 16.sp, right: 16.sp, top: 13.sp),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            SizedBox(
                              height: 125.sp,
                              width: 125.sp,
                              child: const ShimmerCard(),
                            ),
                          ],
                        ),
                        10.sp.sbH,
                        SizedBox(
                          height: 16.sp,
                          width: 100.sp,
                          child: const ShimmerCard(),
                        ),
                        7.sp.sbH,
                        SizedBox(
                          height: 10.sp,
                          width: 130.sp,
                          child: const ShimmerCard(),
                        ),
                        16.sp.sbH,
                        SizedBox(
                          width: 181.59.sp,
                          height: 11.sp,
                          child: const ShimmerCard(),
                        ),
                        2.sp.sbH,
                        SizedBox(
                          height: 6.sp,
                          width: 100.sp,
                          child: const ShimmerCard(),
                        ),
                        30.sp.sbH,
                        Expanded(
                            child: Padding(
                              padding: 16.sp.padH,
                            )
                        )
                      ],
                    ),
                  ),
                  // model.data[i]["rankings"].any((element) => element["name"] == model.userService.user.name) ?
                  // Align(
                  //   alignment: Alignment.bottomRight,
                  //   child: Padding(
                  //     padding: EdgeInsets.only(bottom: 100.sp),
                  //     child: AppCard(
                  //       onTap: ()=> model.goToLeaderDetail(
                  //         model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name),
                  //         model.data[i]["rankings"][model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name)]
                  //       ),
                  //       bordered: true,
                  //       color: primaryColor,
                  //       heights: 48.sp,
                  //       padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 8.sp),
                  //       margin: 30.sp.padH,
                  //       borderWidth: 1.sp,
                  //       borderColor: const Color(0xFFF0EBEB),
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Row(
                  //             crossAxisAlignment: CrossAxisAlignment.center,
                  //             children: [
                  //               SizedBox(
                  //                 height: 20.sp,
                  //                 width: 20.sp,
                  //                 child: AppText(
                  //                   "${model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name) + 1}",
                  //                   size: 12.sp,
                  //                   weight: FontWeight.w700,
                  //                   color: Colors.white,
                  //                 ),
                  //               ),
                  //               10.sp.sbW,
                  //               Container(
                  //                 height: 32.sp,
                  //                 width: 32.sp,
                  //                 decoration: BoxDecoration(
                  //                     shape: BoxShape.circle,
                  //                     image: DecorationImage(
                  //                         image: CachedNetworkImageProvider(
                  //                             model.userService.user.basicDetails?.profileImage?? model.userService.user.basicDetails?.uploads?[0]??""
                  //                         ),
                  //                         fit: BoxFit.cover
                  //                     )
                  //                 ),
                  //               ),
                  //               16.sp.sbW,
                  //               AppText(
                  //                 "You",
                  //                 size: 12.sp,
                  //                 weight: FontWeight.w700,
                  //                 color: Colors.white,
                  //               )
                  //             ],
                  //           ),
                  //           AppText(
                  //             "${model.data[i]["rankings"][model.data[i]["rankings"].indexWhere((element) => element["name"] == model.userService.user.name)]["vote"]} Votes",
                  //             size: 16.sp,
                  //             color: Colors.white,
                  //             weight: FontWeight.w600,
                  //           )
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  // ) : 0.0.sbW,
                ],
              );
            }
        ):
        PageView.builder(
          controller: model.pageController,
          itemCount: model.leaderBoards.length,
          onPageChanged: model.onPageChange,
          scrollDirection: Axis.horizontal,
          itemBuilder: (_, i){
            DateTime startDate = DateTime.tryParse(model.leaderBoards[i].createdAt??"")??DateTime.now();
            DateTime endDate = DateTime.tryParse(model.leaderBoards[i].endsBy??"")??DateTime.now();
            int totalDuration = endDate.difference(startDate).inDays;
            int currentDuration = endDate.difference(DateTime.now()).inDays < 0? endDate.difference(startDate).inDays: endDate.difference(DateTime.now()).inDays;
            List<Leaderboard> allVotes =  model.leaderBoards[i].votes?? [];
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
                          AppCard(
                            heights: 125.sp,
                            widths: 125.sp,
                            padding: 1.0.padA,
                            bordered: true,
                            borderWidth: 2,
                            child: CachedNetworkImage(
                              imageUrl: model.leaderBoards[i].image??"",
                              fit: BoxFit.fill,
                            ),
                          ),
                          Material(
                            color: Colors.transparent,
                            child: InkWell(
                              onTap: i==(model.leaderBoards.length - 1)? null : ()=> model.goToNext(i),
                              child: SizedBox(
                                height: 125.sp,
                                width: 50.sp,
                                child: Center(
                                  child: Icon(Icons.arrow_forward_ios, color: i==(model.leaderBoards.length - 1)?Colors.grey.withOpacity(0.5): null ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      10.sp.sbH,
                      AppText(
                        model.leaderBoards[i].title??"",
                        size: 16.sp,
                        weight: FontWeight.w700,
                      ),
                      7.sp.sbH,
                      AppText(
                        model.leaderBoards[i].reward??"",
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          AppText(
                            "From: ${Utils.toDates(startDate).split(",").first}   -",
                            size: 8.sp,
                          ),
                          AppText(
                            "   To: ${Utils.toDates(endDate).split(",").first}",
                            size: 8.sp,
                          ),

                        ],
                      ),
                      30.sp.sbH,
                      Expanded(
                        child: Padding(
                          padding: 16.sp.padH,
                          child:
                          !model.isChallengeLoading && (model.leaderBoards[i].votes??[]).isEmpty?
                          Center(
                            child: Padding(
                              padding: 120.sp.padB,
                              child: AppText(
                                "No votes and no ranking yet,\nTo participate go to activity and take up some challenges",
                                size: 15.sp,
                                align: TextAlign.center,
                                color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.6),
                              ),
                            ),
                          ):
                          model.isChallengeLoading && (model.leaderBoards[i].votes??[]).isEmpty?
                          ListView.builder(
                              itemCount: 3,
                              shrinkWrap: true,
                              physics: const NeverScrollableScrollPhysics(),
                              itemBuilder: (_, i){
                                return AppCard(
                                  heights: 70.sp,
                                  margin: 3.sp.padB,
                                  padding: 5.sp.padA,
                                  bordered: true,
                                  borderWidth: 1.sp,
                                  borderColor: Theme.of(context).dividerColor,
                                  child: const ShimmerCard(),
                                );
                              }
                          ):
                          ListView.builder(
                            itemCount: model.leaderBoards[i].votes?.length??0,
                            padding: 150.sp.padB,
                            itemBuilder: (_, index){
                              Leaderboard votes =  model.leaderBoards[i].votes?[index]?? Leaderboard();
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
                                        DefaultProfilePic(user: votes.user, size: 32.sp,),
                                        16.sp.sbW,
                                        AppText(
                                          votes.user?.name??"",
                                          size: 12.sp,
                                          weight: FontWeight.w700,
                                        )
                                      ],
                                    ),
                                    AppText(
                                      "${votes.votes} Votes",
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
                allVotes.any((element) => element.user?.id == model.userService.user.id) ?
                Align(
                  alignment: Alignment.bottomRight,
                  child: Padding(
                    padding: EdgeInsets.only(bottom: 100.sp),
                    child: AppCard(
                      onTap: ()=> model.goToLeaderDetail(
                        allVotes.indexWhere((element) => element.user?.id == model.userService.user.id),
                        allVotes.firstWhere((element) => element.user?.id == model.userService.user.id)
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
                                  "${allVotes.firstWhere((element) => element.user?.id == model.userService.user.id).rank}",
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
                            "${allVotes.firstWhere((element) => element.user?.id == model.userService.user.id).votes} Votes",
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
