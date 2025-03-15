import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../../data/cache/constants.dart';
import '../../../../data/model/get-vote-response.dart';
import '../../bottom.nav.ui.dart';

class LeaderShareScreen extends StatelessWidget {
  final int index;
  final Leaderboard data;
  const LeaderShareScreen({super.key, required this.index, required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        height: height(context),
        width: width(context),
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(AppImages.backgroundLeaderBoard),
            fit: BoxFit.fill
          )
        ),
        child: Column(
          children: [
            AppBar(),
            Expanded(
              child: Padding(
                padding: 16.sp.padA,
                child: Column(
                  children: [
                    30.sp.sbH,
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            height: 200.sp,
                            width: 200.sp,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.5.sp),
                              gradient: LinearGradient(
                                colors: [primaryColor, primaryColor, primaryColor, primaryColor, primaryColor, primaryColor, Colors.white.withOpacity(0.001), primaryColor,primaryColor,primaryColor, primaryColor, primaryColor, primaryColor],
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                              )
                            ),
                            child: Stack(
                              children: [
                                Align(
                                  alignment: Alignment.topLeft,
                                  child: Padding(
                                    padding: const EdgeInsets.all(8.0),
                                    child: buildSvgPicture(
                                      image: AppImages.award, size: 35.sp
                                    ),
                                  ),
                                ),
                                Align(
                                  alignment: Alignment.center,
                                  child: AppText(
                                    "$index",
                                    size: 115.2.sp,
                                    weight: FontWeight.w700,
                                    color: Colors.white,
                                  ),
                                )
                              ],
                            ),
                          ),
                          AppText(
                            "${data.votes} votes",
                            size: 31.sp,
                            color: Colors.white,
                            weight: FontWeight.w700,
                          ),
                          AppText(
                            "${data.user?.name}",
                            size: 16.sp,
                            color: Colors.white,
                            weight: FontWeight.w700,
                          ),

                        ],
                      )
                    ),
                    16.sp.sbH,
                    AppButton(
                      isLoading: false,
                      backGroundColor: Colors.white,
                      textColor: primaryColor,
                      text: "Share voting link",
                      onTap: (){
                        cache.feedInitialIndex = 2;
                        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 1,));
                      },
                    ),
                    16.sp.sbH,
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
