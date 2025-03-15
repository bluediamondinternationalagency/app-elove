import 'package:flutter/cupertino.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../utils/validator.dart';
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
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText(
                            LocaleData.loginToContinue.convertString(),
                            size: 16.sp,
                            weight: FontWeight.w700,
                          ),
                          InkWell(
                            onTap: model.changeLoginType,
                            child: Padding(
                              padding: 9.sp.padV,
                              child: AppText(
                                model.useEmail? "Use Phone" : "Use Email",
                                size: 13.sp,
                                color: primaryColor,
                                weight: FontWeight.w700,
                              ),
                            ),
                          ),
                        ],
                      ),
                      20.sp.sbH,
                      model.useEmail? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          AppTextField(
                            labelText: LocaleData.enterEmail.convertString(),
                            validator: emailValidator,
                            controller: model.emailController,
                            onChanged: model.onChanged,
                            keyboardType: TextInputType.emailAddress,
                          ),
                          30.sp.sbH,
                          AppTextField(
                            controller: model.passwordController,
                            isPassword: true,
                            onChanged: model.onChanged,
                            maxLines: 1,
                            labelText: LocaleData.enterPassword.convertString(),
                            validator: passwordValidator,
                          )
                        ],
                      ):
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          const AppText("Phone Number"),
                          8.sp.sbH,
                          CustomPhoneNumberInput(
                            controller: model.phoneController,
                            onInputChanged: (val){
                              model.getCountryCode(val.dialCode);
                              model.onPhoneChange(val.phoneNumber);
                            },
                            validator: (val){
                              String value = transformPhoneNumber(model.phoneController.text.trim().trimSpaces()??"");
                              if(value.length != 10){
                                return "Invalid Phone Number";
                              }
                              return null;
                            },
                          ),
                          20.sp.sbH,
                          const AppText("Pin"),
                          8.sp.sbH,
                          Row(
                            children: [
                              Expanded(
                                child: PinCodeTextField(
                                  length: 4,
                                  pastedTextStyle: TextStyle(fontSize: 15.sp, color: primaryColor),
                                  textStyle:  Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 25),
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  obscureText: model.obscure,
                                  readOnly: false,
                                  autoFocus: false,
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
                                    activeColor: primaryColor,
                                    activeFillColor: secondaryColor.withOpacity(0.1),
                                  ),
                                  animationDuration: const Duration(milliseconds: 300),
                                  backgroundColor: Colors.transparent,
                                  textInputAction: TextInputAction.next,
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.digitsOnly,
                                  ],
                                  // controller: model.pinController,
                                  enableActiveFill: true,
                                  validator: (val){
                                    if(model.pin.isEmpty){
                                      return "";
                                    }else if(model.pin.length!=4){
                                      return  "";
                                    }
                                    return null;
                                  },
                                  onChanged: model.onPinChange,
                                  appContext: context,
                                ),
                              ),
                              25.sp.sbW,
                              InkWell(
                                onTap: model.changeObscure,
                                child: Padding(
                                  padding: 8.sp.padV,
                                  child: Icon(
                                    Icons.visibility_outlined,
                                    size: 26.sp,
                                    color: secondaryColor.withOpacity(0.5),
                                  ),
                                ),
                              )
                            ],
                          ),
                        ]
                      ),
                      50.sp.sbH,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          InkWell(
                            onTap: model.navigateToForgot,
                            child: AppText(
                              LocaleData.forgotPassword.convertString(),
                              color: orange,
                              weight: FontWeight.w600,
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                ),
                AppButton(
                  isLoading: model.isLoading,
                  onTap:
                    model.useEmail && model.formKey.currentState?.validate()==true? model.login :
                    !model.useEmail && model.validPhone && model.pin.length==4? model.pinLogin:
                    null,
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
                            ..onTap =model.navigateToSignUp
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
