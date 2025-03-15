import 'package:flutter/foundation.dart';
import 'package:e_love_lounge/screens/base.vm.dart';
import 'package:e_love_lounge/screens/home/bottom.nav.ui.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../../../data/model/match-response.dart';
import '../../../../../data/model/user.model.dart';
import 'contest-match-request.dart';
import 'matches-page.dart';
import 'price-page.dart';

class ContestViewModel extends BaseViewModel{

  initContest(){
    startLoader();
    Future.delayed(const Duration(seconds: 5), (){
      stopLoader();
    });
  }

  navigateToPrice(){
    navigationService.navigateToWidget(const PriceWinningPage());
  }

  navigateToFindMatch(){
    navigationService.navigateToWidget(const ContestMatchPage());
  }

  initMatchScreen()async{
    await getLocalMatches();
    getMatches();
  }

  List<MatchResponse> matchResponses = [];
  User? selectedMatch;

  navigateToSendRequest(){
    navigationService.navigateToWidget(ContestMatchRequestPage(recipient: selectedMatch??User(),));
  }

  navigateBackToFeed()async{
    navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 1,));
  }

  selectMatch(User? val){
    if(selectedMatch == val && selectedMatch !=null){
      selectedMatch = null;
    }else{
      selectedMatch = val;
    }
    notifyListeners();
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