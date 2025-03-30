import 'package:cupertino_modal_sheet/cupertino_modal_sheet.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../data/cache/app-images.dart';
import '../../../data/model/get-feed-response.dart';
import '../../../data/model/recommendation-response.dart';
import '../../../data/model/user.model.dart';
import '../../../utils/app_logger.dart';
import '../../../utils/widget_extensions.dart';
import '../../../widget/drawer-appbar.dart';
import '../../base.vm.dart';
import '../assets/add.assets.ui.dart';
import '../feeds/activity/feed-details/feed-details.ui.dart';
import '../profile/profile.home.ui.dart';
import '../profile/setting/setting.ui.dart';
import 'explore.ui.dart';
import 'filter/filter.ui.dart';

class ExploreHomeViewModel extends BaseViewModel {
  RecommendationResponse recommendationResponse = RecommendationResponse();
  List<Recommendations> recommendations = [];
  List<GlobalKey<RecommendViewState>> recommendViewKeys = [];
  var pageController = PageController(initialPage: 0, viewportFraction: 0.8);

  var flowerTextController = TextEditingController();

  goToFilter()async{
    navigationService.navigateToWidget(const FilterScreen()).whenComplete(init);
  }

  getFeeds()async{
    try{
      var res = await repository.getAllFeeds();
      if(res.isRight()){
        List<Questions> questionaire = res.asRight().questions??[];
        questions = questionaire.where((q) => q.state == "APPROVED" || (q.state == "SUBMITTED" && q.author?.id == userService.user.id)).toList();
        await getViewedFeed();
      }
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      notifyListeners();
    }
  }

  List<Questions> questions = [];

  goToDetails(Questions question)async{
    navigationService.navigateToWidget(FeedDetailScreen(question: question,)).whenComplete(getViewedFeed);
  }

  num waveCount = 0;
  num heartCount = 0;
  num flowerCount = 0;

  Breakdown breakdown = Breakdown();

  Recommendations? selectedRecommendations;
  GlobalKey<RecommendViewState>? currentRecommendViewKey;

  int currentIndex = 0;

  changeRecommendation(int index){
    currentIndex = index;
    if(index != recommendations.length){
      selectedRecommendations = recommendations[index];
      currentRecommendViewKey = recommendViewKeys[index];
    }
    notifyListeners();
  }

  init()async{
    breakdown = userService.user.gestureOverview?.breakdown?? breakdown;
    waveCount = breakdown.wave??0;
    heartCount = breakdown.heart??0;
    flowerCount = breakdown.rose??0;
    checkCompletion();
    getFeeds();
    await getRecommendation(page: 1, limit: 500);
  }

  List<String> ids = [];

  getViewedFeed() async{
    ids = await repository.getViewedFeed();
    LoggerForApp.debug(ids);
    notifyListeners();
  }


  refresh()async{
    getUser();
    breakdown = userService.user.gestureOverview?.breakdown?? breakdown;
    waveCount = breakdown.wave??0;
    heartCount = breakdown.heart??0;
    flowerCount = breakdown.rose??0;
  }


  checkCompletion() async {
    await Future.delayed(const Duration(milliseconds: 500));
    if((userService.user.basicDetails?.completion??0) < 20){
      showCompleteProfile();
    }
  }

  initializeKeys(int count) {
    recommendViewKeys = List.generate(count, (index) => GlobalKey<RecommendViewState>());
    notifyListeners();
  }

  getRecommendation({int? page, int? limit, int? index}) async {
    startLoader();
    try{
      var res = await repository.getRecommendation(page: page, limit: limit);
      if(res.isRight()){
        recommendationResponse = res.asRight();
        recommendations = recommendationResponse.recommendations??[];
        await initializeKeys(recommendations.length);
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
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  void showEffect(String gesture) {
    switch (gesture) {
      case "heart": {
        currentRecommendViewKey?.currentState?.startHeart();
        heartCount -=1;
        notifyListeners();
      }
      break;
      case "wave": {
        currentRecommendViewKey?.currentState?.startWave();
        waveCount -=1;
        notifyListeners();
      }
      break;
      case "rose": {
        currentRecommendViewKey?.currentState?.startFlower();
        flowerCount -=1;
        notifyListeners();
      }
      break;
      default:
        showCustomToast("Not found");
    }
  }

  bool showFlower = false;
  bool showOutOfInteraction = false;

  startFlower(){
    if(selectedRecommendations != null && flowerCount >0){
      showFlower = true;
      notifyListeners();
    }else{
      startOutOfInteraction();
    }
  }

  startOutOfInteraction(){
    showOutOfInteraction = true;
    notifyListeners();
  }

  stopFlower(){
    showFlower = false;
    notifyListeners();
  }

  jumpTo(int index){
    pageController.jumpToPage(index);
    changeRecommendation(index);
    notifyListeners();
  }

  stopOutOfInteraction(){
    showOutOfInteraction = false;
    notifyListeners();
  }

  sendFlower(String val){
    stopFlower();
    sendGesture(gesture: "rose", message: val);
  }

  sendWave(){
    debugPrint("wave");
    if(waveCount > 0){
      sendGesture(gesture: "wave");
    }else{
      startOutOfInteraction();
    }
  }

  sendHeart(){
    if(heartCount > 0){
      sendGesture(gesture: "heart");
    }else{
      startOutOfInteraction();
    }
  }

  assetsView(int index)async{
    navigationService.navigateToWidget(const AddAssetScreen()).whenComplete(()=>jumpTo(index)).whenComplete(refresh);
  }

  goToAssets(int index)async{
    stopOutOfInteraction();
    navigationService.navigateToWidget(const AddAssetScreen()).whenComplete(()=>jumpTo(index)).whenComplete(refresh);
  }

  onChange(String? val){
    notifyListeners();
  }

  sendGesture({required String gesture, String? message}) async {
    if(selectedRecommendations != null){
      showEffect(gesture);

      startLoader();
      try{
        var res = await repository.sendGesture(recipientId: selectedRecommendations?.id??"", type: gesture, message: message);
        if(res.isRight()){
          int index = recommendations.indexWhere((element) => element.id == selectedRecommendations?.id);
          showCustomToast(res.asRight().message??"", success: true,
              svgPicture: gesture == 'wave'? AppImages.justWave: gesture == 'heart'? AppImages.justHeart: AppImages.justRose
          );
        }else{
          switch (gesture) {
            case "heart": {
              heartCount +=1;
              notifyListeners();
            }
            break;
            case "wave": {
              waveCount +=1;
              notifyListeners();
            }
            break;
            case "rose": {
              flowerCount +=1;
              notifyListeners();
            }
            break;
            default:
              showCustomToast("Not found");
          }
          showCustomToast(res.asLeft().message??"", svgPicture: gesture == 'wave'? AppImages.justWave: gesture == 'heart'? AppImages.justHeart: AppImages.justRose);
        }
        stopLoader();
        notifyListeners();
      }catch(err){
        debugPrint(err.toString());
        stopLoader();
        notifyListeners();
      }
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