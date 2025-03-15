import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/validator.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';

import '../../../localization/locales.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../../widget/text_field.dart';
import '../../base.ui.dart';
import 'signup.vm.dart';

class NameSignUpScreen extends StatelessWidget {
  const NameSignUpScreen({super.key});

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
              children: [
                const AuthProgressIndicator(
                  total: 7, current: 1
                ),
                30.sp.sbH,
                Expanded(
                  child: ListView(
                    padding: 0.sp.padA,
                    children: [
                      AppText(
                        LocaleData.whatsYourName.convertString(),
                        size: 16.sp,
                        weight: FontWeight.w500,
                      ),
                      16.sp.sbH,
                      AppTextField(
                        labelText: LocaleData.firstName.convertString(),
                        validator: emptyValidator,
                        controller: model.firstNameController,
                        onChanged: model.onChange
                      ),
                      16.sp.sbH,
                      AppTextField(
                        labelText: LocaleData.lastName.convertString(),
                        validator: emptyValidator,
                        controller: model.lastNameController,
                        onChanged: model.onChange,
                      ),
                    ],
                  ),
                ),
                AppButton(
                  isLoading: model.isLoading,
                  onTap: model.formKey.currentState?.validate()==true? model.navigateToGender : null,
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
