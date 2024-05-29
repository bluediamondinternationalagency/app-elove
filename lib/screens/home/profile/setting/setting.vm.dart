import '../../../base.vm.dart';
import '../profile.home.ui.dart';

class SettingsViewModel extends BaseViewModel {

  navigateToProfile(){
    navigationService.navigateToWidget(const ProfileHomeScreen());
  }

}