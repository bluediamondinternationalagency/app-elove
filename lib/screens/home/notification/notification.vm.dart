import 'package:e_love_lounge/locator.dart';

import '../../../data/model/notification-response.dart';
import '../../../data/model/user.model.dart';
import '../../../utils/app_logger.dart';
import '../../base.vm.dart';
import '../bottom.nav.vm.dart';
import '../match/components/recieve-wave.ui.dart';
import '../match/components/sent-wave-profile.ui.dart';

class NotificationViewModel extends BaseViewModel {

  navigateToSenderWave(User user, String type, int index)async{
    navigationService.navigateToWidget(ReceivedWaveScreen(sender: user, type: type, index: index,));
  }

  storeNotificationLengthViewed(int count) async {
    await storageService.storeItem(key: "NotificationCount", value: count.toString());
  }

  navigateToSentRequest(User user, int index)async{
    LoggerForApp.debug("Here");
    navigationService.navigateToWidget(SentProfileView(receivedResponse: user, index: index,));
  }

}