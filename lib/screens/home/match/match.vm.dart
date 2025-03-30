import 'package:flutter/material.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';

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
import 'components/sent-wave-profile.ui.dart';

class MatchHomeViewModel extends BaseViewModel {

  num heartCount = 0;
  num waveCount = 0;

  List<String> userList = [];
  List<String> myList = [];

  goToChat(MatchResponse match)async{
    navigationService.navigateToWidget(ChatScreen(match: match,));
  }

  getUserList(User user)async{
    List<String> userTraits = user.advancedDetails?.personalCharacteristics??[];
    List<String> myTraits = userService.user.advancedDetails?.personalCharacteristics??[];
    List<String> userLanguages =  user.advancedDetails?.languagesSpoken??[];
    List<String> myLanguages =  userService.user.advancedDetails?.languagesSpoken??[];

    var userReligionTitle = user.basicDetails?.religion == null
        ? null
        : religionOptions.firstWhere(
            (element) => element['value'] == (user.basicDetails?.religion ?? "")
    )['title']?.toTitleCase();

    var userLookingFor = user.basicDetails?.prospect == null
        ? null
        : lookingForOptions.firstWhere(
            (element) => element['value'] == (user.basicDetails?.prospect ?? "")
    )['title']?.toTitleCase();

    var myReligionTitle = userService.user.basicDetails?.religion == null
        ? null
        : religionOptions.firstWhere(
            (element) => element['value'] == (userService.user.basicDetails?.religion ?? "")
    )['title']?.toTitleCase();

    var myLookingFor = userService.user.basicDetails?.prospect == null
        ? null
        : lookingForOptions.firstWhere(
            (element) => element['value'] == (userService.user.basicDetails?.prospect ?? "")
    )['title']?.toTitleCase();

    userList = [
      if(userReligionTitle!=null) userReligionTitle,
      if(userLookingFor!=null) userLookingFor,
      if(user.basicDetails?.profession !=null) (user.basicDetails?.profession??""),
      if(user.basicDetails?.state !=null) (user.basicDetails?.state??""),
      if(user.advancedDetails?.hairColor !=null) (user.advancedDetails?.hairColor??""),
      if(user.advancedDetails?.eyeColor !=null) (user.advancedDetails?.eyeColor??""),
      if(user.advancedDetails?.genotype !=null) (user.advancedDetails?.genotype??""),
      if(user.advancedDetails?.bloodGroup !=null) (user.advancedDetails?.bloodGroup??""),
      if(user.advancedDetails?.maritalStatus !=null) (user.advancedDetails?.maritalStatus??""),
      ...userTraits,
      ...userLanguages,

    ];
    myList = [
      if(myReligionTitle!=null) myReligionTitle,
      if(myLookingFor!=null) myLookingFor,
      if(userService.user.basicDetails?.profession !=null) (userService.user.basicDetails?.profession??""),
      if(userService.user.basicDetails?.state !=null) (userService.user.basicDetails?.state??""),
      if(userService.user.advancedDetails?.hairColor !=null) (userService.user.advancedDetails?.hairColor??""),
      if(userService.user.advancedDetails?.eyeColor !=null) (userService.user.advancedDetails?.eyeColor??""),
      if(userService.user.advancedDetails?.genotype !=null) (userService.user.advancedDetails?.genotype??""),
      if(userService.user.advancedDetails?.bloodGroup !=null) (userService.user.advancedDetails?.bloodGroup??""),
      if(userService.user.advancedDetails?.maritalStatus !=null) (userService.user.advancedDetails?.maritalStatus??""),
      ...myTraits,
      ...myLanguages,
    ];
    notifyListeners();
  }

  waveInit(User user)async{
    heartCount = userService.user.gestureOverview?.breakdown?.heart??0;
    waveCount = userService.user.gestureOverview?.breakdown?.wave??0;
    await getUserList(user);
  }

  profileInit(ReceivedMatchResponse data) async {
    heartCount = userService.user.gestureOverview?.breakdown?.heart??0;
    await getUserList(data.sender?? User());
  }

  List<SentMatchResponse> sendResponses = [];
  List<ReceivedMatchResponse> receivedResponses = [];
  List<MatchResponse> matchResponses = [];

  goToMatchDetail(MatchResponse match) async {
    await navigationService.navigateToWidget(MatchDetailView(matchResponse: match,));
    initialize(2);
  }

  navigateToSenderWave(User user, int index)async{
    navigationService.navigateToWidget(SentProfileView(receivedResponse: user, index: index,));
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