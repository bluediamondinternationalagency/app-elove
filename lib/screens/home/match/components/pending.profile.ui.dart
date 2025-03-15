import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/recieved-match-request.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/audio_player.dart';
import '../../../../widget/stateful-overlay.dart';
import '../../../base.ui.dart';
import '../match.vm.dart';

class PendingProfileView extends StatelessWidget {
  final ReceivedMatchResponse receivedResponse;
  const PendingProfileView({super.key, required this.receivedResponse});

  @override
  Widget build(BuildContext context) {
    return BaseView<MatchHomeViewModel>(
      notDefaultLoading: true,
      onModelReady: (m)=> m.profileInit(receivedResponse),
      builder: (_, model, theme, child)=> Stack(
        children: [
          Scaffold(
            appBar: AppBar(),
            body: Padding(
              padding: EdgeInsets.symmetric(vertical: 30.sp, horizontal: 16.sp),
              child: Column(
                children: [
                  Expanded(
                    child: ListView(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            Container(
                              height: (172/844)*height(context),
                              width: (146/390)*width(context),
                              // margin: 12.sp.padA,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(14.sp),
                                  image: DecorationImage(
                                      image: CachedNetworkImageProvider(receivedResponse.sender?.basicDetails?.profileImage??receivedResponse.sender?.basicDetails?.uploads?[0]??""),
                                      fit: BoxFit.cover
                                  )
                              ),
                            ),
                            10.sp.sbH,
                            AppText(
                              "${(receivedResponse.sender?.name??"").split(" ").first}, ${model.calculateAge(receivedResponse.sender?.basicDetails?.dob == null? DateTime.now(): DateTime.parse(receivedResponse.sender?.basicDetails?.dob??""))}",
                              weight: FontWeight.w700,
                            ),
                            5.sp.sbH,
                            AppText(
                              receivedResponse.sender?.basicDetails?.profession??"",
                              size: 10.sp,
                              color: const Color(0xFF948181),
                            ),
                            5.sp.sbH,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppImages.materialPoint,
                                  width: 13.09,
                                  height: 16.36,
                                  fit: BoxFit.cover,
                                ),
                                2.sp.sbW,
                                AppText(
                                  "${receivedResponse.sender?.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
                                  // "0 ${LocaleData.materialPoints.convertString()}",
                                  size: 10.sp,
                                  color: appPurple,
                                  align: TextAlign.center,
                                )
                              ],
                            ),
                            30.sp.sbH,
                            AppCard(
                              bordered: true,
                              borderWidth: 1.sp,
                              padding: 0.0.padA,
                              radius: 16.sp,
                              borderColor: const Color(0xFFE5DEDE),
                              child:
                              Column(
                                children: [
                                  Padding(
                                    padding: 20.sp.padA,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        AppText(
                                          "${receivedResponse.sender?.name??""} sent you a heart",
                                          size: 16.sp,
                                          weight: FontWeight.w600,
                                          align: TextAlign.center,
                                        ),
                                        5.sp.sbH,
                                        AppText(
                                          "Accept to start chat or reject if you're not interested",
                                          size: 11.sp,
                                          color: const Color(0xFF594D4D),
                                          align: TextAlign.center,
                                        ),

                                      ],
                                    ),
                                  ),
                                  Container(
                                    height: 1.sp,
                                    color: const Color(0xFFE5DEDE),
                                  ),
                                  Padding(
                                    padding: 20.sp.padA,
                                    child: Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      crossAxisAlignment: CrossAxisAlignment.center,
                                      children: [
                                        receivedResponse.sender?.basicDetails?.profileAudio != null? Row(
                                          children: [
                                            Expanded(child: SoundPlayer(url: receivedResponse.sender?.basicDetails?.profileAudio, blackText: true,)),
                                          ],
                                        ): 0.0.sbH,
                                        receivedResponse.sender?.basicDetails?.profileAudio != null? 16.sp.sbH: 0.0.sbH,
                                        AppText(
                                          "Common interests are highlighted in green.",
                                          size: 11.sp,
                                          color: const Color(0xFF594D4D),
                                          align: TextAlign.center,
                                        ),
                                        10.sp.sbH,
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Wrap(
                                                spacing: 4.sp, // Adjust spacing between chips
                                                runSpacing: 4.sp, // Adjust spacing between lines of chips
                                                direction: Axis.horizontal,
                                                alignment: WrapAlignment.center,
                                                children: List.generate(model.userList.length, (index) {
                                                  return OptionChip(
                                                      text: model.userList[index],
                                                      isTheSame:  model.myList.any((element) => element.toLowerCase() == model.userList[index].toLowerCase())
                                                    );
                                                  }
                                                )
                                              ),
                                            ),
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            )
                          ],
                        ),
                      ],
                    ),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: AppButton(
                          isLoading: false,
                          text: "Reject",
                          onTap: ()=> model.popDialog(
                              context: context,
                              title: "Reject ${(receivedResponse.sender?.name??"").toTitleCase()} Request",
                              onTap: ()=> model.rejectMatchRequest(receivedResponse.sender?.id??"")
                          ),
                          backGroundColor: Theme.of(context).cardColor,
                          textColor: primaryColor,
                        ),
                      ),
                      16.sp.sbW,
                      Expanded(
                        child: AppButton(
                          isLoading: false,
                          text: "Accept",
                          onTap: ()=> model.popDialog(
                            context: context,
                            title: "Accept ${(receivedResponse.sender?.name??"").toTitleCase()} Request",
                            onTap: ()=> model.sendHeart(receivedResponse.senderId??"", model.initialSelection)
                          ),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Container(
                                width: 32.sp,
                                height: 32.sp,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: Theme.of(context).cardColor,
                                  shape: BoxShape.circle
                                ),
                                child: Stack(
                                  alignment: Alignment.center,
                                  children: [
                                    buildSvgPicture(image: AppImages.justHeart, size: 30.sp),
                                    Padding(
                                      padding: 2.sp.padB,
                                      child: AppText(
                                        "${model.heartCount}",
                                        weight: FontWeight.w700,
                                        color: Colors.white,
                                        size: 10.sp,
                                      ),
                                    )
                                  ],
                                ),
                              ),
                              10.sp.sbW,
                              AppText(
                                "Accept",
                                weight: FontWeight.w700,
                                color: Colors.white,
                                size: 16.sp,
                              )
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ),
          model.showOutOfInteraction? OutOfInteractionOverLay(
            closeModal: model.stopOutOfInteraction,
            goToAddInteractions: model.goToAssets,
          ): 0.0.sbH
        ],
      ),
    );
  }
}

class OptionChip extends StatelessWidget {
  final String text;
  final bool isTheSame;
  const OptionChip({
    Key? key, required this.text, required this.isTheSame,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.all(4.0),
      padding: EdgeInsets.symmetric(horizontal: 8.0, vertical: 4.0),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10.0),
        border: Border.all(
            width: 1.0,
            color: isTheSame ? const Color(0xFF83E0AC) : const Color(0xFFE5DEDE)
        ),
        color: isTheSame ? const Color(0xFFCDF3DE) : Colors.transparent,
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 11.0,
          color: const Color(0xFF3B3434),
        ),
      ),
    );
  }
}
