import '../../base.vm.dart';
import 'edits/images.upload.ui.dart';

class ProfileHomeViewModel extends BaseViewModel{
  init() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // if((userService.user.basicDetails?.uploads?.length??0) < 3){
    //   navigationService.navigateToWidget(const UploadImagesScreen());
    // }
    navigationService.navigateToWidget(const UploadImagesScreen());
  }
}