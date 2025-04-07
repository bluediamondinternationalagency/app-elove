import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:e_love_lounge/screens/home/notification/notification.ui.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../data/model/notification-response.dart';
import '../../utils/app_logger.dart';
import '../base.vm.dart';

class BottomNavigationViewModel extends BaseViewModel {

  onMount(){
    checkFirstTime();
  }

  var tokenController = TextEditingController();


  init({int? initialIndex})async{
    selectedPage = initialIndex??0;
    notifyListeners();
    appCache.initialIndex = selectedPage;
    await getLocalNotification();
    sendToken();
  }

  Future<void> initFirebaseMessaging() async {
    FirebaseMessaging messaging = FirebaseMessaging.instance;
    try {
      String? token = await messaging.getAPNSToken();
      // Handle the token (e.g., send it to your server)
      LoggerForApp.debug('APNS Token: $token');
    } catch (e) {
      LoggerForApp.debug('Error getting APNS token: $e');
    }
  }

  sendToken() async {
    try {
      String? fcmToken = await FirebaseMessaging.instance.getToken();
      LoggerForApp.debug("FCM $fcmToken");
      if(fcmToken!=null){
        var response = await repository.sendToken(fcmToken: fcmToken);

      }
    } catch (e) {
      LoggerForApp.debug('$e');
    }
  }

  int selectedPage = 1;

  void onNavigationItem(index) {
    selectedPage = index;
    notifyListeners();
  }

  List<NotificationResponse> notifications = [];

  getLocalNotification()async{
    var response = await repository.getLocalNotifications();
    if(response?.notifications != null){
      notifications = response?.notifications??[];
      notifications.reversed.toList();
    }
    notifyListeners();
  }

  int unreadNotificationCount = 0;

  Stream<List<NotificationResponse>> getNotifications() async*{
    if (await isConnectedToNetwork()) {
      var response = await repository.getNotification();
      if(response.isRight()){
        notifications = response.asRight();
        notifications.reversed.toList();
        unreadNotificationCount = notifications.length - await getNotificationLengthViewed();
      }
      notifyListeners();
      Future.delayed(const Duration(seconds: 30));
    }
  }

  Future<int> getNotificationLengthViewed() async {
    var res = await storageService.readItem(key: "NotificationCount");
    if(res == null){
      return 0;
    }else{
      return int.tryParse(res)??0;
    }
  }

}