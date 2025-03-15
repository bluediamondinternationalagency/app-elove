import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/screens/auth/sign_up/signup.vm.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';

class PhoneSignUpScreen extends StatelessWidget {
  const PhoneSignUpScreen({super.key});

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
                    total: 7, current: 3
                ),
                30.sp.sbH,
                AppText(
                  LocaleData.enterPhoneNumber.convertString(),
                  size: 16.sp,
                  weight: FontWeight.w500,
                ),
                20.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      CustomPhoneNumberInput(
                        controller: model.phoneController,
                        onInputChanged: (val){
                          model.getCountryCode(val.dialCode);
                          model.onChange(val.phoneNumber);
                        },
                        validator: (val){
                          String value = transformPhoneNumber(model.phoneController.text.trim().trimSpaces()??"");
                          if(value.length != 10){
                            return "Invalid Phone Number";
                          }
                          return null;
                        },
                      ),
                      30.sp.sbH,
                      RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: LocaleData.weWillSend.convertString(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp, fontWeight: FontWeight.w700, color: const Color(0xFF776767)),
                            ),
                            TextSpan(
                              text: LocaleData.learnWhatHappens.convertString(),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 13.sp, fontWeight: FontWeight.w400, decoration: TextDecoration.underline, color: const Color(0xFF776767)),
                            ),
                          ],
                        ),
                        textAlign: TextAlign.start,
                      )
                    ],
                  ),
                ),
                AppButton(
                  isLoading: false,
                  onTap: model.isNotAvailable? model.requestOtp: null,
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
