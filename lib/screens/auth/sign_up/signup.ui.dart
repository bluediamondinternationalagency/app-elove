import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';

import '../../../data/cache/palette.dart';
import '../../base.ui.dart';
import 'signup.vm.dart';

class HonestView extends StatelessWidget {
  const HonestView({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<SignUpViewModel>(
      builder: (_, model, them, child)=> Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.honestQuestion.convertString(),
                size: 16.sp,
                weight: FontWeight.w500,
                align: TextAlign.start,
              ),
              30.sp.sbH,
              Expanded(
                child: Material(
                  color: Colors.transparent,
                  child: InkWell(
                    splashColor: model.isHonest? textFieldBorderColor.withOpacity(0.3): successColor.withOpacity(0.3),
                    onTap: model.changeHonest,
                    borderRadius: BorderRadius.circular(16.sp),
                    child: Container(
                      decoration: BoxDecoration(
                        border: Border.all(
                          width: 1.sp,
                          color: model.isHonest? successColor: textFieldBorderColor
                        ),
                        borderRadius: BorderRadius.circular(16.sp)
                      ),
                      alignment: Alignment.center,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          SizedBox(
                            height: height(context),
                            width: width(context),
                            child: Padding(
                              padding: 25.sp.padA,
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.end,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  AppText(
                                    LocaleData.tapCheckMark.convertString(),
                                    size: 13.sp,
                                    align: TextAlign.start,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          SvgPicture.asset(
                            AppImages.checkMarkLarge,
                            color: model.isHonest? null: textFieldBorderColor.withOpacity(0.3),
                          ),
                        ],
                      ),
                    ),
                  ),
                )
              ),
              50.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.isHonest? model.navigateToName: null,
              ),
              20.sp.sbH,
            ],
          ),
        ),
      ),
    );
  }
}
