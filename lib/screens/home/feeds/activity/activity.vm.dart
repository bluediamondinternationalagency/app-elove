import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../../data/model/get-chellenges-responses.dart';
import '../../../../data/model/get-feed-response.dart';
import '../../../../utils/app_logger.dart';
import '../../../base.vm.dart';
import 'contest/contest-rule-one-page.dart';
import 'create-feed/create-feed.ui.dart';
import 'feed-details/feed-details.ui.dart';

class ActivityViewModel extends BaseViewModel {

  navigateToContest(){
    navigationService.navigateToWidget(const ContestRuleOnePage());
  }

  var controller = ScrollController();

  List<GetChallengesResponse> challenges = [];
  List<Questions> questions = [];

  num totalMaterialPoint = 0;

  getTotalPoint() {
    totalMaterialPoint = challenges.fold(0, (sum, item) => sum + num.parse(item.reward??"0"));
    notifyListeners();
  }

  bool isNowLoading = false;
  bool isChallengeLoading = false;

  startNewLoader()async{
    isNowLoading = true;
    notifyListeners();
  }

  startChallengeLoader()async{
    isChallengeLoading = true;
    notifyListeners();
  }

  stopNewLoader()async{
    isNowLoading = false;
    notifyListeners();
  }

  stopChallengeLoader()async{
    isChallengeLoading = false;
    notifyListeners();
  }

  int? clamingIndex;

  statClaim(int index) {
    clamingIndex = index;
  }

  claimChallenges(String id, int index)async{
    statClaim(index);
    startNewLoader();
    try{
      var res = await repository.claimChallenge(id: id);
      if(res.isRight()){
        await getChallenges();
        showCustomToast(res.asRight().message??"", success: true);
        clamingIndex = null;
      }else{
        showCustomToast(res.asLeft().message??"");
        clamingIndex = null;
      }
      clamingIndex = null;
      stopNewLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopNewLoader();
      clamingIndex = null;
      notifyListeners();

    }
  }

  init()async{
    getFeeds();
    getChallenges();
  }

  goToCreate()async{
    navigationService.navigateToWidget(const CreateFeedScreen()).whenComplete(init);
  }

  goToDetails(Questions question)async{
    navigationService.navigateToWidget(FeedDetailScreen(question: question,)).whenComplete(init);
  }

  getChallenges()async{
    startChallengeLoader();
    try{
      var res = await repository.getAllDailyChallenges();
      if(res.isRight()){
        List<GetChallengesResponse> challenged  = res.asRight();
        if(challenged.isNotEmpty){
          challenges.clear();
          for(var challenge in challenged){
            if(challenge.active == true){
              challenges.add(challenge);
            }
          }
        }
      }
      notifyListeners();
      stopChallengeLoader();
    }catch(err){
      LoggerForApp.debug(err.toString());
      notifyListeners();
      stopChallengeLoader();
    }
  }

  getFeeds()async{
    startLoader();
    try{
      var res = await repository.getAllFeeds();
      if(res.isRight()){
        questions.clear();
        List<Questions> questionaire = res.asRight().questions??[];
        questions = questionaire.where((q) => q.state == "APPROVED" || (q.state == "SUBMITTED" && q.author?.id == userService.user.id)).toList();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      notifyListeners();
      stopLoader();
    }
  }

}