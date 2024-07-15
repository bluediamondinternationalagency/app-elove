import 'package:flutter/cupertino.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../../data/model/get-chellenges-responses.dart';
import '../../../../data/model/get-feed-response.dart';
import '../../../base.vm.dart';
import 'create-feed/create-feed.ui.dart';
import 'feed-details/feed-details.ui.dart';

class ActivityViewModel extends BaseViewModel {

  var controller = ScrollController();

  List<GetChallengesResponse> challenges = [];
  List<Questions> questions = [];

  num totalMaterialPoint = 0;

  getTotalPoint() {
    totalMaterialPoint = challenges.fold(0, (sum, item) => sum + num.parse(item.reward??"0"));
    notifyListeners();
  }

  init()async{
    startLoader();
    getFeeds();
    await getChallenges();
    stopLoader();
  }

  goToCreate()async{
    navigationService.navigateToWidget(const CreateFeedScreen()).whenComplete(init);
  }

  goToDetails(Questions question)async{
    navigationService.navigateToWidget(FeedDetailScreen(question: question,)).whenComplete(init);
  }

  getChallenges()async{
    try{
      var res = await repository.getAllDailyChallenges();
      if(res.isRight()){
        challenges = res.asRight();
        if(challenges.isEmpty){
          await getTotalPoint();
        }
      }
      notifyListeners();
    }catch(err){
      print(err);
      notifyListeners();
    }
  }

  getFeeds()async{
    try{
      var res = await repository.getAllFeeds();
      if(res.isRight()){
        List<Questions> questionaire = res.asRight().questions??[];
        questions = questionaire.where((q) => q.state == "APPROVED" || (q.state == "SUBMITTED" && q.author?.id == userService.user.id)).toList();
      }
      notifyListeners();
    }catch(err){
      print(err);
      notifyListeners();
    }
  }

}