import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../data/services/web/chat.service.dart';
import '../../../locator.dart';
import '../../../utils/string-extensions.dart';
import '../../base.vm.dart';
import '../../home/bottom.nav.ui.dart';
import '../forget-password/selector.forgot.ui.dart';
import '../sign_up/signup.ui.dart';

class LoginViewModel extends BaseViewModel {
  bool obscure = true;
  String phoneNumber = "";
  String finalPhoneNumber = "";
  var emailController = TextEditingController();
  var phoneController = TextEditingController();
  var pinController = TextEditingController();
  var passwordController = TextEditingController();
  var finalPhoneController = TextEditingController();

  bool useEmail = true;
  String countryCode = "";

  changeLoginType(){
    useEmail = !useEmail;
    if(useEmail){
      pin ="";
    }
    notifyListeners();
  }

  getCountryCode(String? val)async{
    countryCode = val??"";
    notifyListeners();
  }

  onChange(String? val)async{
    formKey.currentState!.validate();
    notifyListeners();
  }

  String pin ="";

  onPinChange(String? val)async{
    pin = val??"";
    formKey.currentState!.validate();
    notifyListeners();
  }

  onPhoneChange(String? val)async{
    phoneNumber = transformPhoneNumber(phoneController.text.trim().trimSpaces()??"");
    finalPhoneNumber = countryCode+phoneNumber;
    checkValidState(finalPhoneNumber);
    formKey.currentState!.validate();
    notifyListeners();
  }

  bool validPhone = false;

  checkValidState(String val){
    if(val.contains("+234") && val.length == 14){
      validPhone = true;
    }else{
      validPhone = false;
    }
    notifyListeners();
  }



  onChanged(String? val)async{
    formKey.currentState!.validate();
    notifyListeners();
  }

  navigateToSignUp(){
    navigationService.navigateToWidget(const HonestView());
  }

  navigateToForgot(){
    navigationService.navigateToWidget(const TypeSelectorScreen());
  }

  changeObscure(){
    obscure = !obscure;
    notifyListeners();
  }


  login() async {
    startLoader();
    try{
      var res = await repository.login(
        email: emailController.text.trim(), pin: passwordController.text.trim()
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

  pinLogin() async {
    startLoader();
    try{
      var res = await repository.pinLogin(
        phoneNumber: finalPhoneNumber, pin: pin
      );
      if(res.isRight()){
        await repository.getUser();
        showCustomToast("Login Successful", success: true);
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


  goToForgot(){

  }

  // goToPin(){
  //   navigationService.navigateToWidget(LoginPinScreen(phoneNumber: finalPhoneController.text.trim()));
  // }

}