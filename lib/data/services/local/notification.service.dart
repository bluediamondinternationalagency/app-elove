import 'dart:convert';
import 'dart:io';
import 'dart:ui';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:e_love_lounge/data/cache/constants.dart';
import 'package:e_love_lounge/data/model/notification-response.dart' as Not;

import '../../../screens/home/bottom.nav.ui.dart';
import '../../../screens/home/match/components/recieve-wave.ui.dart';
import '../../../utils/app_logger.dart';
import '../../model/notification-response.dart';
import '../../model/user.model.dart';
import '../../repository/repository.service.dart';

Future<void> handleBackgroundMessage(RemoteMessage message) async{

  LoggerForApp.debug("NOTIFICATION RECIEVED");

  NotificationService.handleMessage(message);
}

class NotificationService{

  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future initialize() async {
    PermissionStatus status = await Permission.notification.request();
    if(!status.isGranted){
      if(Platform.isIOS && kDebugMode){}else{
        await openAppSettings();
      }
    }

    bool isAllowed =  await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
        critical: false
    )?? false;
    LoggerForApp.debug("Is notification allowed::: $isAllowed");

    var androidInitialize = const AndroidInitializationSettings('mipmap/ic_launcher');
    var iOSInitialize = DarwinInitializationSettings(
        requestAlertPermission: true,
        requestBadgePermission: true,
        requestCriticalPermission: true,
        requestSoundPermission: true,
        onDidReceiveLocalNotification:
            (int id, String? title, String? body, String? payload) async {
          showBigTextNotification(title: "$title", body: "$body");
        }
    );
    var initializationsSettings = InitializationSettings(
        android: androidInitialize,
        iOS: iOSInitialize
    );

    await flutterLocalNotificationsPlugin.initialize(initializationsSettings);

    FirebaseMessaging.onMessage.listen(handleMessage);
    FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );

    FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
      LoggerForApp.debug("Tapped");
      Not.NotificationResponse response = Not.NotificationResponse.fromJson(jsonDecode(message.data["extraData"]));

      NotificationEntity? notificationEntity = notificationEntityFromString(response.type??"");

      navigateToSenderWave(User user, String type, int index)async{
        navigationService.navigateToWidget(ReceivedWaveScreen(sender: user, type: type, index: index,));
      }

      notificationEntity == NotificationEntity.sent_match_request?
          (){
        cache.matchInitialIndex = 1;
        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
      }:
      response.type == "question_approved"?
          (){
        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 1,));
      }:
      notificationEntity == NotificationEntity.match?
          (){
            cache.matchInitialIndex = 2;
        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
      }:
      notificationEntity == NotificationEntity.received_gesture && response.data?.type == 'wave'?
          ()=> navigateToSenderWave(response.data?.sender??User(), 'wave', 0):
      notificationEntity == NotificationEntity.received_gesture && response.data?.type == 'heart'?
          ()=> navigateToSenderWave(response.data?.sender??User(),'heart', 0):
      notificationEntity == NotificationEntity.received_match_request?
          (){
            cache.matchInitialIndex = 0;
        navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 2,));
      }:(){};

    });

    // FirebaseMessaging.onMessageOpenedApp

  }


  static handleMessage(RemoteMessage? message){
    if (message!=null){
      try{
        Not.NotificationResponse response = Not.NotificationResponse.fromJson(jsonDecode(message.data["extraData"]));
        showBigTextNotification(title: "${response.title}", body: "${response.body}", payload: (message.data["extraData"]??"").toString());
      }catch(err){
        debugPrint(err.toString());
      }
    }
  }

  static Future showBigTextNotification({var id =0,required String title, required String body,
    String? payload
  } ) async {
    AndroidNotificationDetails androidPlatformChannelSpecifics =
    const  AndroidNotificationDetails(
      'r4m', // id
      'r4m', // title
      channelDescription: "r4m",
      playSound: true,
      icon: 'mipmap/ic_launcher',
      sound: RawResourceAndroidNotificationSound('sounds'),
      importance: Importance.max,
      priority: Priority.high,
    );

    var not= NotificationDetails(
        android: androidPlatformChannelSpecifics,
        iOS: const DarwinNotificationDetails(
            interruptionLevel: InterruptionLevel.critical,
            presentAlert: true,
            presentBadge: true,
            presentBanner: true,
            presentList: true,
            presentSound: true,
            sound: 'default'
          // sound: 'sounds.wav'
        )
    );
    await flutterLocalNotificationsPlugin.show(0, title, body,not );
  }

}