import 'package:flutter/material.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';
import 'package:r4m/utils/string-extensions.dart';

import '../../../data/cache/app-images.dart';
import '../../../data/model/match-response.dart';
import '../../../data/model/recieved-match-request.dart';
import '../../../data/model/sent-match-response.dart';
import '../../base.vm.dart';
import '../assets/add.assets.ui.dart';
import '../chat/chat.ui.dart';
import 'components/match-detail.view.dart';
import 'components/pending.profile.ui.dart';

class MatchHomeViewModel extends BaseViewModel {

  num heartCount = 0;

  List<String> userList = [];
  List<String> myList = [];

  goToChat(MatchResponse match)async{
    navigationService.navigateToWidget(ChatScreen(match: match,));
  }

  profileInit(ReceivedMatchResponse data){
    heartCount = userService.user.gestureOverview?.breakdown?.heart??0;
    userList = [
      data.sender?.basicDetails?.religion == null? "No religion set": (religionOptions.firstWhere((element) => element['value']== (data.sender?.basicDetails?.religion??""))['title']??"").toTitleCase(),
      data.sender?.basicDetails?.profession??"No profession",
      data.sender?.basicDetails?.state??"No location set"
    ];
    myList = [
      userService.user.basicDetails?.religion == null? "No religion set": (religionOptions.firstWhere((element) => element['value']== (userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
      userService.user.basicDetails?.profession??"No profession",
      userService.user.basicDetails?.state??"No location set"
    ];
    print(userList);
    print(myList);
  }

  List<SentMatchResponse> sendResponses = [];
  List<ReceivedMatchResponse> receivedResponses = [];
  List<MatchResponse> matchResponses = [];

  goToMatchDetail(MatchResponse match) async {
    await navigationService.navigateToWidget(MatchDetailView(matchResponse: match,));
    initialize(2);
  }

  goToReceivedMatchDetail(ReceivedMatchResponse match) async {
    bool? res = await navigationService.navigateToWidget(PendingProfileView(receivedResponse: match,));
    if(res == true){
      initialize(2);
    }else{
      initialize(0);
    }
  }

  int initialSelection = 0;
  String initialText = "";

  init(int index){
    initialSelection = index;
    initialText = data[index];
    notifyListeners();
  }

  initialize(int index){
    init(index);
    getLocalMatches();
    getSentMatches();
    getReceivedMatches();
    getMatches();
  }

  changeTab(int index){
    initialSelection = index;
    initialText = data[index];
    notifyListeners();
  }

  List<String> data = [
    "Received",
    "Sent",
    "Match"
  ];

  getSentMatches()async{
    startLoader();
    try{
      var res = await repository.getSentMatchResponse();
      if(res.isRight()){
        sendResponses = res.asRight();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  unMatchUser(String id)async{
    startLoader();
    try{
      var res = await repository.unMatch(matchId: id);
      if(res.isRight()){
        showCustomToast("You have been unmatched successfully", success: true);
        navigationService.goBack();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  rejectMatchRequest(String id)async{
    startLoader();
    try{
      var res = await repository.rejectMatchRequest(recipientId: id);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true);
        navigationService.goBack();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  goToAssets()async{
    stopOutOfInteraction();
    navigationService.navigateToWidget(const AddAssetScreen());
  }

  sendHeart(String id){
    if(heartCount > 0){
      sendGesture(gesture: "heart", recipientId: id);
    }else{
      startOutOfInteraction();
    }
  }

  sendGesture({required String gesture, required String recipientId, String? message}) async {
    startLoader();
    try{
      var res = await repository.sendGesture(recipientId: recipientId, type: gesture, message: message);
      if(res.isRight()){
        showCustomToast(res.asRight().message??"", success: true,);
        navigationService.goBack(value: true);
      }else{
        heartCount +=1;
        notifyListeners();
        showCustomToast(res.asLeft().message??"");
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  bool showOutOfInteraction = false;

  startOutOfInteraction(){
    showOutOfInteraction = true;
    notifyListeners();
  }

  stopOutOfInteraction(){
    showOutOfInteraction = false;
    notifyListeners();
  }

  getReceivedMatches()async{
    startLoader();
    try{
      var res = await repository.getReceivedMatchResponse();
      if(res.isRight()){
        receivedResponses = res.asRight();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  getMatches()async{
    startLoader();
    try{
      var res = await repository.getMatchResponse();
      if(res.isRight()){
        matchResponses = res.asRight();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  getLocalMatches()async{
    try{
      var res = await repository.getLocalMatch();
      if(res != null){
        matchResponses = res;
      }
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      notifyListeners();
    }
  }

}