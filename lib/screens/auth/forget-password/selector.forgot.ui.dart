import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../data/cache/palette.dart';
import '../../../localization/locales.dart';
import '../../../widget/app-button.dart';
import '../../../widget/app-card.dart';
import '../../../widget/apptexts.dart';
import '../../base.ui.dart';
import 'forgot.password.vm.dart';

class TypeSelectorScreen extends StatelessWidget {
  const TypeSelectorScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ForgotPasswordViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.recoverWith.convertString(),
                size: 16.sp,
                weight: FontWeight.w500,
              ),
              20.sp.sbH,
              Expanded(
                child: ListView.builder(
                    itemCount: model.forgotType.length,
                    itemBuilder: (_, i) {
                      return AppCard(
                        onTap: ()=> model.changeGender(model.forgotType[i]),
                        margin: 4.sp.padV,
                        color: model.selectedForgotType == model.forgotType[i]? primaryColor: disablePrimaryColor,
                        child: AppText(
                          model.forgotType[i].toTitleCase(),
                          color: model.selectedForgotType == model.forgotType[i]? Colors.white: Colors.black87,
                          align: TextAlign.center,
                          weight: FontWeight.w700,
                        ),
                      );
                    }
                ),
              ),
              model.selectedForgotType == null? 0.0.sbH: AppButton(
                isLoading: model.isLoading,
                onTap: model.navigateToPhoneOrEmail,
                text: LocaleData.continues.convertString(),
              ),
              16.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
