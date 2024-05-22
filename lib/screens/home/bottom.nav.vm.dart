import 'package:flutter/material.dart';

import '../base.vm.dart';
import 'explore/explore.ui.dart';

class BottomNavigationViewModel extends BaseViewModel {

  List<Widget> pages = [
    ExploreHomeScreen(),
    Scaffold(),
    Scaffold(),
    Scaffold(),
    Scaffold(),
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

}