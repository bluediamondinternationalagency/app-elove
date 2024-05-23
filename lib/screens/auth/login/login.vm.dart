import 'package:flutter/cupertino.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';

import '../../base.vm.dart';
import '../../home/bottom.nav.ui.dart';
import '../forget-password/selector.forgot.ui.dart';
import '../sign_up/signup.ui.dart';

class LoginViewModel extends BaseViewModel {
  bool obscure = true;
  String phoneNumber = "";
  var phoneController = TextEditingController();
  var pinController = TextEditingController();
  var finalPhoneController = TextEditingController();

  onChange(String? val)async{
    formKey.currentState!.validate();
    phoneNumber = val??"";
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

  update(String? number){
    finalPhoneController = TextEditingController(text: number);
    // print(finalPhoneController.text.trim());
    notifyListeners();
  }

  login() async {
    startLoader();
    try{
      var res = await repository.login(
        email: phoneController.text.trim(), pin: pinController.text.trim()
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
      print(err);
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