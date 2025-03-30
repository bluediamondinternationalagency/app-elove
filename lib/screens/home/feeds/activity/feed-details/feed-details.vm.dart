import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../../../data/model/get-answer-response.dart';
import '../../../../../data/model/get-feed-response.dart';
import '../../../../../utils/app_logger.dart';
import '../../../../base.vm.dart';
import 'view-answer-screen.dart';

class FeedDetailViewModel extends BaseViewModel {

  var msgController = TextEditingController();

  List<Answers> answers = [];

  init(String id) async {
    await getLocalAnswersForFeed(id);
    getAnswers(id);
    repository.storeViewedFeed(id);
  }

  int totalCharacter = 60;

  List<String> characters = [];

  reset(){
    totalCharacter = 60;
    characters = [];
    msgController.clear();
    notifyListeners();
  }

  List<String> convertToList(String input) {
    return input.split(' ')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  goToAnswer(Questions question, Answers answer) {
    navigationService.navigateToWidget(ViewAnswerScreen(question: question, answer: answer,));
  }


  onChanged(String? int){
    String data = msgController.text.trim()??"";
    characters = convertToList(data);
    totalCharacter = 60 - characters.length;
    formKey.currentState!.validate();
    notifyListeners();
  }

  getLocalAnswersForFeed(String id)async{
    var res = await repository.getLocalAnswersForFeed(id: id);
    if(res!= null){
      answers = res.answers??[];
    }
    notifyListeners();
  }

  getAnswers(String id)async{
    startLoader();
    try{
      var res = await repository.getAnswersForFeed(id);
      if(res.isRight()){
        answers = res.asRight().answers??[];
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
    }
  }

  sendMessage(String id) async {
    startLoader();
    try{
      var res = await repository.createAnswerToFeed(id: id, content: msgController.text.trim());
      if(res.isRight()){
        await getAnswers(id);
        reset();
        showCustomToast("Message Sent successfully", success: true);
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
      notifyListeners();
    }
  }


}