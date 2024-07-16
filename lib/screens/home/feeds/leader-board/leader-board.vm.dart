import 'package:flutter/cupertino.dart';
import 'package:r4m/data/services/local/user.service.dart';

import '../../../../data/cache/app-images.dart';
import '../../../base.vm.dart';
import 'leader-share-screen.dart';

class LeaderBoardViewModel extends BaseViewModel {

  PageController pageController = PageController();

  goToNext(int index){
    pageController.animateToPage(index+1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    // pageController.jumpToPage(index+1);
    notifyListeners();
  }

  goToPrevious(int index){
    pageController.animateToPage(index-1, curve: Curves.easeIn, duration: const Duration(milliseconds: 500));
    notifyListeners();
  }

  List data = [
    {
      "name" : "Giveaway",
      "image" : AppImages.board,
      "description": "Winner gets NGN 2,000,000",
      "startDate": "2024-07-10T12:52:43.066Z",
      "endDate": "2024-07-25T12:52:43.066Z",
      "rankings": [
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg",
          "vote": 370
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
          "vote": 360
        },
        {
          "name": userService.user.name??"",
          "image": userService.user.basicDetails?.profileImage?? userService.user.basicDetails?.uploads?[0]??"",
          "vote": 350
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1310522/pexels-photo-1310522.jpeg",
          "vote": 340
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/697509/pexels-photo-697509.jpeg",
          "vote": 330
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/432059/pexels-photo-432059.jpeg",
          "vote": 320
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/943084/pexels-photo-943084.jpeg",
          "vote": 310
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
          "vote": 300
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1040880/pexels-photo-1040880.jpeg",
          "vote": 290
        },

      ]
    },
    {
      "name" : "Giving",
      "image" : AppImages.award,
      "description": "Winner gets NGN 2,000,000",
      "startDate": "2024-07-10T12:52:43.066Z",
      "endDate": "2024-07-25T12:52:43.066Z",
      "rankings": [
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1704488/pexels-photo-1704488.jpeg",
          "vote": 370
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/415829/pexels-photo-415829.jpeg",
          "vote": 360
        },
        // {
        //   "name": userService.user.name??"",
        //   "image": userService.user.basicDetails?.profileImage?? userService.user.basicDetails?.uploads?[0]??"",
        //   "vote": 350
        // },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1310522/pexels-photo-1310522.jpeg",
          "vote": 340
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/697509/pexels-photo-697509.jpeg",
          "vote": 330
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/432059/pexels-photo-432059.jpeg",
          "vote": 320
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/943084/pexels-photo-943084.jpeg",
          "vote": 310
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/774909/pexels-photo-774909.jpeg",
          "vote": 300
        },
        {
          "name": "Marsha Fisher",
          "image": "https://images.pexels.com/photos/1040880/pexels-photo-1040880.jpeg",
          "vote": 290
        },

      ]
    }

  ];
  
  goToLeaderDetail(int index, Map<String, dynamic> datas)async{
    navigationService.navigateToWidget(LeaderShareScreen(index: index, data: datas));
  }


}