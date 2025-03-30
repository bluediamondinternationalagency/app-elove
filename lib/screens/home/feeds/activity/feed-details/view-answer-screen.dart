import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jiffy/jiffy.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../../../data/cache/app-images.dart';
import '../../../../../data/cache/palette.dart';
import '../../../../../data/model/get-answer-response.dart';
import '../../../../../data/model/get-feed-response.dart';
import '../../../../../localization/locales.dart';
import '../../../../../widget/app-card.dart';
import '../../../../../widget/apptexts.dart';
import '../../../../../widget/default-profile-pic.dart';

class ViewAnswerScreen extends StatelessWidget {
  final Questions question;
  final Answers answer;
  const ViewAnswerScreen({super.key, required this.question, required this.answer});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: ListView(
        padding: 16.sp.padH,
        children: [
          Hero(
            tag: question.id??"",
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    DefaultProfilePic(
                      user: question.author,
                      size: 40.sp,
                    ),
                    10.sp.sbW,
                    question.author == null?
                    AppText("Ready For Marriage Admin", size: 13.sp, weight: FontWeight.w700,):
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        AppText(question.author?.name??"", size: 13.sp, weight: FontWeight.w700,),
                        Row(
                          children: [
                            SvgPicture.asset(
                              AppImages.materialPoint,
                              width: 13.09.sp,
                              height: 16.36.sp,
                              fit: BoxFit.cover,
                            ),
                            2.sp.sbW,
                            AppText(
                              "${question.author?.materialPoints?.total??0} ${LocaleData.materialPoints.convertString()}",
                              size: 10.sp,
                              color: appPurple,
                            )
                          ],
                        )
                      ],
                    )
                  ],
                ),
                10.sp.sbH,
                AppCard(
                  color: primaryColor,
                  padding: 20.sp.padA,
                  radius: 16.sp,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      AppText(
                        "Question",
                        size: 13.sp,
                        color: Colors.white,
                      ),
                      5.sp.sbH,
                      AppText(
                        question.content??"",
                        size: 20.sp,
                        color: Colors.white,
                        weight: FontWeight.w600,
                      ),
                    ],
                  ),
                )
              ],
            ),
          ),
          10.sp.sbH,
          AppCard(
            padding: 16.sp.padA,
            bordered: true,
            borderWidth: 1.sp,
            borderColor: const Color(0xFFE5DEDE),
            radius: 16.sp,
            child: Hero(
              tag: answer.id??"",
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            DefaultProfilePic(
                              user: answer.author,
                              size: 25.sp,
                            ),
                            10.sp.sbW,
                            AppText(
                              answer.author?.name??"Ready For Marriage Admin",
                              color: const Color(0xFF776767),
                              size: 12.sp,
                              weight: FontWeight.w700,
                            )
                          ],
                        ),
                      ),
                      AppText(
                        Jiffy.parse(answer.createdAt ?? DateTime.now().toString()).fromNow(),
                        size: 8.sp,
                        color: const Color(0xFFBFACAC),
                      )
                    ],
                  ),
                  10.sp.sbH,
                  AppText(
                    answer.content??"",
                    color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
