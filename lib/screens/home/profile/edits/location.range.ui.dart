import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/validator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/text_field.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class LocationRangeScreen extends StatelessWidget {
  const LocationRangeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.mapInit(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.whoWouldYouLikeToSee.convertString(),
                size: 16.sp,
                weight: FontWeight.w600,
              ),
              30.sp.sbH,
              Expanded(
                  child: Column(
                    children: [

                    ],
                  )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.formKey.currentState?.validate() != true? null: (){},
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
