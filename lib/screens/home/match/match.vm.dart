import 'package:flutter/material.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';
import 'package:r4m/utils/string-extensions.dart';

import '../../../data/cache/app-images.dart';
import '../../../data/model/match-response.dart';
import '../../../data/model/recieved-match-request.dart';
import '../../../data/model/sent-match-response.dart';
import '../../../data/model/user.model.dart';
import '../../base.vm.dart';
import '../assets/add.assets.ui.dart';
import '../chat/chat.ui.dart';
import 'components/match-detail.view.dart';
import 'components/pending.profile.ui.dart';

class MatchHomeViewModel extends BaseViewModel {

  num heartCount = 0;
  num waveCount = 0;

  List<String> userList = [];
  List<String> myList = [];

  goToChat(MatchResponse match)async{
    navigationService.navigateToWidget(ChatScreen(match: match,));
  }

  waveInit(User user)async{
    heartCount = userService.user.gestureOverview?.breakdown?.heart??0;
    waveCount = userService.user.gestureOverview?.breakdown?.wave??0;
    userList = [
      user.basicDetails?.religion == null? "No religion set": (religionOptions.firstWhere((element) => element['value']== (user.basicDetails?.religion??""))['title']??"").toTitleCase(),
      user.basicDetails?.profession??"No profession",
      user.basicDetails?.state??"No location set"
    ];
    myList = [
      userService.user.basicDetails?.religion == null? "No religion set": (religionOptions.firstWhere((element) => element['value']== (userService.user.basicDetails?.religion??""))['title']??"").toTitleCase(),
      userService.user.basicDetails?.profession??"No profession",
      userService.user.basicDetails?.state??"No location set"
    ];
    print(userList);
    print(myList);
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
    appCache.matchInitialIndex = 0;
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
    navigationService.navigateToWidget(const AddAssetScreen()).whenComplete(() {
      heartCount = userService.user.gestureOverview?.breakdown?.heart??0;
      notifyListeners();
    });
  }

  sendHeart(String id, int initialSelections, {bool fromWave = false, User? user}) async {
    if(heartCount > 0){
      heartCount -=1;
      bool? res = await sendGesture(gesture: "heart", recipientId: id, fromWave: fromWave);
      if(res == true && fromWave == false){
        await initialize(initialSelections);
      }
      notifyListeners();
    }else{
      startOutOfInteraction();
    }
  }

  sendWave(String id, int initialSelections, {bool fromWave = false, User? user}) async {
    if(waveCount > 0){
      waveCount -=1;
      await sendGesture(gesture: "wave", recipientId: id, fromWave: fromWave);
      notifyListeners();
    }else{
      startOutOfInteraction();
    }
  }

  sendGesture({required String gesture, required String recipientId, String? message, bool fromWave = false, User? user}) async {
    startLoader();
    try{
      var res = await repository.sendGesture(recipientId: recipientId, type: gesture, message: message);
      if(res.isRight()){
        await getUser();
        showCustomToast(res.asRight().message??"", success: true, svgPicture: gesture == 'wave'? AppImages.justWave: AppImages.justHeart);
        if(!fromWave){
          navigationService.goBack(value: true);
        }
      }else{
        if(gesture == 'wave'){
          waveCount +=1;
        }else{
          heartCount +=1;
        }
        notifyListeners();
        showCustomToast(res.asLeft().message??"", svgPicture: gesture == 'wave'? AppImages.justWave: AppImages.justHeart);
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