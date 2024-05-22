import 'package:flutter/cupertino.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../data/model/recommendation-response.dart';
import '../../../data/model/user.model.dart';
import '../../base.vm.dart';

class ExploreHomeViewModel extends BaseViewModel {
  RecommendationResponse recommendationResponse = RecommendationResponse();
  List<Recommendations> recommendations = [];
  var pageController = PageController(initialPage: 0, viewportFraction: 0.8);

  Breakdown breakdown = Breakdown();

  Recommendations? selectedRecommendations;

  changeRecommendation(int index){
    selectedRecommendations = recommendations[index];
    notifyListeners();
  }

  init()async{
    breakdown = userService.user.gestureOverview?.breakdown?? breakdown;
    await getRecommendation(page: 1, limit: 50);
  }

  getRecommendation({int? page, int? limit}) async {
    startLoader();
    try{
      var res = await repository.getRecommendation(page: page, limit: limit);
      if(res.isRight()){
        recommendationResponse = res.asRight();
        recommendations = recommendationResponse.recommendations??[];
        if(recommendations.isNotEmpty){
          await changeRecommendation(0);
        }
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

}