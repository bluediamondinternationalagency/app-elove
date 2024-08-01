import 'package:r4m/locator.dart';

import '../../../data/model/notification-response.dart';
import '../../../data/model/user.model.dart';
import '../../base.vm.dart';
import '../bottom.nav.vm.dart';
import '../match/components/recieve-wave.ui.dart';

class NotificationViewModel extends BaseViewModel {

  navigateToSenderWave(User user, String type, int index)async{
    navigationService.navigateToWidget(ReceivedWaveScreen(sender: user, type: type, index: index,));
  }

  storeNotificationLengthViewed(int count) async {
    await storageService.storeItem(key: "NotificationCount", value: count.toString());
  }

}