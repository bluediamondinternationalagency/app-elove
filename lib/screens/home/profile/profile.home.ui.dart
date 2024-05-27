import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/apptexts.dart';
import 'package:r4m/widget/default-profile-pic.dart';

import '../../base.ui.dart';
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
                            model.userService.user.basicDetails?.religion == null? "": (model.religionOptions.firstWhere((element) => element['value']== (model.userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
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
              )
            ],
          ),
        ),
      ),
    );
  }
}
