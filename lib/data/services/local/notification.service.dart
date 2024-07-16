import 'dart:io';
import 'dart:ui';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';

Future<void> handleBackgroundMessage(RemoteMessage message) async{

  print("NOTIFICATION RECIEVED");

  NotificationService.handleMessage(message);
}

class NotificationService{

  static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
  FlutterLocalNotificationsPlugin();

  static Future initialize() async {
    await flutterLocalNotificationsPlugin
        .resolvePlatformSpecificImplementation<
        IOSFlutterLocalNotificationsPlugin>()
        ?.requestPermissions(
        alert: true,
        badge: true,
        sound: true,
        provisional: false,
        critical: false
    );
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
    Platform.isIOS? FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage): (){};
    await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
      alert: true, // Required to display a heads up notification
      badge: true,
      sound: true,
    );
    // await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
    //   alert: true, // Required to display a heads up notification
    //   badge: true,
    //   sound: true,
    // );
  }

  // static initializeLocal() async {
  //   FirebaseMessaging.onMessage.listen(handleMessage);
  //   FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
  //   await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
  //     alert: true, // Required to display a heads up notification
  //     badge: true,
  //     sound: true,
  //   );
  // }

  static handleMessage(RemoteMessage? message){
    // print(jsonEncode(message?.notification));
    if (message!=null){
      showBigTextNotification(title: "${message.notification?.title}", body: "${message.notification?.body}");
    }
  }

  static Future showBigTextNotification({var id =0,required String title, required String body,
    var payload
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


// class NotificationService{
//
//   static final FlutterLocalNotificationsPlugin flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//
//   static Future initialize() async {
//     final service = FlutterBackgroundService();
//     await flutterLocalNotificationsPlugin
//         .resolvePlatformSpecificImplementation<
//         IOSFlutterLocalNotificationsPlugin>()
//         ?.requestPermissions(
//         alert: true,
//         badge: true,
//         sound: true,
//         provisional: false,
//         critical: false
//     );
//     var androidInitialize = const AndroidInitializationSettings('mipmap/ic_launcher');
//     var iOSInitialize = DarwinInitializationSettings(
//         requestAlertPermission: true,
//         requestBadgePermission: true,
//         requestCriticalPermission: true,
//         requestSoundPermission: true,
//         onDidReceiveLocalNotification:
//             (int id, String? title, String? body, String? payload) async {
//           showBigTextNotification(title: "$title", body: "$body");
//         }
//     );
//     var initializationsSettings = InitializationSettings(
//         android: androidInitialize,
//         iOS: iOSInitialize
//     );
//
//     if(Platform.isIOS){
//       await service.configure(
//         androidConfiguration: AndroidConfiguration(
//           // this will be executed when app is in foreground or background in separated isolate
//           onStart: onStart,
//
//           // auto start service
//           autoStart: true,
//           isForegroundMode: true,
//
//           notificationChannelId: 'r4m',
//           initialNotificationTitle: 'r4m',
//           initialNotificationContent: '',
//           foregroundServiceNotificationId: 888,
//         ),
//         iosConfiguration: IosConfiguration(
//           // auto start service
//           autoStart: true,
//
//           // this will be executed when app is in foreground in separated isolate
//           onForeground: onStart,
//
//           // you have to enable background fetch capability on xcode project
//           onBackground: onIosBackground,
//         ),
//       );
//     }
//
//     await flutterLocalNotificationsPlugin.initialize(initializationsSettings).whenComplete(() async {
//       await initializeLocal();
//     });
//
//     FirebaseMessaging.onMessage.listen(handleMessage);
//     Platform.isIOS? FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage): (){};
//   }
//
//   static initializeLocal() async {
//     FirebaseMessaging.onMessage.listen(handleMessage);
//     Platform.isIOS? FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage): (){};
//     await FirebaseMessaging.instance.setForegroundNotificationPresentationOptions(
//       alert: true, // Required to display a heads up notification
//       badge: true,
//       sound: true,
//     );
//   }
//
//   static Future<void> handleBackgroundMessage(RemoteMessage message) async{
//     print("NOTIFICATION RECIEVED");
//
//     handleMessage(message);
//   }
//
//   @pragma('vm:entry-point')
//   static Future<bool> onIosBackground(ServiceInstance service) async {
//     WidgetsFlutterBinding.ensureInitialized();
//     DartPluginRegistrant.ensureInitialized();
//
//     FirebaseMessaging.onBackgroundMessage(handleBackgroundMessage);
//
//     // SharedPreferences preferences = await SharedPreferences.getInstance();
//     // await preferences.reload();
//     // final log = preferences.getStringList('log') ?? <String>[];
//     // log.add(DateTime.now().toIso8601String());
//     // await preferences.setStringList('log', log);
//
//     return true;
//   }
//
//   @pragma('vm:entry-point')
//   static void onStart(ServiceInstance service) async {
//     // Only available for flutter 3.0.0 and later
//   }
//
//   static handleMessage(RemoteMessage? message){
//     if (message!=null){
//       print("Receiving message");
//       showBigTextNotification(title: "${message.notification?.title}", body: "${message.notification?.body}");
//     }
//   }
//
//   static Future showBigTextNotification({var id =0,required String title, required String body,
//     var payload
//   } ) async {
//     AndroidNotificationDetails androidPlatformChannelSpecifics =
//     const AndroidNotificationDetails(
//       'r4m', // id
//       'r4m', // title
//       channelDescription: "r4m",
//       playSound: true,
//       icon: 'mipmap/ic_launcher',
//       sound: RawResourceAndroidNotificationSound('sounds'),
//       importance: Importance.max,
//       priority: Priority.high,
//     );
//
//     var not= NotificationDetails(
//         android: androidPlatformChannelSpecifics,
//         iOS: const DarwinNotificationDetails(
//             interruptionLevel: InterruptionLevel.critical,
//             presentAlert: true,
//             presentBadge: true,
//             presentBanner: true,
//             presentList: true,
//             presentSound: true,
//             sound: 'default'
//           // sound: 'sounds.wav'
//         )
//     );
//     await flutterLocalNotificationsPlugin.show(0, title, body, not);
//   }
//
// }

