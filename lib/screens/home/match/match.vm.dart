import '../../base.vm.dart';

class MatchHomeViewModel extends BaseViewModel {

  int initialSelection = 0;
  String initialText = "";

  init(int index){
    initialSelection = index;
    initialText = data[index];
  }

  changeTab(int index){
    initialSelection = index;
    initialText = data[index];
    notifyListeners();
  }

  List<String> data = [
    "Received",
    "Sent"
  ];

}