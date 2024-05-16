import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/text_field.dart';
import '../../base.ui.dart';
import 'login.vm.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<LoginViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Form(
          key: model.formKey,
          child: Padding(
            padding: 16.sp.padA,
            child: Column(
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      AppText(
                        LocaleData.loginToContinue.convertString(),
                        size: 25.sp,
                        weight: FontWeight.w500,
                      ),
                      20.sp.sbH,
                      CustomPhoneNumberInput(
                        controller: model.phoneController,
                        onInputChanged: (val)=>model.onChange(val.phoneNumber),
                        validator: (val){
                          String value = val??"";
                          if(value.length != 14){
                            return "Invalid Phone Number";
                          }
                        },
                      ),
                    ],
                  ),
                ),
                AppButton(
                  isLoading: model.isLoading,
                  onTap: model.phoneNumber.length == 14? model.goToPin : null,
                  text: LocaleData.continues.convertString(),
                ),
                16.sp.sbH,
                RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: LocaleData.newUser.convertString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp),
                      ),
                      TextSpan(
                        text: LocaleData.createAccount.convertString(),
                        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          fontSize: 13.sp,
                          fontWeight: FontWeight.w400,
                          color: orange
                        ),
                          recognizer: TapGestureRecognizer()
                            ..onTap =(){}
                      ),
                    ],
                  ),
                  textAlign: TextAlign.center,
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
