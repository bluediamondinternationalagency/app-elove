import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../data/cache/palette.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class ProfilePicUpload extends StatelessWidget {
  const ProfilePicUpload({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.profileImage != null ? InkWell(
              onTap: model.navigateToBirthday,
              child: Padding(
                padding: 16.sp.padH,
                child: AppText(
                  LocaleData.skip.convertString(), color: primaryColor,
                ),
              ),
            ): 0.0.sbH
          ],
        ),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.uploadYourProfileImage.convertString(),
                size: 16.sp,
                isBold: true,
              ),
              12.sp.sbH,
              AppText(
                LocaleData.selectAPhoto.convertString(),
                size: 13.sp,
                isBold: true,
                color: const Color(0xFF776767),
              ),
              30.sp.sbH,
              Expanded(
                child: Center(
                  child: Material(
                    color: Colors.transparent,
                    child: InkWell(
                      borderRadius: BorderRadius.circular(174.sp/2),
                      onTap:()=> model.showImageChoices(profilePicture: true),
                      child: Container(
                        height: 174.sp,
                        width: 174.sp,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: disablePrimaryColor, width: 6.sp),
                          color: primaryColor,
                          image: model.selectedProfilePicture != null? DecorationImage(
                            image: FileImage(File(model.selectedProfilePicture??""))
                          ): model.userService.user.basicDetails?.profileImage != null ? DecorationImage(
                            image: CachedNetworkImageProvider(model.userService.user.basicDetails?.profileImage??""),
                            fit: BoxFit.cover
                          ): null
                        ),
                        child: SvgPicture.asset(
                          AppImages.addCircle,
                          height: 45.sp,
                          width: 45.sp,
                          color: model.userService.user.basicDetails?.profileImage != null ? primaryColor: null,
                        ),
                      ),
                    ),
                  ),
                )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.selectedProfilePicture == null? null: ()=> model.uploadSingleImage(image: model.selectedProfilePicture??""),
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
