import 'package:flutter/material.dart';

import '../../base.vm.dart';
import 'activity/activity.ui.dart';
import 'leader-board/leader-board.ui.dart';
import 'material-point/material-point.ui.dart';

class FeedHomeViewModel extends BaseViewModel {

  List<String> data = [
    "Activity",
    "Material Points",
    "Leader Board"
  ];

  int initialSelection = 0;
  String initialText = "";

  changeTab(int index){
    initialSelection = index;
    initialText = data[index];
    notifyListeners();
  }

  init(int index){
    initialSelection = index;
    initialText = data[index];
    notifyListeners();
    appCache.feedInitialIndex = 0;
  }

  List<Widget> screens = [
    const ActivityScreen(),
    const MaterialPointHomeScreen(),
    const LeaderBoardHomeScreen(),
  ];
}