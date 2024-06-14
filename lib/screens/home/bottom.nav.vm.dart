import 'package:flutter/material.dart';
import 'package:r4m/screens/home/notification/notification.ui.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../data/model/notification-response.dart';
import '../base.vm.dart';
import 'explore/explore.ui.dart';

class BottomNavigationViewModel extends BaseViewModel {

  List<Widget> pages = [
    ExploreHomeScreen(),
    Scaffold(),
    Scaffold(),
    Scaffold(),
    NotificationScreen(),
  ];

  onMount(){
    checkFirstTime();
  }


  init({int? initialIndex})async{
    selectedPage = initialIndex??0;
    notifyListeners();
    appCache.initialIndex = selectedPage;
  }

  int selectedPage = 1;

  void onNavigationItem(index) {
    selectedPage = index;
    notifyListeners();
  }

  List<NotificationResponse> notifications = [];

  Stream<List<NotificationResponse>> getNotifications() async*{
    // if (await isConnectedToNetwork()) {
    //   var response = await repository.getNotification();
    //   if(response.isRight()){
    //     notifications = response.asRight();
    //   }
    //   notifyListeners();
    //   Future.delayed(const Duration(seconds: 30));
    // }
  }

}