import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_svg/svg.dart';
import 'package:oktoast/oktoast.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import '../utils/widget_extensions.dart';


Widget toast(String message, {bool? success, String? title, String? svgPicture}) {
  return Align(
      alignment: Alignment.topCenter,
      child: SafeArea(
        top: true,
        bottom: false,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Container(
              margin: 16.sp.padH,
              padding: EdgeInsets.symmetric(horizontal: 20.sp, vertical: 14.sp),
              width: double.infinity,
              decoration: BoxDecoration(
                color: !success! ? primaryColor : const Color(0xFF3B3434),
                borderRadius: BorderRadius.circular(12.sp)
              ),
              child: Row(
                children: [
                  SvgPicture.asset(svgPicture?? (success? AppImages.successIcon: AppImages.errorIcon),
                    height: 35.sp,
                    width: 35.sp,
                  ),
                  10.0.sbW,
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        title != null? AppText(
                          title??"",
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w700
                          ),
                        ):0.0.sbW,
                        title != null? 2.sp.sbH :0.0.sbW,
                        AppText(
                          message,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 13.sp,
                            fontWeight: FontWeight.w400
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
}

// styled! ?:

showCustomToast(String message, {bool success = false, num? time, String? title, String? svgPicture}) {

  // toast message
  showToastWidget(
    toast(message, success: success, title: title, svgPicture: svgPicture),
    duration: const Duration(seconds: 4),
    onDismiss: () {},
  );
}