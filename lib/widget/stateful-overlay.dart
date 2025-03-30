import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/localization/locales.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';
import 'package:e_love_lounge/widget/text_field.dart';

class OverLayDialog extends StatelessWidget {
  final TextEditingController textEditingController;
  final Function(String) goBack;
  final Function(String?) onChange;
  final VoidCallback stopFlower;
  final bool isLoading;
  const OverLayDialog({
    super.key,
    required this.goBack,
    required this.textEditingController,
    required this.isLoading,
    required this.onChange,
    required this.stopFlower
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: (){
        FocusManager.instance.primaryFocus?.unfocus();
        stopFlower();
      },
      child: Container(
        height: height(context),
        width: width(context),
        color: const Color(0xB2463D3D),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){},
                    child: AppCard(
                      color: Colors.white,
                      margin: 16.sp.padH,
                      child: Column(
                        children: [
                          AppText(
                            LocaleData.sendRoseWithMessage.convertString(),
                            size: 16.sp,
                            weight: FontWeight.w700,
                          ),
                          16.sp.sbH,
                          TextArea(
                            controller: textEditingController,
                            hintText: "Type here",
                            fillColor: const Color(0xFFF0EBEB),
                            onChanged: onChange,
                          ),
                          16.sp.sbH,
                          ElevatedButton(
                            style: ElevatedButton.styleFrom(
                              backgroundColor: textEditingController.text.trim().isEmpty || isLoading ? secondaryColor:  primaryColor
                            ),
                            onPressed: textEditingController.text.trim().isEmpty || isLoading ? null: ()=> goBack(textEditingController.text.trim()),
                            child: Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 8.sp),
                              child: const AppText(
                                "Send Message",
                                color: Colors.white,
                                weight: FontWeight.w700,
                              ),
                            )
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class OutOfInteractionOverLay extends StatelessWidget {
  final VoidCallback closeModal;
  final VoidCallback goToAddInteractions;
  const OutOfInteractionOverLay({
    super.key, required this.closeModal,
    required this.goToAddInteractions
  });

  @override
  Widget build(BuildContext context) {
    List<String> appImages = [AppImages.justWave, AppImages.justHeart, AppImages.justRose];

    return GestureDetector(
      onTap: (){
        FocusManager.instance.primaryFocus?.unfocus();
        // closeModal();
      },
      child: Container(
        height: height(context),
        width: width(context),
        color: const Color(0xB2463D3D),
        child: Column(
          children: [
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  InkWell(
                    onTap: (){},
                    child: AppCard(
                      color: Colors.white,
                      margin: 60.sp.padH,
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              InkWell(
                                onTap: closeModal,
                                child: Container(
                                  width: 30.sp,
                                  height: 30.sp,
                                  decoration: BoxDecoration(
                                      color: primaryColor,
                                      borderRadius: BorderRadius.circular(30.sp)
                                  ),
                                  child: Icon(Icons.close, color: Colors.white, size: 15.sp,),
                                ),
                              )
                            ],
                          ),
                          16.sp.sbH,
                          Container(
                            width: 120.41.sp,
                            height: 42.sp,
                            decoration: BoxDecoration(
                              color: const Color(0xFF3B3434),
                              borderRadius: BorderRadius.circular(30.sp)
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                              children:List.generate(appImages.length, (index) {
                                return Container(
                                  height: 32.8.sp,
                                  width: 32.8.sp,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular((32.8.sp)/2),
                                    color: Colors.white
                                  ),
                                  child: buildSvgPicture(image: appImages[index], size: 28.sp),
                                );
                              }),
                            ),
                          ),
                          11.sp.sbH,
                          Padding(
                            padding: 10.sp.padH,
                            child: AppText(
                              LocaleData.youreOutOvInteraction.convertString(),
                              size: 11.sp,
                              weight: FontWeight.w600,
                              color: const Color(0xFF776767),
                            ),
                          ),
                          16.sp.sbH,
                          Padding(
                            padding: 10.sp.padH,
                            child: ElevatedButton(
                                style: ElevatedButton.styleFrom(
                                  backgroundColor: primaryColor,
                                ),
                                onPressed: goToAddInteractions,
                                child: Padding(
                                  padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 16.sp),
                                  child: const Row(
                                    children: [
                                      Expanded(
                                        child: AppText(
                                          "Get More",
                                          color: Colors.white,
                                          align: TextAlign.center,
                                          weight: FontWeight.w700,
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
