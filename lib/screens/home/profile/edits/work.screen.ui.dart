import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/validator.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class WorkSituationScreen extends StatelessWidget {
  const WorkSituationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m) => m.workInit(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.profession != null ? InkWell(
              onTap: model.navigateToTakeLocation,
              child: Padding(
                padding: 16.sp.padH,
                child: AppText(
                  LocaleData.skip.convertString(), color: primaryColor,
                ),
              ),
            ): 0.0.sbH
          ],
        ),
        body: Form(
          key: model.formKey,
          child: Padding(
            padding: 16.sp.padA,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  LocaleData.whatDoYouDoForWork.convertString(),
                  size: 16.sp,
                  weight: FontWeight.w600,
                ),
                30.sp.sbH,
                Expanded(
                  child: Column(
                    children: [
                      AppTextField(
                        controller: model.workTypeController,
                        labelText: LocaleData.jobTitle.convertString(),
                        onChanged: model.onWorkChange,
                        validator: emptyValidator,
                      )
                    ],
                  )
                ),
                35.sp.sbH,
                AppButton(
                  isLoading: model.isLoading,
                  text: LocaleData.continues.convertString(),
                  onTap: model.formKey.currentState?.validate() != true? null: model.submitWork,
                ),
                20.sp.sbH
              ],
            ),
          ),
        ),
      ),
    );
  }
}
