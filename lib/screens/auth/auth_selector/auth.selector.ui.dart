import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../base.ui.dart';
import 'auth.selector.vm.dart';

class AuthSelectorScreen extends StatelessWidget {
  const AuthSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<AuthSelectorViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        body: Container(
          height: height(context),
          width: width(context),
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage(AppImages.homeImage),
              fit: BoxFit.fill
            )
          ),
          child: Container(
            height: height(context),
            width: width(context),
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [Colors.transparent, Color.fromRGBO(50, 0, 0, 0.9)],
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter
              )
            ),
            child: SafeArea(
              bottom: true,
              top: true,
              child: Padding(
                padding: 16.sp.padA,
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppText(
                      LocaleData.welcome.convertString(),
                      size: 39.sp,
                      weight: FontWeight.w700,
                      color: Colors.white,
                    ),
                    AppText(
                      LocaleData.soYouAreReady.convertString(),
                      size: 20.sp,
                      weight: FontWeight.w300,
                      color: Colors.white,
                    ),
                    100.sp.sbH,
                    AppButton(
                      isLoading: false,
                      text: LocaleData.createAnAccount.convertString(),
                      onTap: model.navigateToSignUp,
                    ),
                    5.sp.sbH,
                    AppButton(
                      isLoading: false,
                      text: LocaleData.iHaveAccount.convertString(),
                      onTap: model.navigateToLogin,
                      backGroundColor: Theme.of(context).cardColor,
                      textColor: primaryColor,
                    ),
                    16.sp.sbH,
                    AppText(
                      LocaleData.byCreating.convertString(),
                      align: TextAlign.center,
                      color: Colors.white,
                    ),
                    10.sp.sbH
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
