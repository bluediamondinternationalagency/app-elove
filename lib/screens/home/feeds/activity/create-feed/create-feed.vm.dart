import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../../../utils/app_logger.dart';
import '../../../../base.vm.dart';
import 'successful-message.dart';

class CreateFeedViewModel extends BaseViewModel {

  var messageController = TextEditingController();

  int totalCharacter = 60;

  List<String> characters = [];

  List<String> convertToList(String input) {
    return input.split(' ')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  reset(){
    totalCharacter = 60;
    characters = [];
    messageController.clear();
    notifyListeners();
  }

  onChange(String? val){
    String data = messageController.text.trim()??"";
    characters = convertToList(data);
    totalCharacter = 60 - characters.length;
    notifyListeners();
  }

  createPost()async{
    startLoader();
    try{
      var res = await repository.createFeedPost(content: messageController.text.trim());
      if(res.isRight()){
        navigationService.navigateToAndRemoveUntilWidget(SuccessfulMessage(message: res.asRight()));
        stopLoader();
        notifyListeners();
      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
    }
  }

}