import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../data/cache/app-images.dart';
import '../../../data/cache/palette.dart';
import '../../../data/model/rose-offer-response.dart';
import '../../../widget/app-card.dart';
import '../../../widget/apptexts.dart';
import '../../../widget/price-widget.dart';
import '../../../widget/svg_builder.dart';
import '../../base.ui.dart';
import 'add.assets.vm.dart';

class BuyFlowerScreen extends StatelessWidget {
  final Packs pack;
  const BuyFlowerScreen({super.key, required this.pack});

  @override
  Widget build(BuildContext context) {
    return BaseView<AddAssetViewModel>(
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text(LocaleData.assets.convertString()),
        ),
        body: ListView(
          padding: EdgeInsets.only(top: 16.sp, left: 16.sp, right: 16.sp),
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  height: 145.sp,
                  width: 137.sp,
                  child: Stack(
                    alignment: Alignment.topCenter,
                    children: [
                      AppCard(
                        margin: 8.sp.padT,
                        onTap: (){},
                        color: Colors.white,
                        bordered: true,
                        borderWidth: pack.popular == true? 3.sp: 0.3.sp,
                        borderColor:pack.popular == true? primaryColor: secondaryColor,
                        child: Column(
                          children: [
                            10.sp.sbH,
                            Expanded(child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                buildSvgPicture(image: AppImages.justRose, size: 40.sp),
                                5.sp.sbH,
                                AppText(
                                  "Pack of ${pack.numOfRoses??0}",
                                  isBold: true,
                                  size: 12.33.sp,
                                  align: TextAlign.center,
                                ),
                                5.sp.sbH,
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    PriceWidget(
                                      value: pack.price,
                                      size: 12.33,
                                    ),
                                  ],
                                )
                              ],
                            ))
                          ],
                        ),

                      ),
                      if(pack.popular == true)
                      IntrinsicWidth(
                        child: Container(
                          height: 21.sp,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: primaryColor,
                            borderRadius: BorderRadius.circular(11.sp)
                          ),
                          child: Padding(
                            padding: 10.sp.padH,
                            child: AppText(
                              "Most Popular".toUpperCase(),
                              color: Colors.white,
                              size: 9.sp,
                              isBold: true,
                            ),
                          ),
                        ),
                      )
                    ],
                  ),
                ),
              ],
            ),
            30.sp.sbH,
            AppText(
              LocaleData.selectPaymentMethod.convertString(),
              size: 12.sp,
              weight: FontWeight.w700,
            ),
            20.sp.sbH,
            AppCard(
              bordered: true,
              onTap: ()=> model.handlePaymentInitialization(pack),
              borderColor: const Color(0xFFC5C0BF),
              borderWidth: 1.sp,
              child: Row(
                children: [
                  Image.asset(
                    AppImages.flutterwave,
                    width: 39.sp,
                    height: 25.sp,
                    fit: BoxFit.fill,
                  ),
                  16.sp.sbW,
                  AppText(
                    "${LocaleData.payWith.convertString()}Flutterwave",
                    size: 14.sp,
                    weight: FontWeight.w500,
                    family: 'Satoshi',
                  ),
                ],
              ),
            ),
            20.sp.sbH,
          ],
        ),
      ),
    );
  }
}
