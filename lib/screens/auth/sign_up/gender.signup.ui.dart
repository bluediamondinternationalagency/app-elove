import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';

import '../../../localization/locales.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';
import 'signup.vm.dart';

class GenderSignUpScreen extends StatelessWidget {
  const GenderSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SignUpViewModel>(
        builder: (_, model, them, child)=> Scaffold(
          appBar: AppBar(
            title: Text(LocaleData.createAnAccount.convertString()),
          ),
          body: Form(
            key: model.formKey,
            child: Padding(
              padding: 16.sp.padA,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const AuthProgressIndicator(
                      total: 7, current: 2
                  ),
                  30.sp.sbH,
                  AppText(
                    LocaleData.iAm.convertString(),
                    size: 16.sp,
                    weight: FontWeight.w500,
                  ),
                  16.sp.sbH,
                  Expanded(
                    child: ListView.builder(
                      itemCount: model.gender.length,
                      itemBuilder: (_, i) {
                        return AppCard(
                          onTap: ()=> model.changeGender(model.gender[i]),
                          margin: 4.sp.padV,
                          color: model.selectedGender == model.gender[i]? primaryColor: disablePrimaryColor,
                          child: AppText(
                            model.gender[i].toTitleCase(),
                            color: model.selectedGender == model.gender[i]? Colors.white: Colors.black87,
                            align: TextAlign.center,
                            weight: FontWeight.w700,
                          ),
                        );
                      }
                    ),
                  ),
                  model.selectedGender == null? 0.0.sbH: AppButton(
                    isLoading: model.isLoading,
                    onTap: model.formKey.currentState?.validate()==true? model.navigateToEnterPhone : null,
                    text: LocaleData.continues.convertString(),
                  ),
                  16.sp.sbH,
                ],
              ),
            ),
          ),
        )
    );
  }
}
