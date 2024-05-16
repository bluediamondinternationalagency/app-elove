import 'dart:async';

import 'package:flutter/material.dart';
import 'package:r4m/main.dart';

import '../../../data/cache/app-images.dart';
import '../../../data/repository/repository.service.dart';
import '../../../data/services/local/user.service.dart';
import '../../../locator.dart';
import '../../../utils/widget_extensions.dart';
import '../auth_selector/auth.selector.ui.dart';

class NavScreen extends StatefulWidget {
  const NavScreen({super.key});

  @override
  State<NavScreen> createState() => _NavScreenState();
}

class _NavScreenState extends State<NavScreen> {

  @override
  void initState() {
    init();
    super.initState();
  }

  init() async {
    Timer(const Duration(seconds: 0), () {
      if(locator<UserService>().isUserLoggedIn){
        // if(locator<UserService>().user.user?.verification?.email==false){
        //   navigationService.navigateToAndRemoveUntil(VerifyOTPRoute);
        // }else{
        //   if(locator<UserService>().user.pinSet==true){
        //     /*TODO*/
        //     navigationService.navigateToAndRemoveUntilWidget(const LoginWithPinScreen());
        //   }else{
        //     // CreatePinRoute
        //     navigationService.navigateToAndRemoveUntil(CreatePinRoute);
        //   }
        // }
      }else{
        navigationService.navigateToAndRemoveUntilWidget(const AuthSelectorScreen());
        // navigationService.navigateToWidget(const HomePage());
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height(context),
      width: width(context),
      decoration: const BoxDecoration(
          image: DecorationImage(
              image: AssetImage(AppImages.homeImage),
              fit: BoxFit.fill
          )
      ),
    );
  }
}
