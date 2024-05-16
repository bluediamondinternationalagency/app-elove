import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:iconsax/iconsax.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/widget_extensions.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../widget/app-button.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'signup.vm.dart';

class ConfirmPinScreen extends StatelessWidget {
  const ConfirmPinScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SignUpViewModel>(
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
                        LocaleData.confirmPin.convertString(),
                        size: 25.sp,
                        weight: FontWeight.w700,
                      ),
                      10.sp.sbH,
                      AppText(
                        LocaleData.enterPinAgain.convertString(),
                        size: 13.sp,
                        weight: FontWeight.w400,
                      ),
                      30.sp.sbH,
                      PinCodeTextField(
                        length: 4,
                        pastedTextStyle: TextStyle(fontSize: 15.sp, color: primaryColor),
                        textStyle:  Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 25),
                        mainAxisAlignment: MainAxisAlignment.start,
                        obscureText: model.obscure,
                        readOnly: false,
                        autoFocus: true,
                        animationType: AnimationType.fade,
                        keyboardType: TextInputType.number,
                        pinTheme: PinTheme(
                          shape: PinCodeFieldShape.box,
                          borderRadius: BorderRadius.circular(5),
                          fieldHeight: (width(context)-80)/6,
                          fieldWidth: (width(context)-80)/6,
                          inactiveFillColor: Colors.transparent,
                          fieldOuterPadding: 10.0.padR,
                          inactiveColor: Theme.of(context).disabledColor.withOpacity(0.3),
                          selectedFillColor: Colors.transparent,
                          selectedColor: successColor,
                          activeColor: Colors.black,
                          activeFillColor: Colors.transparent,
                        ),
                        animationDuration: const Duration(milliseconds: 300),
                        backgroundColor: Colors.transparent,
                        textInputAction: TextInputAction.next,
                        inputFormatters: <TextInputFormatter>[
                          FilteringTextInputFormatter.digitsOnly,
                        ],
                        controller: model.pinController,
                        enableActiveFill: true,
                        validator: (val){
                          if(model.pinController.text.trim().isEmpty){
                            return "";
                          }else if(model.pinController.text.trim().length!=4){
                            return  "";
                          }else if(model.pinController.text.trim() != model.appCache.authModel.pin){
                            return  "Pin mismatch try again with pin from previous screen";
                          }
                        },
                        onChanged: model.onChange,
                        appContext: context,
                      ),
                      20.sp.sbH,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        children: [
                          InkWell(
                            onTap: model.changeObscure,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.start,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Icon(model.obscure
                                ? Iconsax.eye_slash
                                    : Iconsax.eye, size: 25.sp,
                                  color: Theme.of(context).hintColor,
                                ),
                                3.sp.sbW,
                                AppText(
                                  LocaleData.showOrHide.convertString(),
                                  color: Theme.of(context).hintColor,
                                  weight: FontWeight.w500,
                                )
                              ],
                            ),
                          )
                        ],
                      )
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
