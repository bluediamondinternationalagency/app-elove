import 'package:cupertino_modal_sheet/cupertino_modal_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';

import '../../../data/model/recommendation-response.dart';
import '../../../data/model/user.model.dart';
import '../../../utils/widget_extensions.dart';
import '../../../widget/drawer-appbar.dart';
import '../../base.vm.dart';
import '../profile/profile.home.ui.dart';
import '../profile/setting/setting.ui.dart';
import 'explore.ui.dart';

class ExploreHomeViewModel extends BaseViewModel {
  RecommendationResponse recommendationResponse = RecommendationResponse();
  List<Recommendations> recommendations = [];
  var pageController = PageController(initialPage: 0, viewportFraction: 0.8);

  Breakdown breakdown = Breakdown();

  Recommendations? selectedRecommendations;

  changeRecommendation(int index){
    if(index != recommendations.length){
      selectedRecommendations = recommendations[index];
    }
    notifyListeners();
  }

  init()async{
    breakdown = userService.user.gestureOverview?.breakdown?? breakdown;
    checkCompletion();
    await getRecommendation(page: 1, limit: 500);
  }

  refresh(int index)async{
    getUser();
    getRecommendation(page: 1, limit: 500, index: index);
  }

  checkCompletion() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if((userService.user.basicDetails?.completion??0) < 20){
      showCompleteProfile();
    }
  }

  getRecommendation({int? page, int? limit, int? index}) async {
    startLoader();
    try{
      var res = await repository.getRecommendation(page: page, limit: limit);
      if(res.isRight()){
        recommendationResponse = res.asRight();
        recommendations = recommendationResponse.recommendations??[];
        if(recommendations.isNotEmpty){
          await changeRecommendation(0);
          pageController = PageController(initialPage: index??0, viewportFraction: 0.8);
        }
        stopLoader();
        notifyListeners();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  sendGesture({required String gesture}) async {
    startLoader();
    try{
      var res = await repository.sendGesture(recipientId: selectedRecommendations?.id??"", type: gesture);
      if(res.isRight()){
        int index = recommendations.indexWhere((element) => element.id == selectedRecommendations?.id);
        await refresh(index+1);
        showCustomToast(res.asRight().message??"", success: true,);
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      print(err);
      stopLoader();
      notifyListeners();
    }
  }

  showCompleteProfile() async {
    BuildContext context = navigationService.navigatorKey.currentState!.context;
    showCupertinoModalSheet(
        context: context,
        builder: (_){
          double heights = 550/844;
          return DraggableScrollableSheet(
              initialChildSize: heights,
              snap: true,
              maxChildSize: 0.95,
              snapSizes: [heights, 0.95],
              builder:(_, scroll){
                return Container(
                  decoration: BoxDecoration(
                      color: Theme.of(_).cardColor,
                      borderRadius: const BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      )
                  ),
                  child: Column(
                    children: [
                      SingleChildScrollView(
                        controller: scroll,
                        child: Padding(
                          padding: 16.sp.padA,
                          child: const BottomSheetAppBar(),
                        ),
                      ),
                      Expanded(
                          child: CompleteProfilePopUp(user: userService.user, onTap: goToEdit, height: (((550/844) * MediaQuery.of(context).size.height) - 60.sp),)
                      )
                    ],
                  ),
                );
              }
          );
        }
    );
  }

  goToProfile(){
    navigationService.navigateToWidget(const SettingsScreen()).whenComplete(init);
  }

  goToEdit(){
    navigationService.navigateToWidget(const ProfileHomeScreen()).whenComplete(init);
  }

}