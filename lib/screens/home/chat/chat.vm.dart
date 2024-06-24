
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:image_picker/image_picker.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../data/model/get-chat-response.dart';
import '../../../data/model/match-response.dart';
import '../../../data/services/web/chat.service.dart';
import '../../../utils/snack_message.dart';
import '../../base.vm.dart';

class ChatViewModel extends BaseViewModel{

  bool _isTyping = false;
  Timer? _typingTimer;

  bool get isTyping => _isTyping;

  void startTyping() {
    if (!_isTyping) {
      _isTyping = true;
      notifyListeners();
      // Notify server that user started typing
      sendTypingStatus(true);
    }

    _typingTimer?.cancel();
    _typingTimer = Timer(const Duration(seconds: 2), () {
      _isTyping = false;
      notifyListeners();
      // Notify server that user stopped typing
      sendTypingStatus(false);
    });
  }

  void sendTypingStatus(bool isTyping) {
    Match? showOther = userService.user.id == match.initiatorId? match.match: match.initiator;
    ChatServices.iAmTyping(recipientId: showOther?.id??"", isTyping: isTyping);
  }


  MatchResponse match = MatchResponse();
  // List<Chats> chats = [];

  Match? showOther = Match();

  init(MatchResponse matches)async{
    match = matches;
    showOther = userService.user.id == match.initiatorId? match.match: match.initiator;
    ChatServices.checkPendingMessages(match.id??"");
    getChatLocal();
    notifyListeners();
    getOnlineChats();
  }

  bool isItLoading = false;

  startAppLoader(){
    isItLoading = true;
    notifyListeners();
  }

  stopAppLoader(){
    isItLoading = false;
    notifyListeners();
  }

  var textController = TextEditingController();

  onChange(String? val){
    startTyping();
    notifyListeners();
  }


  final ScrollController controller = ScrollController();

  _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.animateTo(
        controller.position.maxScrollExtent,
        duration: const Duration(milliseconds: 1),
        curve: Curves.easeOut,
      );
    });
    notifyListeners();
  }

  List<GetChatResponse> chatResponse = [];

  getChatLocal()async{
    var res = await repository.getLocalChatsForMatch(matchID: match.id??"");
    if(res != null){
      chatResponse = res;
      List<GetChatResponse> otherList = chatResponse.where((element) => element.senderId != userService.user.id).toList();
      List<GetChatResponse> unViewedChat = otherList.where((element) => element.viewed != true).toList();
      List<String> unread = unViewedChat.map((e) => e.sId??"").toList();
      ChatServices.markMessagesViewed(messageIds: unread);
      await _scrollDown();
    }
    notifyListeners();
  }

  Stream<List<GetChatResponse>> getLocalChats()async*{
    var res = await repository.getLocalChatsForMatch(matchID: match.id??"");
    if(res != null){
      chatResponse = res;
      List<GetChatResponse> otherList = chatResponse.where((element) => element.senderId != userService.user.id).toList();
      List<GetChatResponse> unViewedChat = otherList.where((element) => element.viewed != true).toList();
      List<String> unread = unViewedChat.map((e) => e.sId??"").toList();
      ChatServices.markMessagesViewed(messageIds: unread);
    }
    notifyListeners();
    yield chatResponse;
    await Future.delayed(const Duration(seconds: 3));
  }

  getOnlineChats()async{
    startLoader();
    try{
      var res = await repository.getChat(matchId: match.id??"");
      if(res.isRight()){
        chatResponse = res.asRight();
        _scrollDown();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }


  selectImage({ImageSource source = ImageSource.camera}) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image == null) {
      // selectedImage = null;
      // selectedImageFile = null;
    } else {
      var files = File(image.path.toString(),);
      // selectedImageFile = files;
      uploadDoc(image.path.toString());
    }
    notifyListeners();
  }

  uploadDoc(String image) async{
    FocusManager.instance.primaryFocus?.unfocus();
    startLoader();
    try{
      // var response = await repository.uploadS32(File(image??""));
      // if(response!=null){
      //   await sendChat(url: response);
      //   stopLoader();
      // }else{
      //   // showCustomToast(LocaleData.issueUploadingDoc.convertString());
      //   stopLoader();
      // }
    }catch(err){
      print(err);
      stopLoader();
    }
  }

  String generateRandomChatId() {
    const allowedChars = 'abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    const allowedSymbols = '!@#\$%^&*()-_=+[]{};:<>,.?/';

    final firstPart = String.fromCharCodes(List.generate(5, (_) => allowedChars.codeUnitAt(Random().nextInt(allowedChars.length))));
    final middlePart = String.fromCharCodes(List.generate(23, (_) => Random().nextBool() ? allowedChars.codeUnitAt(Random().nextInt(allowedChars.length)) : allowedSymbols.codeUnitAt(Random().nextInt(allowedSymbols.length))));
    final lastPart = String.fromCharCodes(List.generate(2, (_) => allowedChars.codeUnitAt(Random().nextInt(allowedChars.length))));

    return firstPart + middlePart + lastPart;
  }

  sendChat({String? url})async{
    if(textController.text.trim().isEmpty && url == null){
      return;
    }


    Match? showOther = userService.user.id == match.initiatorId? match.match: match.initiator;

    await ChatServices.sendMessageChange(
      message: textController.text.trim(),
      recipientId: showOther?.id??"",
      tempId: generateRandomChatId(),
      matchID: match.id??""
    );

    _scrollDown();

    textController.clear();

  }


  // messageSent() async {
  //   ChatServices.socket!.on('sendMessage', (){});
  // }

  sendMessageChange({String? type, String? url }) async {
    if(textController.text.trim().isNotEmpty){



      Map<String, dynamic> datas = {
        "tempId": "ieijmwjdnmimurhfmivifmjri",
        "recipientId": match.id,
        "type": "text",
        "content": {
          "message": textController.text.trim()
        }
      };

      ChatServices.socket!.emit('sendMessage', datas);

      _scrollDown();

      textController.clear();

    }
  }

  bool isMatchTyping = false;

  Stream<bool> isUserTyping ()async*{
    ChatServices.socket!.on('typing', (data)async{
      isMatchTyping = data["typing"];
      notifyListeners();
    });
    yield isMatchTyping;
  }

}