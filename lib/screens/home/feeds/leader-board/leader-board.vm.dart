import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/data/services/local/user.service.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../data/model/get-leasderboard-response.dart';
import '../../../../data/model/get-vote-response.dart';
import '../../../../utils/app_logger.dart';
import '../../../base.vm.dart';
import 'leader-share-screen.dart';

class LeaderBoardViewModel extends BaseViewModel {

  List<GetLeaderBoardResponse> leaderBoards = [];

  PageController pageController = PageController();

  goToNext(int index){
    currentIndex = index+1;
    pageController.animateToPage(index+1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    notifyListeners();
    getVotes(id: leaderBoards[index+1].id??"", index: index+1);
    getLocalVotes(id: leaderBoards[index+1].id??"", index: index+1);
  }

  int currentIndex = 0;

  goToPrevious(int index){
    currentIndex = index-1;
    pageController.animateToPage(index-1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    notifyListeners();
    getVotes(id: leaderBoards[index-1].id??"", index: index-1);
    getLocalVotes(id: leaderBoards[index-1].id??"", index: index-1);
  }

  onPageChange(int index){
    currentIndex = index;
    getVotes(id: leaderBoards[index].id??"", index: index);
    getLocalVotes(id: leaderBoards[index].id??"", index: index);
  }

  goToLeaderDetail(int index, Leaderboard datas)async{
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
        getVotes(id: leaderBoards[0].id??"", index: 0);
        getLocalVotes(id: leaderBoards[0].id??"", index: 0);
      }
      notifyListeners();
      stopLoader();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  getVotes({required String id, required int index})async{
    startChallengeLoader();
    try{
      var res = await repository.getLeaderVotesData(id: id);
      if(res.isRight()){
        leaderBoards[index].updateVotes(vote: res.asRight());
      }
      stopChallengeLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopChallengeLoader();
      notifyListeners();
    }
  }

  getLocalVotes({required String id, required int index})async{
    try{
      var res = await repository.getLocalLeaderVotes(id);
      if(res != null){
        leaderBoards[index].updateVotes(vote: res);
      }
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      notifyListeners();
    }
  }


}