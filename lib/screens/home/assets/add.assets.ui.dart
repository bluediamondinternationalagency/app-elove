import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/price-widget.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../base.ui.dart';
import '../explore/explore.ui.dart';
import 'add.assets.vm.dart';

class AddAssetScreen extends StatelessWidget {
  const AddAssetScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<AddAssetViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: const Text("Assets"),
        ),
        body: ListView(
          padding: EdgeInsets.only(top: 16.sp, left: 16.sp, right: 16.sp),
          children: [
            AppCard(
              backgroundColor: const Color(0xFFF0EBEB),
              bordered:  true,
              heights: 290.sp,
              borderWidth: 1,
              borderColor: const Color(0xFFBFACAC),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  AppText(
                    LocaleData.collectible.convertString(),
                    size: 16.sp,
                    weight: FontWeight.w700,
                    align: TextAlign.center,
                  ),
                  AppText(
                    LocaleData.freeHeartAndWave.convertString(),
                    size: 10.sp,
                    align: TextAlign.center,
                    color: const Color(0xFF3B3434),
                  ),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      AppCard(
                        heights: 97.sp,
                        widths: 97.sp,
                        padding: 10.sp.padA,
                        color: Colors.white,
                        bordered: true,
                        borderWidth: 0.15.sp,
                        borderColor: secondaryColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureCount(count: (model.claimables?.claimableGestures?.wave??0).toString(),),
                            buildSvgPicture(image: AppImages.justWave, size: 29.sp),
                            const AppText("Waves")
                          ],
                        ),
                      ),
                      16.sp.sbW,
                      AppCard(
                        heights: 97.sp,
                        widths: 97.sp,
                        padding: 10.sp.padA,
                        color: Colors.white,
                        bordered: true,
                        borderWidth: 0.15.sp,
                        borderColor: secondaryColor,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            GestureCount(count: (model.claimables?.claimableGestures?.heart??0).toString(),),
                            buildSvgPicture(image: AppImages.justHeart, size: 29.sp),
                            const AppText("Hearts")
                          ],
                        ),
                      ),
                    ],
                  ),
                  AppButton(
                    isLoading: model.isLoading,
                    text: LocaleData.claimCollectible.convertString(),
                    onTap: model.isToday(model.userService.user.gestureOverview?.lastReplenishDate)? null: model.claimOffers,
                  )
                ],
              ),
            ),
            30.sp.sbH,
            AppText(
              LocaleData.specialAssets.convertString(),
              size: 16.sp,
              weight: FontWeight.w700,
              align: TextAlign.center,
            ),
            10.sp.sbH,
            AppText(
              LocaleData.theRose.convertString(),
              size: 10.sp,
              align: TextAlign.center,
            ),
            16.sp.sbH,
            Padding(
              padding: 16.sp.padH,
              child: LayoutBuilder(
                builder: (context, constraint) {
                  double width = constraint.maxWidth - 16.sp;
                  return GridView.builder(
                    shrinkWrap: true,
                    padding: 60.sp.padB,
                    physics: const NeverScrollableScrollPhysics(),
                    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 2,
                      crossAxisSpacing: 16.sp,
                      mainAxisSpacing: 16..sp,
                      childAspectRatio: 1, // Adjust the aspect ratio as needed
                      // Set the itemExtent to fix the height of each item
                      // You may need to adjust the value based on your design
                      mainAxisExtent: (width/2),
                    ),
                    itemCount: model.packs.length,
                    itemBuilder: (_, i){
                      return GestureDetector(
                        onTap: ()=> model.selectPack(model.packs[i]),
                        child: Stack(
                          alignment: Alignment.topCenter,
                          children: [
                            AppCard(
                              margin: 8.sp.padT,
                              color: Colors.white,
                              bordered: true,
                              borderWidth: model.packs[i].popular == true? 3.sp: 0.3.sp,
                              borderColor: model.packs[i].popular == true? primaryColor: secondaryColor,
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
                                        "Pack of ${model.packs[i].numOfRoses??0}",
                                        isBold: true,
                                        size: 12.33.sp,
                                        align: TextAlign.center,
                                      ),
                                      5.sp.sbH,
                                      Row(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        children: [
                                          PriceWidget(
                                            value: model.packs[i].price,
                                            size: 12.33,
                                          ),
                                        ],
                                      )
                                    ],
                                  ))
                                ],
                              ),

                            ),
                            model.packs[i].popular == true? IntrinsicWidth(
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
                            ):0.0.sbW
                          ],
                        ),
                      );
                    }
                  );
                }
              ),
            )
          ],
        ),
      ),
    );
  }
}
