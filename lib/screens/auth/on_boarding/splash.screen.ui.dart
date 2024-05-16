import 'package:animated_splash_screen/animated_splash_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/data/cache/app-images.dart';
import 'package:r4m/utils/widget_extensions.dart';

import 'nav-screen.dart';


class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedSplashScreen(
        // splash: const FadeAnimation(),
        splash: Padding(
          padding: 20.sp.padH,
          child: Image.asset(
            AppImages.appLogo,
            width: width(context),
            height: (185.02/328.93)* width(context),
            fit: BoxFit.cover,
          ),
        ),
        splashTransition: SplashTransition.scaleTransition,
        curve: Curves.easeIn,
        duration: 3000,
        // splashIconSize: (width(context)-50),
        animationDuration: const Duration(seconds: 2),
        backgroundColor: Theme.of(context).primaryColor,
        nextScreen: const NavScreen(),
      ),
    );;
  }
}
