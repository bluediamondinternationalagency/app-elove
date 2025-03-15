import 'dart:async';

import 'package:flutter/cupertino.dart';
import 'package:intl/intl.dart';
import 'package:e_love_lounge/data/services/local/cache.service.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/screens/auth/sign_up/gender.signup.ui.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/widget/success-screen.dart';

import '../../../data/services/web/chat.service.dart';
import '../../../locator.dart';
import '../../base.vm.dart';
import '../../home/bottom.nav.ui.dart';
import 'create.pin.signup.ui.dart';
import 'email.signup.ui.dart';
import 'name.signup.ui.dart';
import 'otp.signup.ui.dart';
import 'phone.signup.ui.dart';

class SignUpViewModel extends BaseViewModel {
  bool isHonest = false;

  bool hasNumber = false;
  bool has8Character = false;
  bool hasSymbol = false;
  bool hasSmallLetter = false;
  bool hasCapitalLetter = false;
  bool sameAsPassword = false;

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
  String countryCode = "";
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

  getCountryCode(String? val)async{
    countryCode = val??"";
    notifyListeners();
  }


  onChange(String? val)async{
    phoneNumber = transformPhoneNumber(phoneController.text.trim().trimSpaces()??"");
    validates();
    formKey.currentState!.validate();
    onChangePhoneNumber(val);
    notifyListeners();
  }

  onChangePhoneNumber(String? val)async{
    isNotAvailable = false;
    notifyListeners();
    if((countryCode+phoneNumber).length == 14){
      checkPhoneNumber(countryCode+phoneNumber);
    }
  }

  login(String email, String password) async {
    startLoader();
    try{
      var res = await repository.login(
          email: email, pin: password
      );
      if(res.isRight()){
        await repository.getUser();
        showCustomToast("Login Successful", success: true);
        locator<ChatServices>().initSocket();
        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen());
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


  onChangeEmail(String val)async{
    isEmailNotAvailable = false;
    notifyListeners();
  }

  changeGender(String val)async{
    if(LocaleData.male.convertString() ==val){
      selectedGender = "MALE";
    }else{
      selectedGender = "FEMALE";
    }
    notifyListeners();
  }

  checkPhoneNumber(String phoneNumber)async{
    startLoader();
    try{
      var res = await repository.checkPhoneNumber(phoneNumber: phoneNumber);
      if(res.isRight()){
        if(res.asRight().exists==false){
          isNotAvailable = true;
        }else{
          showCustomToast(LocaleData.phoneNumberExists.convertString());
          isNotAvailable = false;
        }
        stopLoader();
        notifyListeners();
      }else{
        showCustomToast(res.asLeft().message??"");
        isNotAvailable = false;
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      debugPrint(err.toString());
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
      debugPrint(err.toString());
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
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  requestOtp()async{
    startLoader();
    try{
      var res = await repository.requestOtpPhone(phoneNumber: countryCode.substring(1)+phoneNumber);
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
      debugPrint(err.toString());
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
      debugPrint(err.toString());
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
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  submit()async{
    startLoader();
    try{
      var res = await repository.signUp(phoneNumber: appCache.phone??"", email: appCache.authModel.email??"", firstName: appCache.authModel.firstName??"", lastName: appCache.authModel.lastName??"", gender: appCache.authModel.gender??"", password: pinController.text.trim());
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        stopLoader();
        notifyListeners();
        navigationService.navigateToWidget(
          SuccessScreen(
            onTap:(){
              navigationService.goBack();
              login(appCache.authModel.email??"", pinController.text.trim());
            },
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
      debugPrint(err.toString());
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
      debugPrint(err.toString());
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
      debugPrint(err.toString());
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
    // navigationService.navigateToWidget(const ConfirmPinScreen());
  }

  navigateToPin(){
    navigationService.navigateToWidget(const CreatePinScreen());
  }

}