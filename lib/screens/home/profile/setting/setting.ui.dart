import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../utils/app_logger.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/svg_builder.dart';
import '../../../base.ui.dart';
import 'setting.vm.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SettingsViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          centerTitle: true,
          title: Text(LocaleData.setting.convertString()),
          actions: [
            PopupMenuButton<String>(
              child: Container(
                margin: 16.sp.padH,
                height: 40.sp,
                width: 40.sp,
                decoration: const ShapeDecoration(
                  shape: OvalBorder(),
                  color: Color(0xFFDD3535)
                ),
                alignment: Alignment.center,
                child: const Icon(Iconsax.more, color: Colors.white,),
              ),
              onSelected: (value) {
                // Handle selected option
                LoggerForApp.debug('Selected: $value');

                if(value=="delete"){
                  // model.popDeletePost(context, post?.sId??"");
                }
              },
              itemBuilder: (BuildContext context) {
                return [
                  const PopupMenuItem<String>(
                    value: 'delete',
                    child: AppText("Delete", color: Colors.red, size: 16,),
                  ),
                ];
              },
            )
          ],
        ),
        body: ListView(
          padding: EdgeInsets.only(top: 16.sp, left: 16.sp, right: 16.sp),
          children: [
            20.sp.sbH,
            AppText(
              LocaleData.account.convertString(),
              size: 12.sp,
              weight: FontWeight.w700,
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
                  Padding(
                    padding: 16.sp.padH,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: (){},
                        child: Column(
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.start,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              buildSvgPicture(image: AppImages.verificationAccount, size: 16.sp),
                                              5.sp.sbW
                                            ],
                                          ),
                                          AppText(LocaleData.yourAccountIsVerified.convertString(), weight: FontWeight.w700, size: 13.sp,)
                                        ],
                                      ),
                                      3.sp.sbH,
                                      AppText(LocaleData.phoneAndEmailVerify.convertString(), size: 11.sp, color: const Color(0xFF776767),)
                                    ],
                                  ),
                                ),
                                // 10.sp.sbW,
                                // Icon(Icons.arrow_forward_ios, size: 16.sp,)
                              ],
                            ),
                            8.sp.sbH
                          ],
                        ),
                      ),
                    ),
                  ),
                  4.sp.sbH,
                  Divider(color: Theme.of(context).dividerColor,),
                  4.sp.sbH,
                  Padding(
                    padding: 16.sp.padH,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: (){},
                        child: Column(
                          children: [
                            5.sp.sbH,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(LocaleData.setting.convertString(), weight: FontWeight.w700, size: 13.sp,)
                                        ],
                                      ),
                                      8.sp.sbH,
                                      AppText(LocaleData.privacyAndNotification.convertString(), size: 11.sp, color: const Color(0xFF776767),)
                                    ],
                                  ),
                                ),
                                10.sp.sbW,
                                Icon(Icons.arrow_forward_ios, size: 16.sp,)
                              ],
                            ),
                            8.sp.sbH
                          ],
                        ),
                      ),
                    ),
                  ),
                  4.sp.sbH,
                  Divider(color: Theme.of(context).dividerColor,),
                  // 4.sp.sbH,
                  // Padding(
                  //   padding: 16.sp.padH,
                  //   child: Material(
                  //     color: Colors.transparent,
                  //     child: InkWell(
                  //       // onTap: model.goToVerification,
                  //       child: Column(
                  //         children: [
                  //           5.sp.sbH,
                  //           Row(
                  //             crossAxisAlignment: CrossAxisAlignment.center,
                  //             children: [
                  //               Expanded(
                  //                 child: Column(
                  //                   crossAxisAlignment: CrossAxisAlignment.start,
                  //                   children: [
                  //                     Row(
                  //                       children: [
                  //                         AppText("Dark Theme", weight: FontWeight.w700,)
                  //                       ],
                  //                     ),
                  //                     3.sp.sbH,
                  //                     AppText("Manage application theme", size: 12.sp, color: const Color(0xFF776767),)
                  //                   ],
                  //                 ),
                  //               ),
                  //               10.sp.sbW,
                  //               CupertinoSwitch(
                  //                 activeColor: theme.isDark? primaryColor: Theme.of(context).disabledColor,
                  //                 thumbColor: Theme.of(context).primaryColor,
                  //                 value: theme.isDark,
                  //                 onChanged: (val)=> theme.changeTheme(),
                  //               )
                  //             ],
                  //           ),
                  //           8.sp.sbH
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  // ),
                  // 4.sp.sbH,
                  // Divider(color: Theme.of(context).dividerColor,),
                  4.sp.sbH,
                  Padding(
                    padding: 16.sp.padH,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: model.navigateToProfile,
                        child: Column(
                          children: [
                            5.sp.sbH,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(LocaleData.editProfileInfo.convertString(), weight: FontWeight.w700, size: 13.sp,)
                                        ],
                                      ),
                                      8.sp.sbH,
                                      AppText(LocaleData.photoBioInfo.convertString(), size: 11.sp, color: const Color(0xFF776767),)
                                    ],
                                  ),
                                ),
                                10.sp.sbW,
                                Icon(Icons.arrow_forward_ios, size: 16.sp,)
                              ],
                            ),
                            8.sp.sbH
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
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
                  Padding(
                    padding: 16.sp.padH,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: (){},
                        child: Column(
                          children: [
                            5.sp.sbH,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(LocaleData.helpAndSupport.convertString(), weight: FontWeight.w700, size: 13.sp,)
                                        ],
                                      ),
                                      8.sp.sbH,
                                      AppText(LocaleData.faqHelpDesk.convertString(), size: 11.sp, color: const Color(0xFF776767),)
                                    ],
                                  ),
                                ),
                                10.sp.sbW,
                                Icon(Icons.arrow_forward_ios, size: 16.sp,)
                              ],
                            ),
                            8.sp.sbH
                          ],
                        ),
                      ),
                    ),
                  ),
                  4.sp.sbH,
                  Divider(color: Theme.of(context).dividerColor,),
                  4.sp.sbH,
                  Padding(
                    padding: 16.sp.padH,
                    child: Material(
                      color: Colors.transparent,
                      child: InkWell(
                        onTap: model.showLogout,
                        child: Column(
                          children: [
                            5.sp.sbH,
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Row(
                                        children: [
                                          AppText(LocaleData.logOut.convertString(), weight: FontWeight.w700, size: 13.sp,)
                                        ],
                                      ),
                                      8.sp.sbH,
                                      AppText(LocaleData.signOutOfAccount.convertString(), size: 11.sp, color: const Color(0xFF776767),)
                                    ],
                                  ),
                                ),
                                10.sp.sbW,
                                buildSvgPicture(image: AppImages.logOut, size: 14.sp)
                              ],
                            ),
                            8.sp.sbH
                          ],
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            20.sp.sbH,
            Image.asset(
              AppImages.becomePremium, width: width(context),
              fit: BoxFit.fitWidth,
            ),
            40.sp.sbH,

          ],
        ),
      ),
    );
  }
}
