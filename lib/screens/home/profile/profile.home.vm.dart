import '../../base.vm.dart';
import 'advance-profile/advance.profile.home.ui.dart';
import 'edits/basic.profule.edit.ui.dart';
import 'edits/images.upload.ui.dart';

class ProfileHomeViewModel extends BaseViewModel{
  init() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // navigationService.navigateToWidget(const UploadImagesScreen());
    if((userService.user.basicDetails?.uploads?.length??0) < 3){
      navigationService.navigateToWidget(const UploadImagesScreen());
    }
    notifyListeners();
  }

  navigateToEdit()async{
    navigationService.navigateToWidget(const UploadImagesScreen());
  }

  navigateToBasic()async{
    navigationService.navigateToWidget(const ProfileEditScreen()).whenComplete(init);
  }

  navigateToAdvance()async{
    navigationService.navigateToWidget(const AdvanceProfileHomeScreen()).whenComplete(init);
  }

}