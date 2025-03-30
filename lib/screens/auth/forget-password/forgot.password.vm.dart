import 'dart:async';

import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:e_love_lounge/screens/auth/auth_selector/auth.selector.ui.dart';
import 'package:e_love_lounge/screens/auth/login/login.ui.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';

import '../../../localization/locales.dart';
import '../../../utils/snack_message.dart';
import '../../base.vm.dart';
import 'create.password.forgot.ui.dart';
import 'enter.phon.or.email.forgot.ui.dart';
import 'otp.forgot.ui.dart';

class ForgotPasswordViewModel extends BaseViewModel {
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var otpController = TextEditingController();
  var pinController = TextEditingController();
  var confirmPinController = TextEditingController();

  bool hasNumber = false;
  bool has8Character = false;
  bool hasSymbol = false;
  bool hasSmallLetter = false;
  bool hasCapitalLetter = false;
  bool sameAsPassword = false;

  String? selectedForgotType;
  String phoneNumber = "";

  changeGender(String val)async{
    if(LocaleData.phoneNumber.convertString() ==val){
      appCache.forgotEmailType = "PHONE";
    }else{
      appCache.forgotEmailType = "EMAIL";
    }
    selectedForgotType = val;
    notifyListeners();
  }

  int secondsRemaining = 60;
  Timer? timer;

  String formatTime(int seconds) {
    Duration duration = Duration(seconds: seconds);
    String formattedTime =
    DateFormat('mm:ss').format(DateTime(0, 1, 1, 0, 0, 0).add(duration));
    return formattedTime;
  }

  startTimer() {
    const oneSecond = Duration(seconds: 1);
    secondsRemaining = 60;
    timer = Timer.periodic(oneSecond, (Timer timer) {
      if (secondsRemaining > 0) {
        secondsRemaining--;
        notifyListeners();
      } else {
        timer.cancel(); // Stop the timer when it reaches 0
        notifyListeners();
      }
    });
  }

  requestOtp()async{
    startLoader();
    try{
      var res = await repository.forgotPasswordPhone(phoneNumber: countryCode.substring(1)+phoneNumber);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        appCache.phone = phoneNumber.split("+").last;
        navigateToOtp(phoneNumber);
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  requestOtpEmail()async{
    startLoader();
    try{
      var res = await repository.forgotPasswordEmail(email: emailController.text.trim());
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToOtp(emailController.text.trim());
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  resendOtp(String data)async{
    startLoader();
    try{
      var res = await repository.forgotPasswordPhone(phoneNumber: data.split("+").last);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        startTimer();
        stopLoader();
        notifyListeners();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  resendOtpEmail(String data)async{
    startLoader();
    try{
      var res = await repository.forgotPasswordEmail(email: data);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        startTimer();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  submit(String data, bool isEmail) async {
    startLoader();
    try{
      var res = await repository.resetForgotPassword(emailOrPhone: data, password: pinController.text.trim(), isEmail: isEmail);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToLogin();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  verifyForgotPassword(String data, bool isEmail)async{
    startLoader();
    try{
      var res = await repository.verifyForgotPassword(
        emailOrPhone: data,
        otp: otpController.text.trim(),
        isEmail: isEmail
      );
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToPassword(data);
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  navigateToLogin(){
    navigationService.navigateToAndRemoveUntilWidget(const AuthSelectorScreen());
    navigationService.navigateToWidget(const LoginScreen());
  }

  navigateToOtp(String emailOrPhone){
    navigationService.navigateToWidget(OtpForgotScreen(emailOrPhone: emailOrPhone,));
  }

  navigateToPhoneOrEmail(){
    navigationService.navigateToWidget(const PhoneEmailScreen());
  }

  navigateToPassword(String data){
    navigationService.navigateToWidget(CreatePasswordScreen(emailOrPhone: data,));
  }

  onChange(String? val)async{
    phoneNumber = transformPhoneNumber(phoneController.text.trim().trimSpaces()??"");
    validates();
    formKey.currentState!.validate();
    notifyListeners();
  }

  String countryCode = "";

  getCountryCode(String? val)async{
    countryCode = val??"";
    notifyListeners();
  }

  onChangePhoneNumber(String val)async{
    formKey.currentState!.validate();
    phoneNumber = val;
    notifyListeners();
  }

  onChangeEmail(String val)async{
    formKey.currentState!.validate();
    notifyListeners();
  }

  List<String> forgotType = [
    LocaleData.phoneNumber.convertString(),
    LocaleData.emailAddress.convertString()
  ];

  validates(){
    String value = pinController.text.trim();
    RegExp regex = RegExp(r'[A-Z]');
    RegExp smallRegex = RegExp(r"[a-z]");
    RegExp numberRegex = RegExp(r'\d');
    RegExp signRegex = RegExp(r'[!@#$%^&*(),\-_.?":;{}|<>]');
    has8Character = value.length > 7;
    hasNumber = numberRegex.hasMatch(value);
    hasSmallLetter = smallRegex.hasMatch(value);
    hasSymbol = signRegex.hasMatch(value);
    hasCapitalLetter = regex.hasMatch(value);
    sameAsPassword = value == confirmPinController.text.trim();
    notifyListeners();

  }

  double calculateValidationRatio() {
    int trueCount = 0;
    if (hasNumber) trueCount++;
    if (has8Character) trueCount++;
    if (hasSymbol) trueCount++;
    if (hasSmallLetter) trueCount++;
    if (hasCapitalLetter) trueCount++;
    if (sameAsPassword) trueCount++;

    return trueCount / 6;
  }


}