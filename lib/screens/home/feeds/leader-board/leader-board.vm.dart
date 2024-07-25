import 'package:flutter/cupertino.dart';
import 'package:r4m/data/services/local/user.service.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../data/model/get-leasderboard-response.dart';
import '../../../base.vm.dart';
import 'leader-share-screen.dart';

class LeaderBoardViewModel extends BaseViewModel {

  List<GetLeaderBoardResponse> leaderBoards = [];

  PageController pageController = PageController();

  goToNext(int index){
    pageController.animateToPage(index+1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    // pageController.jumpToPage(index+1);
    notifyListeners();
  }

  goToPrevious(int index){
    pageController.animateToPage(index-1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    notifyListeners();
  }
  
  goToLeaderDetail(int index, Map<String, dynamic> datas)async{
    navigationService.navigateToWidget(LeaderShareScreen(index: index, data: datas));
  }

  bool isChallengeLoading = false;

  stopChallengeLoader()async{
    isChallengeLoading = false;
    notifyListeners();
  }

  startChallengeLoader()async{
    isChallengeLoading = true;
    notifyListeners();
  }

  getLeaderBoard()async{
    startLoader();
    try{
      var res = await repository.getLeaderBoardData();
      if(res.isRight()){
        leaderBoards  = res.asRight();
      }
      notifyListeners();
      stopLoader();
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }


}