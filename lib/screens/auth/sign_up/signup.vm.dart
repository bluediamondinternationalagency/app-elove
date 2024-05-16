import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:r4m/data/services/local/cache.service.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/screens/auth/login/login.ui.dart';
import 'package:r4m/screens/auth/sign_up/confirm.pin.signup.ui.dart';
import 'package:r4m/screens/auth/sign_up/gender.signup.ui.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/widget/success-screen.dart';

import '../../base.vm.dart';
import 'create.pin.signup.ui.dart';
import 'email.signup.ui.dart';
import 'name.signup.ui.dart';
import 'otp.signup.ui.dart';
import 'phone.signup.ui.dart';

class SignUpViewModel extends BaseViewModel {
  bool isHonest = false;
  bool obscure = true;
  var firstNameController = TextEditingController();
  var emailController = TextEditingController();
  var otpController = TextEditingController();
  var lastNameController = TextEditingController();
  var phoneController = TextEditingController();
  var pinController = TextEditingController();
  var confirmPinController = TextEditingController();
  String? selectedGender;

  String phoneNumber = "";
  bool isNotAvailable = false;
  bool isEmailNotAvailable = false;

  changeObscure(){
    obscure = !obscure;
    notifyListeners();
  }


  List<String> gender = [LocaleData.male.convertString(), LocaleData.female.convertString()];

  changeHonest(){
    isHonest = !isHonest;
    notifyListeners();
  }

  onChange(String? val)async{
    formKey.currentState!.validate();
    onChangePhoneNumber(val??"");
    notifyListeners();
  }

  onChangePhoneNumber(String val)async{
    isNotAvailable = false;
    phoneNumber = val;
    notifyListeners();
    if(phoneNumber.length == 14){
      checkPhoneNumber();
    }
  }


  onChangeEmail(String val)async{
    isEmailNotAvailable = false;
    notifyListeners();
  }

  changeGender(String val)async{
    selectedGender = val;
    notifyListeners();
  }

  checkPhoneNumber()async{
    startLoader();
    try{
      var res = await repository.checkPhoneNumber(phoneNumber: phoneNumber);
      if(res.isRight()){
        isNotAvailable = true;
        stopLoader();
        notifyListeners();
      }else{
        showCustomToast(res.asLeft().message??"");
        isNotAvailable = false;
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      isNotAvailable = false;
      stopLoader();
      notifyListeners();
    }
  }

  checkEmail()async{
    startLoader();
    try{
      var res = await repository.checkEmail(email: emailController.text.trim());
      if(res.isRight()){
        isEmailNotAvailable = true;
        stopLoader();
        notifyListeners();
        appCache.authModel = AuthModel(
            firstName: appCache.authModel.firstName,
            lastName: appCache.authModel.lastName,
            gender: appCache.authModel.gender,
            phoneNumber: appCache.authModel.phoneNumber,
            otp: appCache.authModel.otp,
            email: emailController.text.trim()
        );
        requestOtpEmail();
      }else{
        showCustomToast(res.asLeft().message??"");
        isEmailNotAvailable = false;
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      isEmailNotAvailable = false;
      stopLoader();
      notifyListeners();
    }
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

  resendOtp()async{
    startLoader();
    try{
      var res = await repository.requestOtpPhone(phoneNumber: (appCache.authModel.phoneNumber??"").split("+").last);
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
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  requestOtp()async{
    startLoader();
    try{
      var res = await repository.requestOtpPhone(phoneNumber: phoneNumber.split("+").last);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        appCache.phone = phoneNumber.split("+").last;
        navigateToEnterCode();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  requestOtpEmail()async{
    startLoader();
    try{
      var res = await repository.requestOtp(email: emailController.text.trim());
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToEnterCode(fromEmail: true, useMine: true);
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  resendOtpEmail()async{
    startLoader();
    try{
      var res = await repository.requestOtp(email: appCache.authModel.email??"");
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
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  submit()async{
    startLoader();
    try{
      var res = await repository.signUp(phoneNumber: appCache.phone??"", email: appCache.authModel.email??"", firstName: appCache.authModel.firstName??"", lastName: appCache.authModel.lastName??"", gender: appCache.authModel.gender??"", pin: appCache.authModel.pin??"", otpToken: "");
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigationService.navigateToWidget(
          SuccessScreen(
            onTap:()=> navigationService.navigateToAndRemoveUntilWidget(const LoginScreen()),
            title: "Hi ${appCache.authModel.firstName??""}",
            body: LocaleData.accountCreatedSuccessfully.convertString(),
          )
        );
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  verifyEmailOtp()async{
    startLoader();
    try{
      var res = await repository.verifyEmailOtp(email: appCache.authModel.email??"", otp: otpController.text);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToPin();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  verifyPhoneNumberOtp()async{
    startLoader();
    try{
      var res = await repository.verifyOtp(phoneNumber: appCache.authModel.phoneNumber??"", otp: otpController.text.trim());
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigateToEmail();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  navigateToName(){
    navigationService.navigateToWidget(const NameSignUpScreen());
  }

  navigateToGender(){
    appCache.authModel = AuthModel(
      firstName: firstNameController.text.trim(),
      lastName: lastNameController.text.trim(),
    );
    navigationService.navigateToWidget(const GenderSignUpScreen());
  }

  navigateToEnterPhone(){
    appCache.authModel = AuthModel(
      firstName: appCache.authModel.firstName,
      lastName: appCache.authModel.lastName,
      gender: selectedGender == LocaleData.male.convertString()?"MALE":"FEMALE",
    );
    navigationService.navigateToWidget(const PhoneSignUpScreen());
  }

  navigateToEnterCode({bool? fromEmail, bool? useMine}){
    if(useMine!=true){
      appCache.authModel = AuthModel(
        firstName: appCache.authModel.firstName,
        lastName: appCache.authModel.lastName,
        gender: appCache.authModel.gender,
        phoneNumber: phoneNumber,
      );
    }
    navigationService.navigateToWidget(OtpSignUpScreen(fromEmail: fromEmail,));
  }

  navigateToEmail(){
    appCache.authModel = AuthModel(
      firstName: appCache.authModel.firstName,
      lastName: appCache.authModel.lastName,
      gender: appCache.authModel.gender,
      phoneNumber: appCache.authModel.phoneNumber,
    );
    navigationService.navigateToWidget(const EmailSignUpScreen());
  }

  navigateToConfirmPin(){
    appCache.authModel = AuthModel(
      firstName: appCache.authModel.firstName,
      lastName: appCache.authModel.lastName,
      gender: appCache.authModel.gender,
      phoneNumber: appCache.authModel.phoneNumber,
      email: appCache.authModel.email,
      pin: pinController.text.trim()
    );
    navigationService.navigateToWidget(const ConfirmPinScreen());
  }

  navigateToPin(){
    navigationService.navigateToWidget(const CreatePinScreen());
  }

}