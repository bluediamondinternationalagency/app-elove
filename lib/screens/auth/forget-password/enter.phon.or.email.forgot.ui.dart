import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../localization/locales.dart';
import '../../../utils/validator.dart';
import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/text_field.dart';
import '../../base.ui.dart';
import 'forgot.password.vm.dart';

class PhoneEmailScreen extends StatelessWidget {
  const PhoneEmailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ForgotPasswordViewModel>(
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Form(
          key: model.formKey,
          child: Padding(
            padding: 16.sp.padA,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                AppText(
                  model.appCache.forgotEmailType == "PHONE"?
                  LocaleData.enterPhoneNumber.convertString(): LocaleData.enterEmail.convertString(),
                  size: 16.sp,
                  weight: FontWeight.w700,
                ),
                16.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      model.appCache.forgotEmailType == "PHONE"?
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
                      ):
                      AppTextField(
                        labelText: LocaleData.enterEmail.convertString(),
                        validator: emailValidator,
                        controller: model.emailController,
                        onChanged: model.onChangeEmail,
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
                10.sp.sbH,
                AppButton(
                  isLoading: false,
                  onTap: model.appCache.forgotEmailType == "PHONE"? (model.phoneNumber.length == 10? model.requestOtp: null) : (model.formKey.currentState?.validate() == true? model.requestOtpEmail : null),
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
