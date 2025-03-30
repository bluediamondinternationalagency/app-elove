import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/validator.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../widget/app-button.dart';
import '../../../widget/app-card.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';
import '../sign_up/create.pin.signup.ui.dart';
import 'forgot.password.vm.dart';

class CreatePasswordScreen extends StatelessWidget {
  final String emailOrPhone;
  const CreatePasswordScreen({super.key, required this.emailOrPhone});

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
              children: [
                Expanded(
                  child: ListView(
                    children: [
                      AppText(
                        LocaleData.resetLoginPassword.convertString(),
                        size: 16.sp,
                        weight: FontWeight.w700,
                      ),
                      30.sp.sbH,
                      AppTextField(
                        controller: model.pinController,
                        isPassword: true,
                        onChanged: model.onChange,
                        maxLines: 1,
                        labelText: LocaleData.enterPassword.convertString(),
                        validator: passwordValidator,
                        showValidation: false,
                      ),
                      20.sp.sbH,
                      AppTextField(
                        controller: model.confirmPinController,
                        isPassword: true,
                        onChanged: model.onChange,
                        maxLines: 1,
                        labelText: LocaleData.confirmPassword.convertString(),
                        validator: (val){
                          if(model.pinController.text.trim() != model.confirmPinController.text.trim()){
                            return LocaleData.confirmPasswordSamePassword.convertString();
                          }
                          return null;
                        },
                        showValidation: false,
                      ),
                      30.sp.sbH,
                      Row(
                        children: [
                          Expanded(
                            child: LayoutBuilder(
                              builder: (_, constraints){
                                double width = constraints.maxWidth;
                                return SizedBox(
                                  height: 6,
                                  child: Stack(
                                    alignment: Alignment.centerLeft,
                                    children: [
                                      AppCard(
                                        heights: 8,
                                        widths: width,
                                        color: const Color(0xFFEDECEF),
                                      ),
                                      AppCard(
                                        heights: 8,
                                        widths: width * model.calculateValidationRatio(),
                                        color: model.calculateValidationRatio()< (1/2)? primaryColor: model.calculateValidationRatio() < 1? const Color(0xFFFAAE16): const Color(0xFF498200),
                                      )
                                    ],
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                      30.sp.sbH,
                      ValidationDetailView(
                        value: model.has8Character,
                        text: LocaleData.password8.convertString(),
                      ),
                      ValidationDetailView(
                        value: model.hasNumber,
                        text: LocaleData.passwordNumber.convertString(),
                      ),
                      ValidationDetailView(
                        value: model.hasSymbol,
                        text: LocaleData.passwordSign.convertString(),
                      ),
                      ValidationDetailView(
                        value: model.hasCapitalLetter,
                        text: LocaleData.passwordCapital.convertString(),
                      ),
                      ValidationDetailView(
                        value: model.hasSmallLetter,
                        text: LocaleData.passwordSmall.convertString(),
                      ),
                      ValidationDetailView(
                        value: model.sameAsPassword,
                        text: LocaleData.confirmPasswordSamePassword.convertString(),
                      ),

                    ],
                  ),
                ),
                AppButton(
                  isLoading: false,
                  onTap: model.formKey.currentState?.validate()==true? ()=> model.submit(emailOrPhone, !(model.appCache.forgotEmailType == "PHONE")): null,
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

