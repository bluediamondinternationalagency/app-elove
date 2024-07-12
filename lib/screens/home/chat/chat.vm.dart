
import 'dart:async';
import 'dart:io';
import 'dart:math';

import 'package:flutter/cupertino.dart';
import 'package:image_picker/image_picker.dart';
import 'package:intl/intl.dart';
import 'package:r4m/locator.dart';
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
    chatService.iAmTyping(recipientId: showOther?.id??"", isTyping: isTyping);
  }


  MatchResponse match = MatchResponse();

  Match? showOther = Match();

  init(MatchResponse matches)async{
    chatService.changeUserInChatToTrue();
    match = matches;
    showOther = userService.user.id == match.initiatorId? match.match: match.initiator;
    getOnlineChats(matches.id??"");
    getChatLocal(matches.id??"");
    chatService.getUndeliveredMessages(matches.id??"");
    getOnlineStatus();
    getOfflineStatus();
    checkUserOnline();
    notifyListeners();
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

  checkUserOnline(){
    Map<String, dynamic> data = {
      "userId": showOther?.id??""
    };
    chatService.socket!.emit('checkUserOnline', data);
  }


  final ScrollController controller = ScrollController();

  _scrollDown() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      controller.animateTo(
        controller.position.maxScrollExtent,
        duration: const Duration(milliseconds: 3),
        curve: Curves.easeOut,
      );
    });
    notifyListeners();
  }

  String formatDateString(String dateString) {
    DateTime date = DateTime.parse(dateString);
    DateTime now = DateTime.now();

    DateTime today = DateTime(now.year, now.month, now.day);
    DateTime yesterday = today.subtract(Duration(days: 1));
    DateTime oneWeekAgo = today.subtract(Duration(days: 7));

    final difference = now.difference(date).inDays;

    if (difference == 0) {
      return 'Today';
    } else if (difference == 1) {
      return 'Yesterday';
    } else if (date.isAfter(oneWeekAgo) && date.isBefore(today)) {
      // If the date is within the past week but not today or yesterday
      return DateFormat('EEEE').format(date);
    } else {
      // If the date is older than a week
      return DateFormat('d MMM, yyyy').format(date);
    }
  }

  List<GetChatResponse> chatResponse = [];

  updateChat (List<GetChatResponse> res)async{
    chatResponse = res;
    List<GetChatResponse> otherList = chatResponse.where((element) => element.senderId != userService.user.id).toList();
    List<GetChatResponse> unViewedChat = otherList.where((element) => element.viewed != true).toList();
    List<String> unread = unViewedChat.map((e) => e.sId??"").toList();
    chatService.markMessagesViewed(messageIds: unread);
  }

  getChatLocal(String matchID)async{
    bool res = await chatService.getChatLocal(matchID);
    if(res){
      await _scrollDown();
    }
    notifyListeners();
  }

  getOnlineChats(String matchID)async{
    startLoader();
    bool res = await chatService.getOnlineChats(matchID);
    stopLoader();
    if(res){
      await _scrollDown();
    }
    notifyListeners();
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

    await chatService.sendMessageChange(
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

      chatService.socket!.emit('sendMessage', datas);

      _scrollDown();

      textController.clear();

    }
  }

  String onlineStatus = "";
  
  getOnlineStatus()async{
    chatService.socket!.on(
      "userOnline", (data) {
        showOther?.id == data.toString()? onlineStatus = "Online":"";
        notifyListeners();
      }
    );
  }

  getOfflineStatus()async{
    chatService.socket!.on(
      "userOffline", (data) {
        showOther?.id == data.toString()? onlineStatus = "Offline":"";
        notifyListeners();
      }
    );
  }

  bool isMatchTyping = false;

  Stream<bool> isUserTyping ()async*{
    chatService.socket!.on('typing', (data)async{
      isMatchTyping = data["typing"];
      notifyListeners();
    });
    yield isMatchTyping;
  }

}