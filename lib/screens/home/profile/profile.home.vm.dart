import '../../../data/cache/app-images.dart';
import '../../base.vm.dart';
import 'advance-profile/advance.profile.home.ui.dart';
import 'edits/basic.profule.edit.ui.dart';
import 'edits/images.upload.ui.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';

class ProfileHomeViewModel extends BaseViewModel{
  init() async {
    getUserList();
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

  List<String> myList = [];

  getUserList()async{
    List<String> myTraits = userService.user.advancedDetails?.personalCharacteristics??[];
    List<String> myLanguages =  userService.user.advancedDetails?.languagesSpoken??[];

    var myReligionTitle = userService.user.basicDetails?.religion == null
        ? null
        : religionOptions.firstWhere(
            (element) => element['value'] == (userService.user.basicDetails?.religion ?? "")
    )['title']?.toTitleCase();

    var myLookingFor = userService.user.basicDetails?.prospect == null
        ? null
        : lookingForOptions.firstWhere(
            (element) => element['value'] == (userService.user.basicDetails?.prospect ?? "")
    )['title']?.toTitleCase();

    myList = [
      if(myReligionTitle!=null) myReligionTitle,
      if(myLookingFor!=null) myLookingFor,
      if(userService.user.basicDetails?.profession !=null) (userService.user.basicDetails?.profession??""),
      if(userService.user.basicDetails?.state !=null) (userService.user.basicDetails?.state??""),
      if(userService.user.advancedDetails?.hairColor !=null) (userService.user.advancedDetails?.hairColor??""),
      if(userService.user.advancedDetails?.eyeColor !=null) (userService.user.advancedDetails?.eyeColor??""),
      if(userService.user.advancedDetails?.genotype !=null) (userService.user.advancedDetails?.genotype??""),
      if(userService.user.advancedDetails?.bloodGroup !=null) (userService.user.advancedDetails?.bloodGroup??""),
      if(userService.user.advancedDetails?.maritalStatus !=null) (userService.user.advancedDetails?.maritalStatus??""),
      ...myTraits,
      ...myLanguages,
    ];
    notifyListeners();
  }

}