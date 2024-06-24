import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/data/services/web/chat.service.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../locator.dart';
import '../cache/database-keys.dart';
import '../model/check.number.model.dart';
import '../model/country-state-response.dart';
import '../model/default.model.dart';
import '../model/get-chat-response.dart';
import '../model/image-upload-response.dart';
import '../model/login.model.dart';
import '../model/match-response.dart';
import '../model/notification-response.dart';
import '../model/recieved-match-request.dart';
import '../model/recommendation-response.dart';
import '../model/rose-offer-response.dart';
import '../model/sent-match-response.dart';
import '../model/un-match-response.dart';
import '../model/user.model.dart';
import '../model/verify.otp.response.dart';
import '../services/local/storage.service.dart';
import '../services/local/user.service.dart';
import '../services/web/authentication.service.dart';
import '../services/web/explore.service.dart';
import '../services/web/store.service.dart';

UserService _userService = locator<UserService>();
AuthenticationService _auth = locator<AuthenticationService>();
StoreService _storeService = locator<StoreService>();
ExploreService _exploreService = locator<ExploreService>();
NavigationService navigationService = locator<NavigationService>();

class Repository {

  Future<Either<ResModel, ResModel>> signUp({
    required String phoneNumber,
    required String email,
    required String firstName,
    required String lastName,
    required String gender,
    required String password,
  }) async {
    return _auth.signUp(
      phoneNumber: phoneNumber,
      email: email,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      password: password,
    );
  }

