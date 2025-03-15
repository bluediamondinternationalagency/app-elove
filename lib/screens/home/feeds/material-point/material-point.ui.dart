import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';
import 'package:e_love_lounge/utils/shimmer_loaders.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/svg_builder.dart';

import '../../../../data/cache/app-images.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'material-point.vm.dart';

class MaterialPointHomeScreen extends StatelessWidget {
  const MaterialPointHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<MaterialPointViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        body: Padding(
          padding: 16.sp.padH,
          child: Column(
            children: [
              AppCard(
                bordered: true,
                borderColor: const Color(0xFFE5DEDE),
                borderWidth: 1.sp,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        AppText(
                          "Material Points",
                          size: 16.sp,
                          weight: FontWeight.w700,
                        ),
                        Container(
                          alignment: Alignment.center,
                          height: 22.36.sp,
                          padding: 4.sp.padH,
                          decoration: BoxDecoration(
                              color: const Color(0xFFDDDDDD),
                              borderRadius: BorderRadius.circular(4.sp)
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(
                                AppImages.materialPoint,
                                width: 13.09.sp,
                                height: 16.36.sp,
                                fit: BoxFit.cover,
                              ),
                              2.sp.sbW,
                              AppText(
                                "${(model.userService.user.materialPoints?.total??0).toStringAsFixed(0)} ${LocaleData.materialPoints.convertString()}",
                                size: 10.sp,
                                weight: FontWeight.w700,
                              )
                            ],
                          ),
                        )
                      ],
                    ),
                    16.sp.sbH,
                    AppText(
                      "Your material points are how we measure your profile.",
                      size: 10.sp,
                      weight: FontWeight.w400,
                    ),
                    16.sp.sbH,
                    SizedBox(
                      height: 163.21.sp,
                      width: width(context),
                      child: !model.isLoading && model.materials.isEmpty?
                      const Center(
                        child: AppText("No Material point available", align: TextAlign.center,),
                      ):
                      model.isLoading && model.materials.isEmpty?
                      ListView.builder(
                          itemCount: 3,
                          // shrinkWrap: true,
                          scrollDirection: Axis.horizontal,
                          itemBuilder: (_, i){
                            return Container(
                              height: 163.21.sp,
                              margin: 17.sp.padR,
                              padding: 10.sp.padA,
                              width: 125.72.sp,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(12.sp),
                                image: DecorationImage(
                                  image: AssetImage(
                                    i%2 == 0? AppImages.purpose: AppImages.romantic
                                  )
                                )
                              ),
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(12.sp),
                                child: const ShimmerCard()
                              ),
                            );
                          }
                      ):
                      ListView.builder(
                        itemCount: model.materials.length,
                        // shrinkWrap: true,
                        scrollDirection: Axis.horizontal,
                        itemBuilder: (_, i){
                          return Container(
                            height: 163.21.sp,
                            margin: 17.sp.padR,
                            padding: 10.sp.padA,
                            width: 125.72.sp,
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12.sp),
                              image: DecorationImage(
                                image: AssetImage(
                                  i%2 == 0? AppImages.purpose: AppImages.romantic
                                )
                              )
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                buildSvgPicture(image: AppImages.materialStar, size: 68.sp),
                                16.sp.sbH,
                                AppText(
                                  model.materials[i].title??"",
                                  color: Colors.white, weight: FontWeight.w700,
                                  align: TextAlign.center,
                                ),
                                AppText(
                                  model.materials[i].description??"",
                                  color: Colors.white,
                                  size: 10.sp,
                                  align: TextAlign.center
                                ),

                              ],
                            ),
                          );
                        }
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
