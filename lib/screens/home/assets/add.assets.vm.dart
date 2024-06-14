import 'package:flutter/material.dart';
import 'package:r4m/utils/dartz.x.dart';
import 'package:r4m/utils/snack_message.dart';

import '../../../data/model/rose-offer-response.dart';
import '../../base.vm.dart';

class AddAssetViewModel extends BaseViewModel {

  bool isToday(String? datetime) {
    DateTime now = DateTime.now();
    DateTime date = DateTime.tryParse(datetime??DateTime.now().toString())?? DateTime.now();
    return date.year == now.year &&
        date.month == now.month &&
        date.day == now.day;
  }

  init(){
    getClaimables();
    getLocalPacks();
    getPacks();
  }

  List<Packs> packs =[];

  getPacks()async{
    startLoader();
    try{
      var res = await repository.getRoseOffers();
      if(res.isRight()){
        packs = res.asRight();
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      print(err);
      stopLoader();
    }
  }

  GetClaimableGesture? claimables;

  getClaimables()async{
    startLoader();
    try{
      var res = await repository.getClaimableOffers();
      if(res.isRight()){
        claimables = res.asRight();
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      print(err);
      stopLoader();
    }
  }

  claimOffers()async{
    startLoader();
    try{
      var res = await repository.claimOffers();
      if(res.isRight()){
        await repository.getUser();
        showCustomToast("Gesture assets claimed successfully", success: true);
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      print(err);
      stopLoader();
    }
  }



  getLocalPacks()async{
    var res = await repository.getLocalRoseOffer();
    if(res?.packs != null){
      packs = res?.packs??[];
    }
    debugPrint(packs.length.toString());
    notifyListeners();
  }

}