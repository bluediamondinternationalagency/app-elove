import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/screens/auth/sign_up/signup.vm.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/validator.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';

class EmailSignUpScreen extends StatelessWidget {
  const EmailSignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SignUpViewModel>(
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text(LocaleData.createAnAccount.convertString()),
        ),
        body: Padding(
          padding: 16.sp.padA,
          child: Form(
            key: model.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const AuthProgressIndicator(
                    total: 7, current: 5
                ),
                30.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      AppText(
                        LocaleData.whatsYourEmail.convertString(),
                        size: 16.sp,
                        weight: FontWeight.w700,
                      ),
                      10.sp.sbH,
                      AppText(
                        LocaleData.whatsYourEmailReason.convertString(),
                        size: 13.sp,
                        weight: FontWeight.w400,
                      ),
                      20.sp.sbH,
                      AppTextField(
                        labelText: LocaleData.enterEmail.convertString(),
                        validator: emailValidator,
                        controller: model.emailController,
                        onChanged: model.onChangeEmail,
                        keyboardType: TextInputType.emailAddress,
                      ),
                    ],
                  ),
                ),
                AppButton(
                  isLoading: false,
                  onTap: model.formKey.currentState?.validate() == true? model.checkEmail : null,
                  text: LocaleData.continues.convertString(),
                ),
                16.sp.sbH,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
