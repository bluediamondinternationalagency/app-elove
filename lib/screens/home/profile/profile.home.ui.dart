import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/data/cache/palette.dart';
import 'package:r4m/data/repository/repository.service.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-card.dart';
import 'package:r4m/widget/apptexts.dart';
import 'package:r4m/widget/default-profile-pic.dart';

import '../../base.ui.dart';
import 'advance-profile/advance.profile.home.ui.dart';
import 'edits/basic.profule.edit.ui.dart';
import 'profile.home.vm.dart';

class ProfileHomeScreen extends StatelessWidget {
  const ProfileHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileHomeViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text(LocaleData.profile.convertString()),
          centerTitle: true,
          actions: [
            IconButton(onPressed: (){}, icon: const Icon(Iconsax.more))
          ],
        ),
        body: Padding(
          padding: 16.sp.padH,
          child: ListView(
            children: [
              Container(
                height: 250.45.sp,
                width: width(context),
                padding: 24.sp.padA,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    DefaultProfilePic(
                      user: model.userService.user,
                      size: 115.45.sp,
                    ),
                    AppText(
                      "${(model.userService.user.name??'').split(" ").first}, ${model.calculateAge(model.userService.user.basicDetails?.dob == null? DateTime.now(): DateTime.parse(model.userService.user.basicDetails?.dob??""))}",
                      isBold: true,
                      size: 16.sp,
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 1.sp, color: const Color(0xFFE5DEDE)),
                            borderRadius: BorderRadius.circular(40.sp)
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 3.sp),
                          child: AppText(
                            model.userService.user.basicDetails?.religion == null? "": (religionOptions.firstWhere((element) => element['value']== (model.userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
                            size: 10.sp,
                          ),
                        ),
                        10.sp.sbW,
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(width: 1.sp, color: const Color(0xFFE5DEDE)),
                            borderRadius: BorderRadius.circular(40.sp)
                          ),
                          padding: EdgeInsets.symmetric(horizontal: 10.sp, vertical: 3.sp),
                          child: AppText(
                            (model.userService.user.basicDetails?.profession??"").toTitleCase(),
                            size: 10.sp,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppImages.locationRed,
                          height: 16.sp,
                          width: 16.sp,
                        ),
                        10.sp.sbW,
                        AppText(model.userService.user.basicDetails?.state??"", size: 11.sp, isBold: true,)
                      ],
                    )
                  ],
                ),
              ),
              AppText(
                LocaleData.profile.convertString(),
                size: 12.sp,
                weight: FontWeight.w700,
              ),
              30.sp.sbH,
              //ProfileEditScreen
              AppCard(
                padding: 16.sp.padV,
                bordered: true,
                borderWidth: 1.sp,
                color: Colors.transparent,
                borderColor: const Color(0xFFE5DEDE),
                child: Column(
                  children: [
                    Padding(
                      padding: 16.sp.padH,
                      child: InkWell(
                        onTap: model.navigateToBasic,
                        child: SizedBox(
                          height: 59.sp,
                          child: Row(
                            children: [
                              Image.asset(
                                AppImages.basicCard, height: 59.sp, width: 45.45.sp,
                              ),
                              16.sp.sbW,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      LocaleData.basicProfile.convertString(),
                                      size: 13.sp,
                                      isBold: true,
                                    ),
                                    AppText(
                                      LocaleData.addBasicInfo.convertString(),
                                      size: 10.sp,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Stack(
                                            alignment: Alignment.center,
                                            children: [
                                              LayoutBuilder(
                                                builder: (_, constraints){
                                                  double width = constraints.maxWidth;
                                                  return SizedBox(
                                                    height: 14.sp,
                                                    child: Stack(
                                                      alignment: Alignment.centerLeft,
                                                      children: [
                                                        AppCard(
                                                          heights: 14.sp,
                                                          widths: width,
                                                          color: const Color(0xFFF0EBEB),
                                                        ),
                                                        AppCard(
                                                          heights: 14.sp,
                                                          widths: width * ((model.userService.user.basicDetails?.completion??0)/100),
                                                          color: const Color(0xFFB194DD),
                                                        )
                                                      ],
                                                    ),
                                                  );
                                                },
                                              ),
                                              Row(
                                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                                                  14.sp.sbW,
                                                  AppText(
                                                    "${model.userService.user.basicDetails?.completion??0}%",
                                                    color: Colors.white,
                                                    isBold: true,
                                                    size: 10.sp,
                                                  ),
                                                  Image.asset(
                                                    AppImages.basics,
                                                    height: 14.sp,
                                                    width: 14.sp,
                                                  )
                                                ],
                                              )
                                            ],
                                          )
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
                    ),
                    10.sp.sbH,
                  Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
                    10.sp.sbH,
                    Padding(
                      padding: 16.sp.padH,
                      child: InkWell(
                        onTap: model.navigateToAdvance,
                        child: SizedBox(
                          height: 59.sp,
                          child: Row(
                            children: [
                              Image.asset(
                                AppImages.advanced, height: 59.sp, width: 45.45.sp,
                              ),
                              16.sp.sbW,
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    AppText(
                                      LocaleData.advanceProfile.convertString(),
                                      size: 13.sp,
                                      isBold: true,
                                    ),
                                    AppText(
                                      LocaleData.standOutFromTheCrowd.convertString(),
                                      size: 10.sp,
                                    ),
                                    Row(
                                      children: [
                                        Expanded(
                                            child: Stack(
                                              alignment: Alignment.center,
                                              children: [
                                                LayoutBuilder(
                                                  builder: (_, constraints){
                                                    double width = constraints.maxWidth;
                                                    return SizedBox(
                                                      height: 14.sp,
                                                      child: Stack(
                                                        alignment: Alignment.centerLeft,
                                                        children: [
                                                          AppCard(
                                                            heights: 14.sp,
                                                            widths: width,
                                                            color: const Color(0xFFF0EBEB),
                                                          ),
                                                          AppCard(
                                                            heights: 14.sp,
                                                            widths: width * ((model.userService.user.advancedDetails?.completion??0)/100),
                                                            color: const Color(0xFFC1C55C),
                                                          )
                                                        ],
                                                      ),
                                                    );
                                                  },
                                                ),
                                                Row(
                                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                                  crossAxisAlignment: CrossAxisAlignment.center,
                                                  children: [
                                                    14.sp.sbW,
                                                    AppText(
                                                      "${model.userService.user.advancedDetails?.completion??0}%",
                                                      // color: Colors.white,
                                                      isBold: true,
                                                      size: 10.sp,
                                                    ),
                                                    Image.asset(
                                                      AppImages.advances,
                                                      height: 14.sp,
                                                      width: 14.sp,
                                                    )
                                                  ],
                                                )
                                              ],
                                            )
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
                    ),
                    10.sp.sbH,
                    Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
                    10.sp.sbH,
                    Padding(
                      padding: 16.sp.padH,
                      child: Material(
                        color: Colors.transparent,
                        child: InkWell(
                          onTap: model.navigateToEdit,
                          child: Row(
                            children: [
                              Expanded(
                                child: AppText(
                                  LocaleData.editProfile.convertString(),
                                  isBold: true,
                                  size: 13.sp,
                                ),
                              ),
                              SvgPicture.asset(AppImages.arrowForward, height: 10.62.sp, width: 20.sp, color: theme.isDark? Colors.white: null,)
                            ],
                          ),
                        ),
                      ),
                    )
                  ],
                ),
              ),
              20.sp.sbH,
              AppCard(
                color: Colors.black,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(AppImages.verificationBadge, height: 17.85.sp, width: 17.85.sp,),
                        10.sp.sbW,
                        AppText(
                          LocaleData.goPremium.convertString(),
                          color: Colors.white,
                          size: 13.sp,
                          isBold: true,
                        )
                      ],
                    ),
                    10.sp.sbH,
                    AppText(
                      LocaleData.seeTheBenefit.convertString(),
                      color: Colors.white,
                      size: 11.sp,
                      isBold: true,
                    )
                  ],
                ),
              ),
              20.sp.sbH,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    LocaleData.materialTokens.convertString(),
                    size: 12.sp,
                    isBold: true,
                  ),
                  10.sp.sbH,
                  AppText(
                    LocaleData.increaseCharmingAppeal.convertString(),
                    color: const Color(0xFF948181),
                    size: 11.sp,
                    isBold: true,
                  )
                ],
              ),
              20.sp.sbH,
              AppCard(
                padding: 16.sp.padV,
                bordered: true,
                borderWidth: 1.sp,
                color: Colors.transparent,
                borderColor: const Color(0xFFE5DEDE),
                child: Column(
                  children: [
                    SizedBox(
                      height: 168.21.sp,
                      width: width(context),
                      child: ListView.builder(
                        padding: 16.sp.padL,
                        scrollDirection: Axis.horizontal,
                        itemCount: 1,
                        itemBuilder: (_, i){
                          return AppCard(
                            heights: 168.21.sp,
                            widths: 127.72.sp,
                            margin: 16.sp.padR,
                            color: const Color(0xFFF0EBEB),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppImages.addCircle, height: 50.sp, width: 50.sp, color: Colors.black.withOpacity(0.7),),
                                4.sp.sbH,
                                Padding(
                                  padding: 8.sp.padH,
                                  child: AppText(
                                    LocaleData.addNewMaterialPoint.convertString(),
                                    align: TextAlign.center,
                                    color: Colors.black,
                                    size: 11.sp,
                                  ),
                                )
                              ],
                            ),
                          );
                        }
                      ),
                    ),
                    10.sp.sbH,
                    Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
                    10.sp.sbH,
                    Padding(
                      padding: 16.sp.padH,
                      child: Row(
                        children: [
                          Expanded(
                            child: AppText(
                              LocaleData.viewAll.convertString(),
                              isBold: true,
                              size: 13.sp,
                            ),
                          ),
                          SvgPicture.asset(AppImages.arrowForward, height: 10.62.sp, width: 20.sp, color: theme.isDark? Colors.white: null,)
                        ],
                      ),
                    )
                  ],
                ),
              ),
              40.sp.sbH,
            ],
          ),
        ),
      ),
    );
  }
}
