import 'dart:io';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:iconsax/iconsax.dart';
import 'package:e_love_lounge/data/services/local/cache.service.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/validator.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/text_field.dart';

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
          title: const Text("Edit Profile"),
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
                      "Religion/Belief",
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
                  hint: "Occupation",
                ),
                16.sp.sbH,
                if(model.userService.user.basicDetails?.profileAudio!=null)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        "Play Profile Audio",
                        color: Theme.of(context).textTheme.bodyMedium?.color,
                        weight: FontWeight.w500,
                      ),
                      5.0.sbH,
                      AppCard(
                        bordered: true,
                        borderWidth: 2.sp,
                        borderColor: Theme.of(context).colorScheme.secondary,
                        child: SoundPlayer(
                          url: model.userService.user.basicDetails?.profileAudio,
                          blackText: true,
                        ),
                      ),
                      16.sp.sbH,
                    ],
              ),
                if(model.audioPath.isNotEmpty)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      "Play Record",
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                      weight: FontWeight.w500,
                    ),
                    5.0.sbH,
                    AppCard(
                      bordered: true,
                      borderWidth: 2.sp,
                      borderColor: Theme.of(context).colorScheme.secondary,
                      child: Row(
                        children: [
                          Expanded(
                            child: SoundPlayer(
                              url: model.audioPath,
                              fromFile: true,
                              blackText: true,
                            ),
                          ),
                          16.sp.sbW,
                          InkWell(
                            onTap: model.uploadAudio,
                            child: Container(
                              padding: 5.sp.padA,
                              margin: 10.sp.padR,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(width: 2.sp, color: primaryColor),
                                shape: BoxShape.circle
                              ),
                              child: Icon(CupertinoIcons.check_mark, size: 20.sp, color: primaryColor,),
                            ),
                          ),
                          InkWell(
                            onTap: model.deletePath,
                            child: Container(
                              padding: 5.sp.padA,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                border: Border.all(width: 2.sp, color: primaryColor),
                                shape: BoxShape.circle,
                                color: primaryColor
                              ),
                              child: Icon(CupertinoIcons.clear_thick, size: 20.sp, color: Colors.white,),
                            ),
                          ),

                        ],
                      ),
                    ),
                    16.sp.sbH,
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    AppText(
                      "Record Audio",
                      color: Theme.of(context).textTheme.bodyMedium?.color,
                      weight: FontWeight.w500,
                    ),
                    5.0.sbH,
                    AudioRecorders(
                      getAudio: model.getAudio
                    ),
                    16.sp.sbH,
                  ],
                ),
                16.sp.sbH,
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

//import 'package:flutter/material.dart';
// import 'package:just_audio/just_audio.dart'; // Make sure to import your audio library
//
// class SoundPlayer extends StatefulWidget {
//   final String? url;
//   final bool? fromFile;
//   final bool? blackText;
//   const SoundPlayer({super.key, this.url, this.fromFile, this.blackText});
//
//   @override
//   State<SoundPlayer> createState() => _SoundPlayerState();
// }
//
// class _SoundPlayerState extends State<SoundPlayer> {
//   final AudioPlayer _audioPlayer = AudioPlayer();
//   Duration _duration = Duration.zero;
//   Duration _position = Duration.zero;
//   bool _isPlaying = false;
//
//   late StreamSubscription<Duration> _durationSubscription;
//   late StreamSubscription<Duration> _positionSubscription;
//   late StreamSubscription<PlayerState> _playerStateSubscription;
//
//   Future<void> _playSound() async {
//     if(widget.fromFile == true){
//       await _audioPlayer.setFilePath(widget.url ?? "");
//     } else {
//       await _audioPlayer.setUrl(widget.url ?? "");
//     }
//     await _audioPlayer.play();
//   }
//
//   Future<void> _stopSound() async {
//     await _audioPlayer.stop();
//   }
//
//   @override
//   void initState() {
//     super.initState();
//     if (widget.url != null) {
//       _durationSubscription = _audioPlayer.durationStream.listen((duration) {
//         if (mounted) {
//           setState(() {
//             _duration = duration ?? Duration.zero;
//           });
//         }
//       });
//       _positionSubscription = _audioPlayer.positionStream.listen((position) {
//         if (mounted) {
//           setState(() {
//             _position = position;
//           });
//         }
//       });
//       _playerStateSubscription = _audioPlayer.playerStateStream.listen((state) {
//         if (mounted) {
//           set