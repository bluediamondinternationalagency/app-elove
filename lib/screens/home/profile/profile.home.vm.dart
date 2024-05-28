import '../../base.vm.dart';
import 'edits/images.upload.ui.dart';

class ProfileHomeViewModel extends BaseViewModel{
  init() async {
    await Future.delayed(const Duration(milliseconds: 500));
    navigationService.navigateToWidget(const UploadImagesScreen());
    // if((userService.user.basicDetails?.uploads?.length??0) < 3){
    //   navigationService.navigateToWidget(const UploadImagesScreen());
    // }
  }

  int calculateAge(DateTime dob) {
    DateTime currentDate = DateTime.now();
    int age = currentDate.year - dob.year;

    // Adjust the age if the current date is before the person's birthday this year
    if (currentDate.month < dob.month ||
        (currentDate.month == dob.month && currentDate.day < dob.day)) {
      age--;
    }

    return age;
  }


  List<Map<String, String>> lookingForOptions =[
    {
      "title":"Marriage",
      "value":"MARRIAGE",
    },
    {
      "title":"A committed relationship",
      "value":"COMMITTED_RELATIONSHIP",
    },
    {
      "title":"Just a date",
      "value":"DATE",
    },
    {
      "title":"Not sure yet",
      "value":"UNSURE",
    },

  ];

  List<Map<String, String>> takeOnReligionOptions =[
    {
      "title":"It is very important to me",
      "value":"VERY_IMPORTANT",
    },
    {
      "title":"I don’t really mind",
      "value":"DONT_MIND",
    },
    {
      "title":"Not sure yet",
      "value":"UNSURE",
    },
  ];

  List<Map<String, String>> religionOptions =[
    {
      "title":"Christian",
      "value":"CHRISTIANITY",
    },
    {
      "title":"Muslim",
      "value":"ISLAM",
    },
    {
      "title":"Atheist",
      "value":"ATHEIST",
    },
    {
      "title":"Agnostic",
      "value":"AGNOSTIC",
    },
    {
      "title":"Others",
      "value":"OTHERS",
    },
    {
      "title":"I’d rather not say",
      "value":"PREFER_NOT_TO_SAY",
    },

  ];

}