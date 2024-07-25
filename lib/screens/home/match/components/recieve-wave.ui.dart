import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:r4m/utils/string-extensions.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../data/cache/palette.dart';
import '../../../../data/model/user.model.dart';
import '../../../../localization/locales.dart';
import '../../../../utils/widget_extensions.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../../widget/audio_player.dart';
import '../../../../widget/stateful-overlay.dart';
import '../../../../widget/svg_builder.dart';
import '../../../base.ui.dart';
import '../match.vm.dart';
import 'pending.profile.ui.dart';

class ReceivedWaveScreen extends StatelessWidget {
  final User sender;
  final int index;
  final String type;
  const ReceivedWaveScreen({super.key, required this.sender, required this.type, required this.index});

  @override
  Widget build(BuildContext context) {
    return BaseView<MatchHomeViewModel>(
      notDefaultLoading: true,
      onModelReady: (m)=> m.waveInit(sender),
      builder: (_, model, theme, child)=> Scaffold(
        body: Stack(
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
                              Hero(
                                tag: (sender.id??"")+index.toString(),
                                child: Container(
                                  height: (172/844)*height(context),
                                  width: (146/390)*width(context),
                                  // margin: 12.sp.padA,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(14.sp),
                                      image: DecorationImage(
                                          image: CachedNetworkImageProvider(sender.basicDetails?.profileImage??sender.basicDetails?.uploads?[0]??""),
                                          fit: BoxFit.cover
                                      )
                                  ),
                                ),
                              ),
                              10.sp.sbH,
                              AppText(
                                "${(sender.name??"").split(" ").first}, ${model.calculateAge(sender.basicDetails?.dob == null? DateTime.now(): DateTime.parse(sender.basicDetails?.dob??""))}",
                                weight: FontWeight.w700,
                              ),
                              5.sp.sbH,
                              AppText(
                                sender.basicDetails?.profession??"",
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
                                    "${sender.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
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
                                            "Sent you a $type",
                                            size: 16.sp,
                                            weight: FontWeight.w600,
                                            align: TextAlign.center,
                                          ),
                                          5.sp.sbH,
                                          AppText(
                                            "Send wave or send a heart to initiate communication with ${(sender.name??"").split(" ").first}",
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
                                          sender.basicDetails?.profileAudio != null? Row(
                                            children: [
                                              Expanded(child: SoundPlayer(url: sender.basicDetails?.profileAudio,)),
                                            ],
                                          ): 0.0.sbH,
                                          sender.basicDetails?.profileAudio != null? 16.sp.sbH: 0.0.sbH,
                                          AppText(
                                            "What you have in common is highlighted in green.",
                                            size: 11.sp,
                                            color: const Color(0xFF594D4D),
                                            align: TextAlign.center,
                                          ),
                                          10.sp.sbH,
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Wrap(
                                                alignment: WrapAlignment.center,
                                                children: [
                                                  OptionChip(
                                                      text: model.userList[0],
                                                      isTheSame: model.userList[0] == model.myList[0] && model.userList[0] != "No religion set"
                                                  ),
                                                  OptionChip(
                                                      text: model.userList[1],
                                                      isTheSame: model.userList[1] == model.myList[1] && model.userList[1] != "No profession"
                                                  ),
                                                  OptionChip(
                                                      text: model.userList[2],
                                                      isTheSame: model.userList[2] == model.myList[2] && model.userList[2] != "No location set"
                                                  ),

                                                ],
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
                    AppButton(
                      isLoading: false,
                      onTap: ()=> model.popDialog(
                          context: context,
                          title: "Send wave to ${(sender.name??"").toTitleCase()}",
                          onTap: ()=> model.sendWave(sender.id??"", model.initialSelection, fromWave: true, user: sender)
                      ),
                      backGroundColor: Theme.of(context).cardColor,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Container(
                            width: 32.sp,
                            height: 32.sp,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                color: const Color(0xFFD8CDCD),
                                shape: BoxShape.circle
                            ),
                            child: Stack(
                              alignment: Alignment.center,
                              children: [
                                buildSvgPicture(image: AppImages.justWave, size: 30.sp),
                                AppText(
                                  "${model.waveCount}",
                                  weight: FontWeight.w700,
                                  color: Colors.black,
                                  size: 12.sp,
                                )
                              ],
                            ),
                          ),
                          10.sp.sbW,
                          AppText(
                            "Send wave",
                            weight: FontWeight.w700,
                            color: Colors.black87,
                            size: 16.sp,
                          )
                        ],
                      ),
                    ),
                    10.sp.sbH,
                    AppButton(
                      isLoading: false,
                      onTap: ()=> model.popDialog(
                          context: context,
                          title: "Send heart to ${(sender.name??"").toTitleCase()}",
                          onTap: ()=> model.sendHeart(sender.id??"", model.initialSelection, fromWave: true, user: sender)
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
                            "Send Heart",
                            weight: FontWeight.w700,
                            color: Colors.white,
                            size: 16.sp,
                          )
                        ],
                      ),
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
      ),
    );
  }
}
