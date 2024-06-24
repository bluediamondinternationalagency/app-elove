import 'package:flutter/material.dart';
import 'package:r4m/screens/home/notification/notification.ui.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../data/model/notification-response.dart';
import '../../data/services/web/chat.service.dart';
import '../base.vm.dart';
import 'explore/explore.ui.dart';
import 'match/match.ui.dart';

class BottomNavigationViewModel extends BaseViewModel {

  onMount(){
    checkFirstTime();
  }


  init({int? initialIndex})async{
    selectedPage = initialIndex??0;
    notifyListeners();
    appCache.initialIndex = selectedPage;
    await getLocalNotification();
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
    }
    notifyListeners();
  }

  Stream<List<NotificationResponse>> getNotifications() async*{
    if (await isConnectedToNetwork()) {
      var response = await repository.getNotification();
      if(response.isRight()){
        notifications = response.asRight();
      }
      notifyListeners();
      Future.delayed(const Duration(seconds: 30));
    }
  }

}