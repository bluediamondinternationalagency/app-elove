import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_spinkit/flutter_spinkit.dart';
import 'package:flutter_svg/svg.dart';
import 'package:jiffy/jiffy.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../../../data/cache/app-images.dart';
import '../../../../../data/cache/palette.dart';
import '../../../../../data/model/get-feed-response.dart';
import '../../../../../data/model/user.model.dart';
import '../../../../../localization/locales.dart';
import '../../../../../utils/shimmer_loaders.dart';
import '../../../../../widget/app-card.dart';
import '../../../../../widget/apptexts.dart';
import '../../../../../widget/default-profile-pic.dart';
import '../../../../base.ui.dart';
import 'feed-details.vm.dart';

class FeedDetailScreen extends StatelessWidget {
  final Questions question;
  const FeedDetailScreen({super.key, required this.question});

  @override
  Widget build(BuildContext context) {
    return BaseView<FeedDetailViewModel>(
      onModelReady: (m)=> m.init(question.id??""),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Column(
          children: [
            Expanded(
              child: ListView(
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
                  !model.isLoading && model.answers.isEmpty? SizedBox(
                    width: width(context),
                    height: height(context) * 0.4,
                    child: Center(
                      child: AppText(
                        "No answer to this question\nBe the first to answer",
                        size: 15.sp,
                        align: TextAlign.center,
                        color: Theme.of(context).textTheme.bodyMedium!.color!.withOpacity(0.6),
                      ),
                    ),
                  ): model.isLoading && model.answers.isEmpty?
                  ListView.builder(
                      itemCount: 3,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (_, i){
                        return AppCard(
                          heights: 150.sp,
                          margin: 16.sp.padB,
                          bordered: true,
                          borderWidth: 1.sp,
                          borderColor: Theme.of(context).dividerColor,
                          child: const ShimmerCard(),
                        );
                      }
                  ):
                  ListView.builder(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: model.answers.length,
                    itemBuilder: (_, i){
                      return InkWell(
                        onTap: ()=> model.goToAnswer(question, model.answers[i]),
                        child: Hero(
                          tag: model.answers[i].id??"",
                          child: Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 16.sp,
                              vertical: 16.sp
                            ),
                            decoration: BoxDecoration(
                              border: Border(
                                bottom: BorderSide(
                                  color: const Color(0x5A535366),
                                  width: 0.4.sp,
                                ),
                              ),
                            ),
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
                                            user: model.answers[i].author,
                                            size: 25.sp,
                                          ),
                                          10.sp.sbW,
                                          AppText(
                                            model.answers[i].author?.name??"Ready For Marriage Admin",
                                            color: const Color(0xFF776767),
                                            size: 12.sp,
                                            weight: FontWeight.w700,
                                          )
                                        ],
                                      ),
                                    ),
                                    AppText(
                                      Jiffy.parse(model.answers[i].createdAt ?? DateTime.now().toString()).fromNow(),
                                      size: 8.sp,
                                      color: const Color(0xFFBFACAC),
                                    )
                                  ],
                                ),
                                10.sp.sbH,
                                AppText(
                                  model.answers[i].content??"",
                                  color: Theme.of(context).textTheme.bodyMedium?.color?.withOpacity(0.8),
                                )
                              ],
                            ),
                          ),
                        ),
                      );
                    }
                  ),
                  30.sp.sbH
                ],
              )
            ),
            Container(
              padding: EdgeInsets.only(
                top: 20.sp,
                left: 30.sp,
                right: 30.sp,
                bottom: 20.sp
              ),
              decoration: BoxDecoration(
                border: Border(
                  top: BorderSide(
                    color: const Color(0x5A535366),
                    width: 0.4.sp,
                  ),
                ),
              ),
              child: Form(
                key: model.formKey,
                child: Column(
                  children: [
                    Stack(
                      alignment: Alignment.center,
                      children: [
                        AppTextField(
                          contentPadding: EdgeInsets.all(16.sp),
                          radius: 16.sp,
                          controller: model.msgController,
                          hintText: "Post your Answer",
                          hintColor: const Color(0xFF948181),
                          onChanged: model.onChanged,
                          validator: (val){
                            if(model.msgController.text.trim().isEmpty){
                              return "";
                            }else if(model.totalCharacter < 0){
                              return "";
                            }
                            return null;
                          },
                          suffixIcon: model.msgController.text.trim().isNotEmpty? null:
                          Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              GestureDetector(
                                child: Container(
                                  height: 35.sp,
                                  alignment: Alignment.center,
                                  margin: 5.sp.padR,
                                  width: 35.sp,
                                  decoration: BoxDecoration(
                                    shape: BoxShape.circle,
                                    color: Theme.of(context).primaryColor,
                                  ),
                                  child: buildSvgPicture(image: AppImages.send, size: 15.sp, color: Colors.white),
                                ),
                              ),
                            ],
                          ),
                        ),
                        model.isLoading ?
                        SpinKitThreeBounce(
                          size: 30,
                          itemBuilder: (context, index) {
                            return DecoratedBox(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(15),
                                color: index.isEven
                                    ? const Color(0xFF814309)
                                    : const Color(0xFFDCDFFF),
                              ),
                            );
                          },
                        ) :
                        0.0.sbW
                      ],
                    ),
                    model.msgController.text.trim().isEmpty || model.isLoading? 0.0.sbW: Padding(
                      padding: 13.sp.padT,
                      child: Row(
                        children: [
                          AppCard(
                            expandable: true,
                            onTap: model.formKey.currentState?.validate() == true? ()=> model.sendMessage(question.id??"") : null,
                            padding: 0.0.padA,
                            widths: 71.sp,
                            heights: 35.sp,
                            radius: 20.sp,
                            backgroundColor: primaryColor,
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                buildSvgPicture(image: AppImages.send, size: 15.sp, color: Colors.white),
                                3.sp.sbW,
                                AppText("Submit", color: Colors.white, weight: FontWeight.w500, size: 10.sp,)
                              ],
                            ),
                          ),
                          10.sp.sbW,
                          AppText(
                            "${model.totalCharacter} ${model.totalCharacter > 1? "Characters" : "Character"}",
                            size: 10.sp,
                            color: model.totalCharacter < 0? primaryColor: const Color(0xFF948181),
                          )
                        ],
                      ),
                    )
                  ],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
