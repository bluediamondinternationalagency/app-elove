import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/validator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-button.dart';
import 'package:r4m/widget/apptexts.dart';
import 'package:r4m/widget/text_field.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../data/cache/palette.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/audio_player.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class ProfileEditScreen extends StatelessWidget {
  const ProfileEditScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.editProfileInit(),
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text("Edit Profile"),
          centerTitle: true,
        ),
        body: Form(
          key: model.formKey,
          child: Padding(
            padding: 16.sp.padA,
            child: ListView(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SizedBox(
                      height: 189.sp,
                      width: 174.sp,
                      child: Stack(
                        children: [
                          Container(
                            height: 174.sp,
                            width: 174.sp,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: primaryColor,
                                image: model.selectedProfilePicture != null? DecorationImage(
                                    image: FileImage(File(model.selectedProfilePicture??""))
                                ): model.userService.user.basicDetails?.profileImage != null ? DecorationImage(
                                    image: CachedNetworkImageProvider(model.userService.user.basicDetails?.profileImage??""),
                                    fit: BoxFit.cover
                                ): null
                            ),
                          ),
                          Align(
                            alignment: Alignment.bottomCenter,
                            child: InkWell(
                              onTap:()=> model.showImageChoices(profilePicture: true, fromEdit: true),
                              child: Container(
                                height: 35.sp,
                                width: 35.sp,
                                decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  color: Theme.of(context).primaryColor,
                                ),
                                child: Icon(Iconsax.camera, color: Colors.white,),
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
                20.sp.sbH,
                const AppText("Bio Info", isBold: true,),
                16.sp.sbH,
                AppTextField(
                  controller: model.fullNameController,
                  validator: fullNameValidator,
                  onChanged: model.onChange,
                  hint: "Name",
                  spacing: 5,
                ),
                16.sp.sbH,
                AppTextField(
                  controller: model.dateOfBirthController,
                  validator: emptyValidator,
                  readOnly: true,
                  spacing: 5,
                  onTap: ()=> model.pickToDateTime(picDate: true, context: context),
                  hint: "Birthday",
                ),
                30.sp.sbH,
                const AppText("Others", isBold: true,),
                16.sp.sbH,
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      "Religion/Believe",
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                      weight: FontWeight.w500,
                    ),
                    5.0.sbH,
                    Container(
                      alignment: Alignment.centerLeft,
                      child: DropdownButtonFormField<Map<String, String>?>(
                        borderRadius: BorderRadius.circular(12),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                        icon: const Icon(Icons.keyboard_arrow_down),
                        value: model.selectedeligion,
                        items: model.religionOptions.map((e) => DropdownMenuItem(
                          value: e,
                          child: Row(
                            children: [
                              Expanded(
                                child: Text(
                                  e['title']??"",
                                  overflow: TextOverflow.ellipsis,
                                  maxLines: 1,
                                  softWrap: false,
                                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                                ),
                              ),
                            ],
                          ),
                        )).toList(),
                        onChanged: model.selectReligion,
                        isExpanded: true,
                        validator: (val){
                          if(model.selectedeligion == null){
                            return "Select Religion";
                          }
                          return null;
                        },
                        decoration: InputDecoration(
                          errorMaxLines: 3,
                          border: InputBorder.none,
                          isDense: true,
                          hintText: "Select Religion",
                          hintStyle: TextStyle(color: Theme.of(context).disabledColor),
                          filled: true,
                          fillColor: Colors.transparent,
                          contentPadding:EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
                          focusedBorder: OutlineInputBorder(
                              borderSide: BorderSide(color:successColor, width: 1.sp),
                              borderRadius: BorderRadius.circular(8)),
                          enabledBorder: OutlineInputBorder(
                              borderSide: BorderSide(width: 0.8, color: textFieldBorderColor),
                              borderRadius: BorderRadius.circular(8)),
                          errorBorder:OutlineInputBorder(
                              borderSide: BorderSide(width: 2, color: errorColor),
                              borderRadius: BorderRadius.circular(8)),
                          errorStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                          focusedErrorBorder:OutlineInputBorder(
                              borderSide: BorderSide(width: 2, color :primaryColor,),
                              borderRadius: BorderRadius.circular(8)),
                          disabledBorder: OutlineInputBorder(
                              borderSide:
                              const BorderSide(color: Colors.transparent, width: 0.8),
                              borderRadius: BorderRadius.circular(8)),
                        ),
                      ),
                    )
                  ],
                ),
                16.sp.sbH,
                AppTextField(
                  controller: model.jobController,
                  validator: emptyValidator,
                  spacing: 5,
                  onChanged: model.onChange,
                  hint: "Job",
                ),
                // 30.sp.sbH,
                // const AppText("Voice Intro", isBold: true,),
                // 16.sp.sbH,
                // model.userService.user.basicDetails?.profileAudio != null? Row(
                //   children: [
                //     Expanded(child: SoundPlayer(url: model.userService.user.basicDetails?.profileAudio, blackText: true,)),
                //   ],
                // ): model.path != null? AppCard(
                //   borderColor: appBorderColor,
                //   borderWidth: 1.sp,
                //   bordered: true,
                //   child: Row(
                //     children: [
                //       Expanded(child: SoundPlayer(url: model.path, fromFile: true, blackText: true,)),
                //     ],
                //   ),
                // ): AppCard(
                //   bordered: true,
                //   borderColor: appBorderColor,
                //   borderWidth: 1.sp,
                //   child: Row(
                //     children: [
                //       InkWell(
                //         onTap: model.timer?.isActive == false? model.stopRecording : model.startRecording,
                //         child: SvgPicture.asset(
                //           model.timer?.isActive == false? AppImages.startRecording: AppImages.isRecording,
                //           height: 30.sp, width: 30.sp,
                //         ),
                //       ),
                //       10.sp.sbW,
                //       Expanded(
                //         child: Stack(
                //           alignment: Alignment.center,
                //           children: [
                //             LayoutBuilder(
                //               builder: (_, constraints) {
                //                 double width = constraints.maxWidth;
                //                 num progress = model.recordDuration - model.remainingSeconds;
                //                 return SizedBox(
                //                   height: 9.sp,
                //                   child: Stack(
                //                     alignment: Alignment.center,
                //                     children: [
                //                       AppCard(
                //                         heights: 2.5.sp,
                //                         widths: width,
                //                         color: const Color(0xFFF0EBEB),
                //                       ),
                //                       AppCard(
                //                         heights: 9.sp,
                //                         widths: width * progress,
                //                         color: const Color(0xFFB194DD),
                //                       ),
                //                     ],
                //                   ),
                //                 );
                //               },
                //             ),
                //           ],
                //         ),
                //       ),
                //       10.sp.sbW,
                //       AppText(
                //         model.timer?.isActive == true? "${model.remainingSeconds} / ${model.recordDuration}" : "",
                //         isBold: true,
                //         color: Colors.black,
                //         size: 10.sp,
                //       ),
                //     ],
                //   ),
                // ),
                30.sp.sbH,
                AppButton(
                  isLoading: model.isLoading,
                  onTap: model.updateProfileEdit,
                  text: "Save",
                ),
                30.sp.sbH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
