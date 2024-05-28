import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/data/cache/palette.dart';
import 'package:r4m/data/repository/repository.service.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-button.dart';
import 'package:r4m/widget/apptexts.dart';

import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class UploadImagesScreen extends StatelessWidget {
  const UploadImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.imageInit(),
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            (model.userService.user.basicDetails?.uploads?.length??0) > 2? InkWell(
              onTap: model.navigateToProfilePic,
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
          padding:16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.uploadBestPic.convertString(),
                size: 16.sp,
                isBold: true,
              ),
              12.sp.sbH,
              AppText(
                LocaleData.addAtLeastThree.convertString(),
                size: 13.sp,
                isBold: true,
                color: const Color(0xFF776767),
              ),
              30.sp.sbH,
              Expanded(
                child: LayoutBuilder(
                    builder: (context, constraints) {
                      double width = constraints.maxWidth;
                      double height = constraints.maxHeight;
                      return Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Container(
                            width: width,
                            alignment: Alignment.center,
                            child: Stack(
                              children: [
                                // GridView.builder(
                                //     itemCount: (model.userService.user.basicDetails?.uploads?.length??0) + 9,
                                //     controller: model.scrollController,
                                //     gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                //       crossAxisCount: 3,
                                //       crossAxisSpacing: 8.sp,
                                //       mainAxisSpacing: 8.sp,
                                //       childAspectRatio: 1.5,
                                //       mainAxisExtent: (height / 3)-10,
                                //     ),
                                //     itemBuilder: (_,i){
                                //       return ClipRRect(
                                //         borderRadius: BorderRadius.circular(8.sp),
                                //         child: Container(
                                //           decoration: const BoxDecoration(
                                //             color: Color(0xFFF0EBEB)
                                //           ),
                                //           child: Container(
                                //             child: Column(
                                //               crossAxisAlignment: CrossAxisAlignment.center,
                                //               mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                //               children: [
                                //                 SvgPicture.asset(
                                //                   AppImages.brokenImage,
                                //                   height: 35.sp,
                                //                   width: 35.sp,
                                //                 ),
                                //                 AppText(
                                //                   LocaleData.addPhoto.convertString(),
                                //                   isBold: true,
                                //                   size: 13.sp,
                                //                   color: const Color(0xFF594D4D),
                                //                 )
                                //               ],
                                //             ),
                                //           ),
                                //         ),
                                //       );
                                //     }
                                // ),
                                GridView.builder(
                                  itemCount: (model.userService.user.basicDetails?.uploads?.length ?? 0) + (model.imagePaths.length)  + 9,
                                  controller: model.scrollController,
                                  gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                                    crossAxisCount: 3,
                                    crossAxisSpacing: 8.sp,
                                    mainAxisSpacing: 8.sp,
                                    childAspectRatio: 1.5,
                                    mainAxisExtent: (height / 3) - 10,
                                  ),
                                  itemBuilder: (_, i) {
                                    List<String> images = model.userService.user.basicDetails?.uploads ?? [];
                                    int totalLength = (model.userService.user.basicDetails?.uploads?.length ?? 0) + (model.imagePaths.length) + 1;
                                    if (i < images.length + model.imagePaths.length) {
                                      String imageUrl;
                                      bool isNetworkImage;
                                      if (i < images.length) {
                                        imageUrl = images[i];
                                        isNetworkImage = true;
                                      } else {
                                        imageUrl = model.imagePaths[i - images.length];
                                        isNetworkImage = false;
                                      }

                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(8.sp),
                                        child: Container(
                                          decoration: BoxDecoration(
                                            color: const Color(0xFFF0EBEB),
                                            image: DecorationImage(
                                              image: isNetworkImage
                                                  ? CachedNetworkImageProvider(imageUrl)
                                                  : FileImage(File(imageUrl)) as ImageProvider,
                                              fit: BoxFit.cover,
                                            ),
                                          ),
                                          child: Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              onTap: () {
                                                // Handle image tap if needed
                                              },
                                              child: Container(),
                                            ),
                                          ),
                                        ),
                                      );
                                    } else if(i == images.length + model.imagePaths.length) {
                                      // Placeholder for adding a new image
                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(8.sp),
                                        child: Container(
                                          color: primaryColor,
                                          child: Material(
                                            color: Colors.transparent,
                                            child: InkWell(
                                              onTap: model.showCompleteProfile,
                                              child: Center(
                                                child: SvgPicture.asset(
                                                  AppImages.addCircle,
                                                  height: 35.sp,
                                                  width: 35.sp,
                                                ),
                                              ),
                                            ),
                                          ),
                                        ),
                                      );
                                    }else{
                                      return ClipRRect(
                                        borderRadius: BorderRadius.circular(8.sp),
                                        child: Container(
                                          decoration: const BoxDecoration(
                                              color: Color(0xFFF0EBEB)
                                          ),
                                          child: Container(
                                            child: Column(
                                              crossAxisAlignment: CrossAxisAlignment.center,
                                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: [
                                                SvgPicture.asset(
                                                  AppImages.brokenImage,
                                                  height: 35.sp,
                                                  width: 35.sp,
                                                ),
                                                AppText(
                                                  LocaleData.addPhoto.convertString(),
                                                  isBold: true,
                                                  size: 13.sp,
                                                  color: const Color(0xFF594D4D),
                                                )
                                              ],
                                            ),
                                          ),
                                        ),
                                      );
                                    }
                                  },
                                ),
                              ],
                            ),
                          ),
                        ],
                      );
                    }
                )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: false,
                text: LocaleData.continues.convertString(),
                onTap: ((model.userService.user.basicDetails?.uploads?.length??0)+model.imagePaths.length) > 2 ? model.check: null,
              ),
              20.sp.sbH

            ],
          ),
        ),
      ),
    );
  }
}


class AcceptPolicyImage extends StatelessWidget {
  final double height;
  const AcceptPolicyImage({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: 16.sp.padH,
          child: SizedBox(
            height: height - 40.sp,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                SvgPicture.asset(AppImages.gallery, height: 65.sp, width: 65.sp,),
                AppText(
                  LocaleData.uploadGenuinePics.convertString(),
                  color: lighterTextColor,
                ),
                AppButton(
                  isLoading: false,
                  text: LocaleData.okay.convertString(),
                  onTap: ()=> navigationService.goBack(value: true),
                )
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class ImagePickerChoiceScreen extends StatelessWidget {
  final double height;
  const ImagePickerChoiceScreen({super.key, required this.height});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: 0.0.padA,
      children: [
        Padding(
          padding: 16.sp.padH,
          child: SizedBox(
            height: height ,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppButton(
                  isLoading: false,
                  text: LocaleData.photoGallery.convertString(),
                  onTap: ()=> navigationService.goBack(value: 0),
                ),
                5.sp.sbH,
                AppButton(
                  isLoading: false,
                  text: LocaleData.takeAPhoto.convertString(),
                  onTap: ()=> navigationService.goBack(value: 1),
                ),
                5.sp.sbH,
                AppButton(
                  isLoading: false,
                  text: LocaleData.cancel.convertString(),
                  onTap: ()=> navigationService.goBack(),
                  backGroundColor: Colors.white,
                  textColor: primaryColor,
                ),
                5.sp.sbH,
              ],
            ),
          ),
        ),
      ],
    );
  }
}
