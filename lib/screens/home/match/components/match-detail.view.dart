import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/services/local/user.service.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../../data/model/match-response.dart';
import '../../../../data/model/user.model.dart';
import '../../../base.ui.dart';
import '../match.vm.dart';

class MatchDetailView extends StatelessWidget {
  final MatchResponse matchResponse;
  const MatchDetailView({super.key, required this.matchResponse});

  @override
  Widget build(BuildContext context) {
    User? showOther = userService.user.id == matchResponse.initiatorId? matchResponse.match: matchResponse.initiator;
    return BaseView<MatchHomeViewModel>(
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Container(
          width: width(context),
          height: height(context),
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Container(
                width: width(context),
                height: (380/844)*height(context),
                // color: Colors.blue,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    Container(
                      height: (310/844)*height(context),
                      width: (314/390)*width(context),
                      padding: 8.sp.padA,
                      child: Stack(
                        children: [
                          Align(
                            alignment: Alignment.bottomRight,
                            child: Container(
                              height: (195/844)*height(context),
                              width: (166/390)*width(context),
                              // margin: 12.sp.padA,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14.sp),
                                  image: DecorationImage(
                                      image: CachedNetworkImageProvider(showOther?.basicDetails?.profileImage??showOther?.basicDetails?.uploads?[0]??""),
                                      fit: BoxFit.cover
                                  )
                              ),
                            ),
                          ),
                          Container(
                            height: (195/844)*height(context),
                            width: (166/390)*width(context),
                            // margin: 12.sp.padA,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(14.sp),
                              image: DecorationImage(
                                image: CachedNetworkImageProvider(userService.user.basicDetails?.profileImage??userService.user.basicDetails?.uploads?[0]??""),
                                fit: BoxFit.cover
                              )
                            ),
                          ),
                          Align(
                            alignment: Alignment.center,
                            child: Container(
                              height: 60.sp,
                              width: 60.sp,
                              decoration: const ShapeDecoration(
                                shape: OvalBorder(),
                                color: Colors.white
                              ),
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  buildSvgPicture(
                                      image: AppImages.justHeart,
                                      size: 45.sp
                                  ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              40.sp.sbH,
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      children: [
                        AppText("You’ve been\nmatched!",
                          size: 31.sp,
                          weight: FontWeight.w700,
                          align: TextAlign.center,
                        ),
                        10.sp.sbH,
                        const AppText("Make the first move—say hello!",
                          align: TextAlign.center,
                        ),
                      ],
                    ),
                    Column(
                      children: [
                        AppButton(
                          isLoading: false,
                          text: "Open Chat",
                          onTap: ()=> model.goToChat(matchResponse),
                        ),
                        6.sp.sbH,
                        InkWell(
                          onTap: ()=> model.popDialog(
                            context: context,
                            title: "Unmatch ${(showOther?.name??"").toTitleCase()}",
                            onTap: ()=> model.unMatchUser(showOther?.id??"")
                          ),
                          child: Padding(
                            padding: 10.sp.padA,
                            child: AppText(
                              "Quietly un-match me",
                              color: orange,
                            ),
                          ),
                        ),
                        6.sp.sbH,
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
}
