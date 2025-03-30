import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/screens/auth/sign_up/signup.vm.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../data/cache/palette.dart';
import '../../../utils/validator.dart';
import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';
import 'forgot.password.vm.dart';

class OtpForgotScreen extends StatelessWidget {
  final String emailOrPhone;
  const OtpForgotScreen({super.key, required this.emailOrPhone});

  @override
  Widget build(BuildContext context) {
    return BaseView<ForgotPasswordViewModel>(
      onModelReady: (m)=> m.startTimer(),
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
                AppText(
                  LocaleData.enterCodeToReset.convertString(),
                  size: 16.sp,
                  weight: FontWeight.w700,
                ),
                20.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      AppTextField(
                        labelText: LocaleData.enterVerificationCode.convertString(),
                        validator: emptyValidator,
                        controller: model.otpController,
                        inputFormatters: [
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        onChanged: model.onChange,
                        underline: true,
                      ),
                      20.sp.sbH,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          AppText(
                            "${LocaleData.codeSentTo.convertString()} $emailOrPhone",
                            size: 13.sp,
                            weight: FontWeight.w500,
                            color: const Color(0xFF776767),
                          ),
                          20.sp.sbW,
                          InkWell(
                            onTap: model.timer?.isActive==true ? null: (()=> model.appCache.forgotEmailType == "PHONE"? model.resendOtp(emailOrPhone) : model.resendOtpEmail(emailOrPhone)),
                            child: AppText(
                              model.timer?.isActive==true? model.formatTime(model.secondsRemaining) :LocaleData.resendCode.convertString(),
                              size: 13.sp,
                              weight: FontWeight.w700,
                              color: Colors.deepOrange,
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                AppButton(
                  isLoading: false,
                  onTap: model.formKey.currentState?.validate() == true? ()=> model.verifyForgotPassword(emailOrPhone, !(model.appCache.forgotEmailType == "PHONE")): null,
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
