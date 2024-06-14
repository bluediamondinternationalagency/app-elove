import 'package:r4m/locator.dart';

import '../../../data/model/notification-response.dart';
import '../../base.vm.dart';
import '../bottom.nav.vm.dart';

class NotificationViewModel extends BaseViewModel {

  List<NotificationResponse> notifications = [];

  Stream<List<NotificationResponse>> getNotifications() async*{
    var response = await repository.getLocalNotifications();
    if(response?.notifications != null){
      notifications = response?.notifications??[];
    }
    notifyListeners();
    yield notifications;
    Future.delayed(const Duration(seconds: 30));
  }

}