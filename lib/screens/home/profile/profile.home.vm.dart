import '../../base.vm.dart';
import 'edits/images.upload.ui.dart';

class ProfileHomeViewModel extends BaseViewModel{
  init() async {
    await Future.delayed(const Duration(milliseconds: 500));
    // navigationService.navigateToWidget(const UploadImagesScreen());
    if((userService.user.basicDetails?.uploads?.length??0) < 3){
      navigationService.navigateToWidget(const UploadImagesScreen());
    }
  }

  navigateToEdit()async{
    navigationService.navigateToWidget(const UploadImagesScreen());
  }

}