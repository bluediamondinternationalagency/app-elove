import 'package:flutter/foundation.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../data/model/get-chat-response.dart';
import '../../../data/model/match-response.dart';
import '../../base.vm.dart';
import 'chat.ui.dart';

class ChatHomeViewModel extends BaseViewModel{

  init()async{
    await getLocalMatches();
    getMatches();
  }

  List<ChatResponse> allChats = [];

  getChat(String matchID) async {
    await chatService.getChatLocal(matchID);
    chatService.getOnlineChats(matchID);
    getMessages();
  }

  getMessages() async {
    var res = await repository.getAllLocalChats();
    if(res != null){
      allChats = res;
    }
    notifyListeners();
  }

  goToChat(MatchResponse match)async{
    navigationService.navigateToWidget(ChatScreen(match: match,)).whenComplete(init);
  }

  List<MatchResponse> matchResponses = [];

  getLocalMatches()async{
    try{
      var res = await repository.getLocalMatch();
      if(res != null){
        matchResponses = res;
        for(var match in matchResponses){
          chatService.getChatLocal(match.id??"");
        }
        getMessages();
      }

      // Sort matchResponses by whether they have corresponding chats in allChats
      // matchResponses.sort((a, b) {
      //   bool aHasChat = allChats.any((chat) => chat.matchId == a.id);
      //   bool bHasChat = allChats.any((chat) => chat.matchId == b.id);
      //   if (aHasChat && !bHasChat) return -1;
      //   if (!aHasChat && bHasChat) return 1;
      //   return 0;
      // });

      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      notifyListeners();
    }
  }

  getMatches()async{
    startLoader();
    try{
      var res = await repository.getMatchResponse();
      if(res.isRight()){
        matchResponses = res.asRight();
        for(var match in matchResponses){
          await chatService.getChatLocal(match.id??"");
          chatService.getOnlineChats(match.id??"");
        }
        getMessages();
      }

      // Sort matchResponses by whether they have corresponding chats in allChats
      // matchResponses.sort((a, b) {
      //   bool aHasChat = allChats.any((chat) => chat.matchId == a.id);
      //   bool bHasChat = allChats.any((chat) => chat.matchId == b.id);
      //   if (aHasChat && !bHasChat) return -1;
      //   if (!aHasChat && bHasChat) return 1;
      //   return 0;
      // });

      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }
}