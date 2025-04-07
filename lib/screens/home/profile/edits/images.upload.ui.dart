import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../widget/video_widget.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class UploadImagesScreen extends StatelessWidget {
  const UploadImagesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m) => m.imageInit(),
      notDefaultLoading: true,
      builder: (_, model, theme, child) => Scaffold(
        appBar: AppBar(
          actions: [
            InkWell(
              onTap: model.navigateToProfilePic,
              child: Padding(
                padding: 16.sp.padH,
                child: AppText(
                  LocaleData.skip.convertString(),
                  color: primaryColor,
                ),
              ),
            )
            // (model.userService.user.basicDetails?.uploads?.length ?? 0) > 2
            //     ? InkWell(
            //         onTap: model.navigateToProfilePic,
            //         child: Padding(
            //           padding: 16.sp.padH,
            //           child: AppText(
            //             LocaleData.skip.convertString(),
            //             color: primaryColor,
            //           ),
            //         ),
            //       )
            //     : 0.0.sbH
          ],
        ),
        body: Padding(
          padding: 16.sp.padA,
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
              Expanded(child: LayoutBuilder(builder: (context, constraints) {
                double widths = constraints.maxWidth;
                double heights = constraints.maxHeight;
                return Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: widths,
                      alignment: Alignment.center,
                      child: Stack(
                        children: [
                          GridView.builder(
                            itemCount: (model.userService.user.basicDetails
                                        ?.uploads?.length ??
                                    0) +
                                (model.filePath.length) +
                                2,
                            controller: model.scrollController,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: 3,
                              crossAxisSpacing: 8.sp,
                              mainAxisSpacing: 8.sp,
                              childAspectRatio: 1.5,
                              mainAxisExtent: (heights / 3) - 10,
                            ),
                            itemBuilder: (_, i) {
                              List<String> apiMedia = model.userService.user.basicDetails?.uploads ?? [];
                              List<String> localMedia = model.filePath;
                              List<String> allMedia = [...apiMedia, ...localMedia];

                              bool isFromApi(String media){
                                return apiMedia.any((element) => element == media);
                              }

                              bool isFileVideo(String media){
                                return model.isVideoFile(File(media));
                              }

                              bool isNetworkVideo(String media){
                                return media.toLowerCase().endsWith(".mp4") || media.toLowerCase().endsWith(".mov");
                              }

                              // Click to add new media
                              if(i == allMedia.length){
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
                              }
                              else if(i > allMedia.length){
                                return ClipRRect(
                                  borderRadius: BorderRadius.circular(8.sp),
                                  child: Container(
                                    decoration: const BoxDecoration(
                                        color: Color(0xFFF0EBEB)
                                    ),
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
                                );
                              }else if(i < allMedia.length){
                                String mediaUrl = allMedia[i];
                                if(isFromApi(mediaUrl)){
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(8.sp),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0EBEB),
                                        image: !isNetworkVideo(mediaUrl)? DecorationImage(
                                          image: CachedNetworkImageProvider(mediaUrl),
                                          fit: BoxFit.cover,
                                        ): null,
                                      ),
                                      child: Stack(
                                        children: [
                                          if(isNetworkVideo(mediaUrl))
                                            VideoWidget(url: mediaUrl) else 0.0.sbH,
                                          Align(
                                            alignment: Alignment.topRight,
                                              child: GestureDetector(
                                                onTap: () => model.delete(i),
                                                child: Container(
                                                  margin: 5.sp.padA,
                                                  padding: 0.5.sp.padA,
                                                  decoration: const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white),
                                                  child: Icon(
                                                    Icons.cancel_sharp,
                                                    size: 30.sp,
                                                    color: primaryColor,
                                                  ),
                                                ),
                                              ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }else{
                                  return ClipRRect(
                                    borderRadius: BorderRadius.circular(8.sp),
                                    child: Container(
                                      decoration: BoxDecoration(
                                        color: const Color(0xFFF0EBEB),
                                        image: !isFileVideo(mediaUrl)? DecorationImage(
                                          image: FileImage(File(mediaUrl)),
                                          fit: BoxFit.cover,
                                        ): null,
                                      ),
                                      child: Stack(
                                        children: [
                                          if(isNetworkVideo(mediaUrl))
                                            VideoWidget(url: mediaUrl) else 0.0.sbH,
                                          Padding(
                                            padding: 5.sp.padA,
                                            child: Align(
                                              alignment: Alignment.topRight,
                                              child: GestureDetector(
                                                onTap: () => model.deleteFromPath(i - apiMedia.length),
                                                child: Container(
                                                  padding: 0.5.sp.padA,
                                                  decoration: const BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: Colors.white),
                                                  child: Icon(
                                                    Icons.cancel_sharp,
                                                    size: 30.sp,
                                                    color: primaryColor,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          )
                                        ],
                                      ),
                                    ),
                                  );
                                }
                              }
                            },
                          ),
                        ],
                      ),
                    ),
                  ],
                );
              })),
              35.sp.sbH,
              AppButton(
                isLoading: false,
                text: LocaleData.continues.convertString(),
                onTap: ((model.userService.user.basicDetails?.uploads?.length ?? 0) + model.filePath.length) > 2 ?
                model.check : null,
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
                SvgPicture.asset(
                  AppImages.gallery,
                  height: 65.sp,
                  width: 65.sp,
                ),
                AppText(
                  LocaleData.uploadGenuinePics.convertString(),
                  color: lighterTextColor,
                ),
                AppButton(
                  isLoading: false,
                  text: LocaleData.okay.convertString(),
                  onTap: () => navigationService.goBack(value: true),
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
  final bool? profilePicture;
  const ImagePickerChoiceScreen({super.key, required this.height, this.profilePicture});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: 0.0.padA,
      children: [
        Padding(
          padding: 16.sp.padH,
          child: SizedBox(
            height: height,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                AppButton(
                  isLoading: false,
                  text: LocaleData.photoGallery.convertString(),
                  onTap: () => navigationService.goBack(value: 0),
                ),
                if(profilePicture != true)
                Column(
                  children: [
                    5.sp.sbH,
                    AppButton(
                      isLoading: false,
                      text: LocaleData.videoGallery.convertString(),
                      onTap: () => navigationService.goBack(value: 2),
                    ),
                    5.sp.sbH,
                    AppButton(
                      isLoading: false,
                      text: LocaleData.takeAVideo.convertString(),
                      onTap: () => navigationService.goBack(value: 3),
                    ),

                  ],
                ),
                5.sp.sbH,
                AppButton(
                  isLoading: false,
                  text: LocaleData.takeAPhoto.convertString(),
                  onTap: () => navigationService.goBack(value: 1),
                ),
                5.sp.sbH,
                AppButton(
                  isLoading: false,
                  text: LocaleData.cancel.convertString(),
                  onTap: () => navigationService.goBack(),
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
