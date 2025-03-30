import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lottie/lottie.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/shimmer_loaders.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/video_widget.dart';

import '../../../data/model/recommendation-response.dart';
import '../../../data/model/user.model.dart';
import '../../../widget/app-button.dart';
import '../../../widget/audio_player.dart';
import '../../../widget/default-profile-pic.dart';
import '../../../widget/interaction-build.dart';
import '../../../widget/stateful-overlay.dart';
import '../../base.ui.dart';
import 'explore-picture-view.dart';
import 'explore.vm.dart';

class ExploreHomeScreen extends StatelessWidget {
  const ExploreHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ExploreHomeViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Stack(
        children: [
          Scaffold(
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
                              (model.userService.user.name??"").split(" ").first,
                              size: 15,
                              weight: FontWeight.w700,
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(
                                  AppImages.materialPoint,
                                  width: 13.09.sp,
                                  height: 16.36.sp,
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
                        onTap:()=> model.assetsView(model.currentIndex),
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
                        onTap: model.goToFilter,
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
                !model.isLoading && model.questions.isEmpty ? 0.0.sbH : 20.sp.sbH,
                !model.isLoading && model.questions.isEmpty ? 0.0.sbH : SizedBox(
                  height: 59.sp,
                  width: width(context),
                  child: model.isLoading && model.questions.isEmpty?
                  ListView.builder(
                    padding: 30.sp.padL,
                    itemCount: 7,
                    scrollDirection: Axis.horizontal,
                    itemBuilder: (_, i){
                      return Container(
                        margin: 8.sp.padR,
                        height: 59.sp,
                        width: 59.sp,
                        alignment: Alignment.center,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(59.sp/2),
                          child: const ShimmerCard()
                        ),
                      );
                    }
                  ):
                  ListView.builder(
                    itemCount: model.questions.length,
                    scrollDirection: Axis.horizontal,
                    padding: 30.sp.padL,
                    itemBuilder: (_, i){
                      return Container(
                        margin: 8.sp.padR,
                        height: 59.sp,
                        width: 59.sp,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: primaryColor,
                        ),
                        child: InkWell(
                          onTap: ()=> model.goToDetails(model.questions[i]),
                          child: Hero(
                            tag: model.questions[i].id??"",
                            child: DefaultProfilePic(
                              user: model.questions[i].author,
                              size: model.ids.contains(model.questions[i].id??"")? 59.sp: 54.sp,
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                ),
                20.sp.sbH,
                Expanded(
                  child: !model.isLoading && model.recommendations.isEmpty? AppCard(
                    margin: 40.sp.padH,
                    borderRadius: BorderRadius.circular(30.sp),
                    color: disablePrimaryColor.withOpacity(0.2),
                    bordered: true,
                    borderWidth: 1.sp,
                    borderColor: disablePrimaryColor,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppText(
                          "There are no recommendations\nat the moment.",
                          style: Theme.of(context).textTheme.bodySmall?.copyWith(fontSize: 20.sp, color: secondaryColor),
                          align: TextAlign.center,
                        ),
                      ],
                    ),
                  ):PageView.builder(
                    controller: model.pageController,
                    onPageChanged: model.changeRecommendation,
                    itemCount: model.isLoading && model.recommendations.isEmpty? 3 : model.recommendations.length,
                    itemBuilder: (_, i){
                      return
                      model.isLoading && model.recommendations.isEmpty? AppCard(
                        heights: height(context),
                        widths: width(context),
                        borderRadius: BorderRadius.circular(30.sp),
                        margin: 8.sp.padH,
                        bordered: true,
                        borderWidth: 1,
                        borderColor: Theme.of(context).disabledColor,
                        padding: 10.0.padA,
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(20.sp),
                          child: const ShimmerCard()),
                      )
                      :
                      // i == model.recommendations.length?
                      // AppCard(
                      //   color: Theme.of(context).disabledColor.withOpacity(0.3),
                      //   borderRadius:  BorderRadius.circular(30.sp),
                      //   margin: 8.sp.padH,
                      //   padding: 0.0.padA,
                      // ):
                      RecommendView(
                        key: model.recommendViewKeys[i],
                        recommend: model.recommendations[i],
                        isLoading: model.isLoading,
                        length: model.recommendations.length,
                        age: "${model.calculateAge(DateTime.parse(model.recommendations[i].basicDetails?.dob??"${DateTime.now()}"))}",
                        religion: (religionOptions.firstWhere((element) => element['value']== (model.userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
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
                            GestureCount(count: model.heartCount.toString(),),
                            15.sp.sbW,
                            GestureCount(count: model.waveCount.toString(),),
                            15.sp.sbW,
                            GestureCount(count: model.flowerCount.toString(),),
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
                                onTap: model.sendHeart,
                                imageOne: AppImages.love,
                                imageTwo: AppImages.love1
                              ),
                              15.sp.sbW,
                              GestureButton(
                                onTap: model.sendWave,
                                imageOne: AppImages.wave,
                                imageTwo: AppImages.wave1
                              ),
                              15.sp.sbW,
                              GestureButton(
                                onTap: model.startFlower,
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
          model.showFlower? OverLayDialog(
            textEditingController: model.flowerTextController,
            goBack: model.sendFlower,
            isLoading: model.isLoading,
            onChange: model.onChange,
            stopFlower: model.stopFlower,
          ): 0.0.sbH,
          model.showOutOfInteraction? OutOfInteractionOverLay(
            closeModal: model.stopOutOfInteraction,
            goToAddInteractions: ()=> model.assetsView(model.currentIndex),
          ): 0.0.sbH,
        ],
      ),
    );
  }
}

class RecommendView extends StatefulWidget {
  const RecommendView({
    super.key,
    required this.recommend,
    required this.isLoading,
    required this.length,
    required this.age,
    required this.religion,
  });

  final Recommendations? recommend;
  final bool isLoading;
  final int length;
  final String age;
  final String religion;

  @override
  State<RecommendView> createState() => RecommendViewState();
}

class RecommendViewState extends State<RecommendView> with SingleTickerProviderStateMixin {
  bool isWaving = false;
  bool isFlower = false;
  bool isHeart = false;

  bool isNetworkVideo(String media){
    return media.toLowerCase().endsWith(".mp4") || media.toLowerCase().endsWith(".mov");
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap:()=> navigationService.navigateToWidget(ExplorePictureView(imageUrl: widget.recommend?.basicDetails?.uploads??[],)),
      child: Hero(
        tag: widget.recommend?.basicDetails?.uploads?.first??"",
        child: Container(
          height: height(context),
          width: width(context),
          margin: 8.sp.padH,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(30.sp),
            image: widget.isLoading && widget.length == 0 ? null :

            (  isNetworkVideo(widget.recommend?.basicDetails?.uploads?.first ?? "")? null:
                DecorationImage(
                image: CachedNetworkImageProvider(
                    widget.recommend?.basicDetails?.uploads?.first ?? ""
                ),
                fit: BoxFit.cover
            )),
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30.sp),
            child: Stack(
              children: [
                if(isNetworkVideo(widget.recommend?.basicDetails?.uploads?.first ?? ""))
                VideoWidget(url: widget.recommend?.basicDetails?.uploads?.first ?? ""),
                Container(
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
                    child: widget.isLoading && widget.length == 0
                        ? const ShimmerCard()
                        : Padding(
                      padding: 16.sp.padA,
                      child: Column(
                        children: [
                          Row(
                            children: List.generate(
                              widget.recommend?.basicDetails?.uploads?.length??0,
                              (index) {
                                return Expanded(
                                  child: Container(
                                    height: 4.sp,
                                    margin: EdgeInsets.symmetric(
                                      horizontal: 1.5.sp,
                                      vertical: 3.sp,
                                    ),
                                    color: index == 0? primaryColor: Colors.white,
                                  ),
                                );
                              }
                            ),
                          ),
                          Expanded(
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.end,
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  "${(widget.recommend?.name ?? "").split(" ").first}, ${widget.age}",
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
                                      "${widget.recommend?.materialPoints?.total ?? 0} ${LocaleData.materialPoints.convertString()}",
                                      size: 10.sp,
                                      color: Colors.white,
                                      isBold: true,
                                    )
                                  ],
                                ),
                                widget.recommend?.basicDetails?.profileAudio != null? 10.sp.sbH: 0.0.sbH,
                                widget.recommend?.basicDetails?.profileAudio != null? Row(
                                  children: [
                                    Expanded(child: SoundPlayer(url: widget.recommend?.basicDetails?.profileAudio,)),
                                  ],
                                ): 0.0.sbH,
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
                                    AppText(widget.recommend?.basicDetails?.state ?? "", size: 13.sp, isBold: true, color: Colors.white,)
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
                                        widget.recommend?.basicDetails?.religion == null ? "" : widget.religion,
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
                                        widget.recommend?.basicDetails?.profession ?? "",
                                        size: 10.sp,
                                        color: Colors.white,
                                      ),
                                    ),
                                  ],
                                )
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
                isWaving || isFlower || isHeart
                    ? AnimatedSvgWidget(svg: isWaving ? AppImages.justWave : isFlower ? AppImages.justRose : AppImages.justHeart,)
                    : 0.0.sbH
              ],
            ),
          ),
        ),
      ),
    );
  }

  void startWave() async {
    setState(() {
      isWaving = true;
    });
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      isWaving = false;
    });
  }

  void startFlower() async {
    setState(() {
      isFlower = true;
    });
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      isFlower = false;
    });
  }

  void startHeart() async {
    setState(() {
      isHeart = true;
    });
    await Future.delayed(const Duration(seconds: 3));
    setState(() {
      isHeart = false;
    });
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
