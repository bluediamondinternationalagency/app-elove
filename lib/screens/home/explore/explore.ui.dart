import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/data/cache/palette.dart';
import 'package:r4m/data/repository/repository.service.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/utils/shimmer_loaders.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-card.dart';
import 'package:r4m/widget/apptexts.dart';

import '../../../data/model/recommendation-response.dart';
import '../../../data/model/user.model.dart';
import '../../../widget/app-button.dart';
import '../../../widget/audio_player.dart';
import '../../../widget/default-profile-pic.dart';
import '../../base.ui.dart';
import 'explore.vm.dart';

class ExploreHomeScreen extends StatelessWidget {
  const ExploreHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ExploreHomeViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              16.sp.sbW,
              Expanded(
                child: Row(
                  children: [
                    InkWell(
                      onTap: model.goToProfile,
                      child: DefaultProfilePic(
                        user: model.userService.user,
                      ),
                    ),
                    10.sp.sbW,
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        AppText(
                          model.userService.user.name??"",
                          size: 15,
                          weight: FontWeight.w700,
                        ),
                        Row(
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            SvgPicture.asset(
                              AppImages.materialPoint,
                              width: 13.09,
                              height: 16.36,
                              fit: BoxFit.cover,
                            ),
                            2.sp.sbW,
                            AppText(
                              "${model.userService.user.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
                              size: 10.sp,
                              color: appPurple,
                            )
                          ],
                        )
                      ],
                    )
                  ],
                ),
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  AppCard(
                    bordered: true,
                    borderColor: Theme.of(context).textTheme.bodyMedium?.color,
                    radius: 40,
                    onTap: (){
                      model.getUser();
                    },
                    padding: 12.0.padA,
                    expandable: true,
                    child: Row(
                      children: [
                        SvgPicture.asset(AppImages.shop, height: 14, width: 14,),
                        2.0.sbW,
                        AppText(
                          LocaleData.assets.convertString(),
                          size: 10,
                        )
                      ],
                    ),
                  ),
                  10.sp.sbW,
                  AppCard(
                    bordered: true,
                    borderColor: Theme.of(context).textTheme.bodyMedium?.color,
                    radius: 40,
                    padding: 12.0.padA,
                    expandable: true,
                    child: Row(
                      children: [
                        SvgPicture.asset(AppImages.explore, height: 14, width: 14,),
                        2.0.sbW,
                        AppText(
                          LocaleData.filter.convertString(),
                          size: 10,
                        )
                      ],
                    ),
                  ),
                ],
              ),
              16.sp.sbW,
            ],
          ),
        ),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            20.sp.sbH,
            SizedBox(
              height: 59.sp,
              width: width(context),
              child: ListView.builder(
                itemCount: 22,
                scrollDirection: Axis.horizontal,
                itemBuilder: (_, i){
                  return Container(
                    margin: 8.sp.padR,
                    height: 59.sp,
                    width: 59.sp,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color: i<4? primaryColor : Colors.transparent, width: i<4? 3: 0),
                      image: DecorationImage(
                        image: CachedNetworkImageProvider(
                          i % 3 == 0? AppImages.pic1: AppImages.pic2,
                        ),
                        fit: BoxFit.fill
                      )
                    ),
                  );
                }
              ),
            ),
            20.sp.sbH,
            Expanded(
              child: PageView.builder(
                controller: model.pageController,
                onPageChanged: model.changeRecommendation,
                itemCount: model.isLoading && model.recommendations.isEmpty? 3 : model.recommendations.length,
                itemBuilder: (_, i){
                  Recommendations? recommend = model.recommendations[i];
                  return Container(
                    height: height(context),
                    width: width(context),
                    margin: 8.sp.padH,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30.sp),
                      image: model.isLoading && model.recommendations.isEmpty? null : DecorationImage(
                        image: CachedNetworkImageProvider(
                          model.recommendations[i].basicDetails?.uploads?[0]??""
                        ),
                        fit: BoxFit.fill
                      )
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(30.sp),
                      child: Container(
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.transparent,
                              Color(0x98DA4D1F)
                            ],
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter
                          ),
                        ),
                        child: Container(
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                                colors: [
                                  Colors.transparent,
                                  Colors.black45
                                ],
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter
                            ),
                          ),
                          child: model.isLoading && model.recommendations.isEmpty?
                          const ShimmerCard():
                          Padding(
                            padding: 16.sp.padA,
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  "${(recommend.name??"").split(" ").first}, ${model.calculateAge(DateTime.parse(recommend.basicDetails?.dob??"${DateTime.now()}"))}",
                                  size: 31.sp,
                                  align: TextAlign.start,
                                  color: Colors.white,
                                  isBold: true,
                                ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.materialPoint,
                                      width: 13.09,
                                      height: 16.36,
                                      fit: BoxFit.cover,
                                    ),
                                    2.sp.sbW,
                                    AppText(
                                      "${recommend.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
                                      size: 10.sp,
                                      color: Colors.white,
                                      isBold: true,
                                    )
                                  ],
                                ),
                                10.sp.sbH,
                                Row(
                                  children: [
                                    Expanded(child: SoundPlayer(url: recommend.basicDetails?.profileAudio,)),
                                  ],
                                ),
                                16.sp.sbH,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    SvgPicture.asset(
                                      AppImages.locationRed,
                                      height: 16.sp,
                                      width: 16.sp,
                                    ),
                                    10.sp.sbW,
                                    AppText(recommend.basicDetails?.state??"", size: 13.sp, isBold: true, color: Colors.white,)
                                  ],
                                ),
                                8.sp.sbH,
                                Row(
                                  children: [
                                    AppCard(
                                      expandable: true,
                                      bordered: true,
                                      borderWidth: 1.sp,
                                      color: Colors.white.withOpacity(0.05),
                                      borderColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.0.sp, vertical: 2.sp
                                      ),
                                      child: AppText(
                                        recommend.basicDetails?.religion == null? "": (religionOptions.firstWhere((element) => element['value']== (model.userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
                                        size: 10.sp,
                                        color: Colors.white,
                                      ),
                                    ),
                                    5.sp.sbW,
                                    AppCard(
                                      expandable: true,
                                      bordered: true,
                                      borderWidth: 1.sp,
                                      color: Colors.white.withOpacity(0.05),
                                      borderColor: Colors.white,
                                      padding: EdgeInsets.symmetric(
                                        horizontal: 8.0.sp, vertical: 2.sp
                                      ),
                                      child: AppText(
                                        recommend.basicDetails?.profession??"",
                                        size: 10.sp,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  );
                }
              )
            ),
            30.sp.sbH,
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Column(
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        GestureCount(count: "${model.breakdown.heart??0}",),
                        15.sp.sbW,
                        GestureCount(count: "${model.breakdown.wave??0}",),
                        15.sp.sbW,
                        GestureCount(count: "${model.breakdown.rose??0}",),
                      ],
                    ),
                    10.sp.sbH,
                    AppCard(
                      expandable: true,
                      color: const Color(0xFFF0EBEB),
                      padding: 10.sp.padA,
                      radius: 120.sp,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          GestureButton(
                            onTap: (){},
                            imageOne: AppImages.love,
                            imageTwo: AppImages.love1
                          ),
                          15.sp.sbW,
                          GestureButton(
                            onTap: (){},
                            imageOne: AppImages.wave,
                            imageTwo: AppImages.wave1
                          ),
                          15.sp.sbW,
                          GestureButton(
                            onTap: (){},
                            imageOne: AppImages.flower,
                            imageTwo: AppImages.flower1
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ],
            ),
            120.sp.sbH,
          ],
        ),

      ),
    );
  }
}

