import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/validator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/text_field.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../widget/app-button.dart';
import '../../../widget/app-card.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/auth-progress-indicator.dart';
import '../../base.ui.dart';
import 'signup.vm.dart';

class CreatePinScreen extends StatelessWidget {
  const CreatePinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SignUpViewModel>(
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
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
                    total: 7, current: 7
                ),
                30.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      AppText(
                        LocaleData.setLoginPassword.convertString(),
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
                  onTap: model.formKey.currentState?.validate()==true? model.submit: null,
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

class ValidationDetailView extends StatelessWidget {
  final bool value;
  final String text;
  const ValidationDetailView({
    super.key, required this.value, required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: 8.sp.padB,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            height: 16.sp,
            width: 16.sp,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.sp),
              border: value? null: Border.all(color: const Color(0xFF9D9AA4), width: 1.sp),
              color: value? const Color(0xFF498200): Colors.transparent
            ),
            child: value? Icon(Icons.check, size: 8.sp, color: Colors.white,): null
          ),
          16.sp.sbW,
          Expanded(
            child: AppText(
              text,
              color: const Color(0xFF4C4A53),
            ),
          )
        ],
      ),
    );
  }
}
