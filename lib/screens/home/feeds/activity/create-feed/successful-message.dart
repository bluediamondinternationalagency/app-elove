import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../../../data/model/create-post-response.dart';
import '../../../../../widget/app-card.dart';
import '../../../bottom.nav.ui.dart';

class SuccessfulMessage extends StatefulWidget {
  final CreatePostResponse message;
  const SuccessfulMessage({super.key, required this.message});

  @override
  State<SuccessfulMessage> createState() => _SuccessfulMessageState();
}

class _SuccessfulMessageState extends State<SuccessfulMessage> {

  bool isFirst = true;

  goToNext(){
    isFirst = false;
    setState(() {});
  }

  goHome(){
    navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen(initialIndex: 1,));
  }

  @override
  void initState() {
    isFirst = true;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SizedBox(
        width: width(context),
        child: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              150.sp.sbH,
              Container(
                height: 123.sp,
                width: 123.sp,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFFF0EBEB)
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    buildSvgPicture(
                      image: AppImages.sendGreen,
                        size: 70.sp,
                        color: primaryColor
                    ),
                  ],
                ),
              ),
              Expanded(
                child: isFirst? Column(
                  children: [
                    10.sp.sbH,
                    Padding(
                      padding: 45.sp.padH,
                      child: Row(
                        children: [
                          Container(
                            height: 8.sp,
                            width: 8.sp,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF07C25A)
                            ),
                          ),
                          Expanded(child: Container(height: 2.sp, color: Color(0xFF07C25A),)),
                          Container(
                            height: 8.sp,
                            width: 8.sp,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Color(0xFF07C25A)
                            ),
                          ),
                          Expanded(child: Container(height: 2.sp, color: const Color(0xFFBBB7B8),)),
                          Container(
                            height: 8.sp,
                            width: 8.sp,
                            decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                border: Border.all(width: 2.sp, color: const Color(0xFFBBB7B8))
                            ),
                          ),
                        ],
                      ),
                    ),
                    10.sp.sbH,
                    Padding(
                      padding: 25.sp.padH,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          AppText("Submitted", size: 11.sp, color: const Color(0xFF3B3434), weight: FontWeight.w700,),
                          AppText("Under Review", size: 11.sp, color: const Color(0xFF3B3434), weight: FontWeight.w700),
                          AppText("Approved", size: 11.sp, color: const Color(0xFF3B3434), weight: FontWeight.w700),
                        ],
                      ),
                    ),
                    25.sp.sbH,
                    Expanded(
                      child: ListView(
                        children: [
                          AppCard(
                            color: primaryColor,
                            padding: 20.sp.padA,
                            radius: 16.sp,
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                AppText(
                                  "Your Question",
                                  size: 13.sp,
                                  color: Colors.white,
                                ),
                                5.sp.sbH,
                                AppText(
                                  widget.message.content??"What does it mean to be a good husband?",
                                  size: 20.sp,
                                  color: Colors.white,
                                  weight: FontWeight.w600,
                                ),
                              ],
                            ),
                          )
                        ],
                      )
                    )
                  ],
                ): Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      AppText(
                        "Review takes 30 minutes.",
                        size: 16.sp,
                        weight: FontWeight.w700,
                      ),
                      AppText(
                        "We will notify you shortly",
                        size: 13.sp,
                      ),

                    ],
                  ),
                )
              ),
              AppButton(
                isLoading: false,
                onTap: isFirst? goToNext: goHome,
                text: isFirst? "Continue": "Return to feed",
              ),
              10.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