class GestureButton extends StatefulWidget {
  final VoidCallback onTap;
  final String imageOne;
  final String imageTwo;
  const GestureButton({super.key, required this.onTap, required this.imageOne, required this.imageTwo});

  @override
  State<GestureButton> createState() => _GestureButtonState();
}

class _GestureButtonState extends State<GestureButton> {
  String image = "";

  @override
  void initState() {
    image = widget.imageTwo;
    super.initState();
  }

  pressDown(){
    image = widget.imageOne;
    setState(() {});
  }

  pressUp(){
    image = widget.imageTwo;
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    return InkWell(
      borderRadius: BorderRadius.circular(45.sp),
      onTap: widget.onTap,
      onTapDown: (_) => pressDown(),
      onTapUp: (_) => pressUp(),
      child: SvgPicture.asset(
        image,
        height: 45.sp,
        width: 45.sp,
      ),
    );
  }
}


class GestureCount extends StatelessWidget {
  final String count;
  const GestureCount({
    super.key, required this.count,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 45.sp,
      child: Center(
        child: Container(
          height: 19.sp,
          width: 19.sp,
          alignment: Alignment.center,
          decoration: ShapeDecoration(
            shape: const OvalBorder(),
            color: primaryColor
          ),
          child: AppText(
            count,
            color: Colors.white,
            size: 8.sp,
            weight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}

class CompleteProfilePopUp extends StatelessWidget {
  final User user;
  final VoidCallback onTap;
  final double height;
  const CompleteProfilePopUp({super.key, required this.user, required this.onTap, required this.height});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.sp, vertical: 20.sp),
      child: ListView(
        padding: 0.0.padA,
        children: [
          SizedBox(
            height: height - 80.sp,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(115.sp/2),
                  child: SizedBox(
                    height: 115.sp,
                    width: 115.sp,
                    child: Stack(
                      alignment: Alignment.bottomCenter,
                      children: [
                        DefaultProfilePic(
                          user: user,
                          size: 115.sp,
                          textSize: 47.sp,
                        ),
                        SvgPicture.asset(AppImages.test, width: 115.sp, fit: BoxFit.fitWidth,),
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: AppText(
                            "${(user.basicDetails?.completion??0).toInt()}%",
                            color: Colors.white,
                            weight: FontWeight.w700,
                            size: 20.sp,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                Column(
                  children: [
                    AppText(
                      LocaleData.noOneCanSeeYou.convertString(),
                      isBold: true,
                      align: TextAlign.center,
                      size: 16.sp,
                    ),
                    16.sp.sbH,
                    AppText(
                      LocaleData.inOrderToSend.convertString(),
                      align: TextAlign.center,
                    )
                  ],
                ),
                Column(
                  children: [
                    AppButton(
                      isLoading: false,
                      text: LocaleData.completeMyProfile.convertString(),
                      onTap: (){
                        navigationService.goBack();
                        onTap();
                      },
                    ),
                    5.sp.sbH,
                    AppButton(
                      isLoading: false,
                      text: LocaleData.remindMeLater.convertString(),
                      onTap: navigationService.goBack,
                      backGroundColor: Colors.white,
                      textColor: primaryColor,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
