import 'package:flutter/material.dart';
import 'package:flutterwave_standard/core/flutterwave.dart';
import 'package:flutterwave_standard/models/requests/customer.dart';
import 'package:flutterwave_standard/models/requests/customizations.dart';
import 'package:flutterwave_standard/models/responses/charge_response.dart';
import 'package:e_love_lounge/data/cache/network_config.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';
import 'package:uuid/uuid.dart';

import '../../../data/model/rose-offer-response.dart';
import '../../base.vm.dart';
import 'buy.flower.ui.dart';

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
        packs = res.asRight().packs??[];
        // Sort the list with popular packs first
        packs.sort((a, b) {
          if (b.popular == a.popular) {
            return 0;
          } else if (b.popular == true) {
            return 1;
          } else {
            return -1;
          }
        });
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      debugPrint(err.toString());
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
      debugPrint(err.toString());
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
      }else{
        showCustomToast("Error claiming Gesture assets, try again later");
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
    }
  }

  buyRose({required String transactionID, required int amount})async{
    startLoader();
    try{
      var res = await repository.buyRose(transactionID: transactionID, amount: amount);
      if(res.isRight()){
        await repository.getUser();
        showCustomToast(res.asRight().message??"", success: true);
      }
      debugPrint(packs.length.toString());
      notifyListeners();
      stopLoader();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
    }
  }

  selectPack(Packs pack){
    navigationService.navigateToWidget(BuyFlowerScreen(pack: pack,));
  }

  handlePaymentInitialization(Packs pack) async {
    final Customer customer = Customer(email: userService.user.email??"", phoneNumber: userService.user.phoneNumber??"");
    String uuid = const Uuid().v1();
    final Flutterwave flutterwave = Flutterwave(
        context: navigationService.navigatorKey.currentState!.context,
        publicKey: NetworkConfig.FLW_PUBLIC_KEY,
        currency: "NGN",
        redirectUrl: 'https://google.com',
        txRef: uuid,
        amount: (pack.price??0).toString(),
        customer: customer,
        paymentOptions: "card, payattitude, barter, bank transfer, ussd",
        customization: Customization(title: "Payment for a pack of ${pack.numOfRoses} roses"),
        isTestMode: true
        // isTestMode: this.isTestMode
    );
    try{
      final ChargeResponse response = await flutterwave.charge();
      if(response.success == true){
        chargesResponse = response;
        stopLoader();
        notifyListeners();
        await buyRose(transactionID: response.transactionId??"", amount: pack.numOfRoses??0);
      }else{
        showCustomToast(response.status??"");
      }
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
    }
  }

  ChargeResponse? chargesResponse;

  getLocalPacks()async{
    var res = await repository.getLocalRoseOffer();
    if(res?.packs != null){
      packs = res?.packs??[];

      // Sort the list with popular packs first
      packs.sort((a, b) {
        if (b.popular == a.popular) {
          return 0;
        } else if (b.popular == true) {
          return 1;
        } else {
          return -1;
        }
      });

    }
    debugPrint(packs.length.toString());
    notifyListeners();
  }

}