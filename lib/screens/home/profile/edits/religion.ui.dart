import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../../data/cache/palette.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class ReligionScreen extends StatelessWidget {
  const ReligionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.religionInit(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.religion != null ? InkWell(
              onTap: model.navigateToState,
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
                LocaleData.whatsYouReligiousBelief.convertString(),
                size: 16.sp,
                weight: FontWeight.w600,
              ),
              30.sp.sbH,
              Expanded(
                  child: ListView.builder(
                      padding: 0.0.padA,
                      itemCount: model.religionOptions.length,
                      itemBuilder: (_, i) {
                        return AppCard(
                          onTap: ()=> model.selectReligion(model.religionOptions[i]),
                          margin: 4.sp.padV,
                          borderColor: const Color(0xFFCCBCBC),
                          borderWidth: 0.5.sp,
                          bordered: model.religion == model.religionOptions[i]['value']? null: true,
                          color: model.religion == model.religionOptions[i]['value']? primaryColor: const Color(0xFFF0EBEB),
                          child: AppText(
                            model.religionOptions[i]['title']??"",
                            color: model.religion == model.religionOptions[i]['value']? Colors.white: Colors.black87,
                            align: TextAlign.center,
                            weight: FontWeight.w600,
                          ),
                        );
                      }
                  )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.religion == null? null:model.submitReligion,
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
