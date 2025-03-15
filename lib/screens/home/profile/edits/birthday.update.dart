import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class BirthdayUpdate extends StatelessWidget {
  const BirthdayUpdate({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.dob != null ? InkWell(
              onTap: model.goToWhatAreYouLookingFor,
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
                LocaleData.whenIsYourBirthday.convertString(),
                size: 16.sp,
                isBold: true,
              ),
              60.sp.sbH,
              Expanded(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      SizedBox(
                        height: 300.sp,
                        child: CupertinoDatePicker(
                          mode: CupertinoDatePickerMode.date,
                          onDateTimeChanged: model.changeDateOfBirth,
                          minimumYear: 1900,
                          maximumDate: DateTime.now().subtract(const Duration(days: 6559)),
                          initialDateTime: model.userService.user.basicDetails?.dob != null ? DateTime.parse(model.userService.user.basicDetails?.dob??""): DateTime.now().subtract(const Duration(days: 6570)),
                          backgroundColor: Colors.white,
                        ),
                      ),
                    ],
                  )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.dob == null? null: model.submitDOB,
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
