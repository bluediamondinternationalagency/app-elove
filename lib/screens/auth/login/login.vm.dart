import 'package:flutter/cupertino.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';

import '../../base.vm.dart';
import 'login.pin.ui.dart';

class LoginViewModel extends BaseViewModel {
  bool obscure = true;
  String phoneNumber = "";
  var phoneController = TextEditingController();
  var pinController = TextEditingController();
  var finalPhoneController = TextEditingController();

  String removeLeadingZero(String phoneNumber) {
    if (phoneNumber.trim().startsWith("0")) {
      return phoneNumber.trim().substring(1);
    } else {
      return phoneNumber.trim();
    }
  }

  onChange(String? val)async{
    formKey.currentState!.validate();
    phoneNumber = val??"";
    notifyListeners();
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

  login(String phone) async {
    startLoader();
    try{
      var res = await repository.login(
        phoneNumber: phone, pin: pinController.text.trim()
      );
      if(res.isRight()){
        showCustomToast("Login Successful", success: true);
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

  goToPin(){
    navigationService.navigateToWidget(LoginPinScreen(phoneNumber: finalPhoneController.text.trim()));
  }

}