  Future<Either<ResModel, LoginResponse>> login({
    required String email,
    required String pin
  }) async {
    var res = await _auth.login(email: email, pin: pin);
    if(res.isRight()){
      _userService.storeToken(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, LoginResponse>> pinLogin({
    required String phoneNumber,
    required String pin
  }) async {
    var res = await _auth.pinLogin(phoneNumber: phoneNumber, pin: pin);
    if(res.isRight()){
      _userService.storeToken(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, ResModel>> verifyOtp({
    required String phoneNumber,
    required String otp
  }) async {
    return await _auth.verifyOtp(phoneNumber: phoneNumber, otp: otp);
  }

  Future<Either<ResModel, ResModel>> verifyEmailOtp({
    required String email,
    required String otp
  }) async {
    return await _auth.verifyEmailOtp(email: email, otp: otp);
  }

  Future<Either<ResModel, ResModel>> verifyForgetPin({
    required String phoneNumber,
    required String otp
  }) async {
    return _auth.verifyForgetPin(phoneNumber: phoneNumber, otp: otp);
  }

  Future<Either<ResModel, RecommendationResponse>> getRecommendation({int? page, int? limit}) async {
    return await _exploreService.getRecommendation(page: page, limit: limit);
  }

  Future<Either<ResModel, ResModel>> forgetPin({
    required String phoneNumber,
    required bool sendToEmail
  }) async {
    return await _auth.forgetPin(phoneNumber: phoneNumber, sendToEmail: sendToEmail);
  }

  Future<Either<ResModel, ResModel>> requestOtpPhone({
    required String phoneNumber,
  }) async {
    return await _auth.requestOtpPhone(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, ResModel>> forgotPasswordEmail({
    required String email,
  }) async {
    return await _auth.forgotPasswordEmail(email: email);
  }

  Future<Either<ResModel, ResModel>> resetForgotPassword({
    required String emailOrPhone,
    required String password,
    required bool isEmail,
  }) async {
    return await _auth.resetForgotPassword(emailOrPhone: emailOrPhone, password: password, isEmail: isEmail);
  }

  Future<Either<ResModel, ResModel>> verifyForgotPassword({
    required String emailOrPhone,
    required String otp,
    required bool isEmail,
  }) async {
    return await _auth.verifyForgotPassword(
      emailOrPhone: emailOrPhone,
      otp: otp,
      isEmail: isEmail
    );
  }

  Future<Either<ResModel, ResModel>> forgotPasswordPhone({
    required String phoneNumber,
  }) async {
    return await _auth.forgotPasswordPhone(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, ResModel>> requestOtp({
    required String email,
  }) async {
    return _auth.requestOtp(email: email);
  }

  Future<Either<ResModel, User>> getUser() async {
    var res = await _auth.getUser();
    if(res.isRight()){
      await _userService.storeUser(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, User>> updateUserObject({
    String? name,
    String? dob,
    String? profession,
    String? state,
    num? longitude,
    num? latitude,
    String? preferredAgeRange,
    num? preferredLocationRadius,
    String? profileImage,
    String? profileAudio,
    String? prospect,
    String? religion,
    String? takeOnReligion,
    List<String>? uploads,
  }) async {
    return await _auth.updateUserObject(
      name: name,
      dob: dob,
      profession: profession,
      state: state,
      longitude: longitude,
      latitude: latitude,
      preferredAgeRange: preferredAgeRange,
      preferredLocationRadius: preferredLocationRadius,
      profileImage: profileImage,
      profileAudio: profileAudio,
      prospect: prospect,
      religion: religion,
      takeOnReligion: takeOnReligion,
      uploads: uploads,
    );
  }

  Future<Either<ResModel, NumberExistsResponse>> checkPhoneNumber({
    required String phoneNumber
  }) async {
    return await _auth.checkPhoneNumber(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, MultipleUploadResponse>> uploadImages({required List<String> images}) async {
    return await _auth.uploadImages(images: images);
  }

  Future<Either<ResModel, SingleUploadResponse>> uploadImage({required String image}) async {
    return await _auth.uploadImage(image: image);
  }

  Future<Either<ResModel, NumberExistsResponse>> checkEmail({required String email}) async {
    return await _auth.checkEmail(email: email);
  }

  Future<Either<ResModel, List<NotificationResponse>>> getNotification() async {
    var res = await _storeService.getNotification();
    if(res.isRight()){
      await storeNotifications(Notifications(notifications: res.asRight()));
    }
    return res;
  }

  Future<Either<ResModel, GetClaimableGesture>> getClaimableOffers() async {
    return await _storeService.getClaimableOffers();
  }

  Future<Either<ResModel, ClaimedGestureResponse>> claimOffers() async {
    return await _storeService.claimOffers();
  }

  Future<Either<ResModel, List<SentMatchResponse>>> getSentMatchResponse() async {
    return await _exploreService.sentMatchResponse();
  }

  Future<Either<ResModel, List<MatchResponse>>> getMatchResponse() async {
    var res = await _exploreService.matchResponse();
    if(res.isRight()){
      storeMatch(res.asRight());
    }
    return res;
  }

  storeMatch(List<MatchResponse> response) async {
    print("Store match");
    await storageService.storeItem(
        key: DbTable.USER_MATCH, value: getMatchResponseDataListToJson(response));
  }

  Future<List<MatchResponse>?> getLocalMatch() async {
    String? data = await storageService.readItem(key: DbTable.USER_MATCH);
    if(data!=null){
      List<MatchResponse> dataResponse =getMatchDataListFromJson(data);
      return dataResponse;
    }else{
      return null;
    }
  }

  Future<Either<ResModel, UnMatchResponse>> unMatch({required String matchId}) async {
    return await _exploreService.unMatch(matchId: matchId);
  }

  Future<Either<ResModel, List<ReceivedMatchResponse>>> getReceivedMatchResponse() async {
    return await _exploreService.receivedMatchResponse();
  }

  Future<Either<ResModel, ResModel>> rejectMatchRequest({required String recipientId}) async {
    return await _exploreService.rejectMatchRequest(recipientId: recipientId);
  }

  Future<Either<ResModel, ResModel>> buyRose({
    required String transactionID,
    required int amount
  }) async {
    return _storeService.buyRose(transactionID, amount);
  }

  Future<Either<ResModel, RosePackResponse>> getRoseOffers() async {
    var res = await _storeService.getRoseOffers();
    if(res.isRight()){
      await storeRoseOffer(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, ResModel>> sendGesture({String? message, required String recipientId, required String type}) async {
    return _exploreService.sendGesture(recipientId: recipientId, type: type, message: message);
  }

  Future<CountryStateData?> getCountriesAndState() async {
    var res = await  _auth.getCountriesAndState();
    if(res?.data != null){
      await storeCountriesAndState(res);
    }
    return res;
  }

  storeCountriesAndState(CountryStateData? response) async {
    print("Store countries");
    await storageService.storeItem(
        key: DbTable.COUNTRY_STATE_TABLE_NAME, value: jsonEncode(response));
  }

  storeNotifications(Notifications response) async {
    await storageService.storeItem(
        key: DbTable.NOTIFICATION_OFFER_KEY, value: jsonEncode(response));
  }

  storeRoseOffer(RosePackResponse response) async {
    print("Store roses");
    await storageService.storeItem(
        key: DbTable.ROSE_OFFER_KEY, value: jsonEncode(response));
  }

  List<GetChatResponse> mergeAndSortChats(
      List<GetChatResponse> chats,
      List<GetChatResponse> responseChat,
      ) {
    final messageMap = <String, GetChatResponse>{};

    // Add existing chats to the map with keys for both sId and tempID
    for (var chat in chats) {
      if (chat.sId != null) {
        messageMap[chat.sId!] = chat;
      }
      if (chat.tempId != null) {
        messageMap[chat.tempId!] = chat;
      }
    }

    // Process response messages, updating or adding messages based on sId or tempID
    for (var newChat in responseChat) {
      if (newChat.sId != null && messageMap.containsKey(newChat.sId!)) {
        // Update existing message with same sId
        messageMap[newChat.sId!] = newChat;
      } else if (newChat.tempId != null && messageMap.containsKey(newChat.tempId!)) {
        // Update existing message with same tempID
        messageMap[newChat.tempId!] = newChat;
      } else if (newChat.sId != null) {
        // Add new message with sId
        messageMap[newChat.sId!] = newChat;
      } else if (newChat.tempId != null) {
        // Add new message with tempID
        messageMap[newChat.tempId!] = newChat;
      }
    }

    // Convert map back to a sorted list
    final mergedChats = messageMap.values.toList();
    mergedChats.sort((a, b) => a.timestamp!.compareTo(b.timestamp!));

    return mergedChats;
  }


  storeChats({required List<GetChatResponse> response, required String matchID}) async {
    print("Store chats for match");

    List<GetChatResponse> chats = await getLocalChatsForMatch(matchID: matchID) ?? [];

    List<GetChatResponse> finalChats = mergeAndSortChats(chats ,response);

    print("FINAL LENGTH:::  ${chats.length}");

    await storageService.storeItem(
        key: DbTable.CHAT_RESPONSE_USER+matchID,
        value: getChatResponseDataListToJson(finalChats)
    );
  }

  Future<Either<ResModel, List<GetChatResponse>>> getChat({required String matchId}) async {
    var res = await  ChatServices.getChat(matchId: matchId);
    if(res.isRight()){
      await storageService.storeItem(
          key: DbTable.CHAT_RESPONSE_USER+matchId,
          value: getChatResponseDataListToJson(res.asRight())
      );
    }
    return res;
  }

  Future<List<GetChatResponse>?> getLocalChatsForMatch({required String matchID}) async {
    String? data = await storageService.readItem(key: DbTable.CHAT_RESPONSE_USER+matchID);
    if(data!=null){
      List<GetChatResponse> dataResponse =getGetChatResponseDataListFromJson(data);
      return dataResponse;
    }else{
      return null;
    }
  }

  Future<RosePackResponse?> getLocalRoseOffer() async {
    String? data = await storageService.readItem(key: DbTable.ROSE_OFFER_KEY);
    print(data);
    if(data!=null){
      RosePackResponse dataResponse = RosePackResponse.fromJson(jsonDecode(data));
      return dataResponse;
    }else{
      return null;
    }
  }

  Future<Notifications?> getLocalNotifications() async {
    String? data = await storageService.readItem(key: DbTable.NOTIFICATION_OFFER_KEY);
    // print(data);
    if(data!=null){
      Notifications dataResponse = Notifications.fromJson(jsonDecode(data));
      return dataResponse;
    }else{
      return null;
    }
  }

  Future<CountryStateData?> getLocalCountriesAndState() async {
    String? data = await storageService.readItem(key: DbTable.COUNTRY_STATE_TABLE_NAME);
    print(data);
    if(data!=null){
      CountryStateData dataResponse = CountryStateData.fromJson(jsonDecode(data));
      return dataResponse;
    }else{
      return null;
    }
  }


}