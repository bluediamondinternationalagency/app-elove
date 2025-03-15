import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/shimmer_loaders.dart';

import '../../../../data/model/sent-match-response.dart';
import '../../../../data/model/user.model.dart';

class SentMatchView extends StatelessWidget {
  final List<SentMatchResponse> sendResponses;
  final Function(User, int) goToUser;
  final bool isLoading;
  const SentMatchView({super.key, required this.sendResponses, required this.isLoading, required this.goToUser});

  @override
  Widget build(BuildContext context) {

    int calculateAge(DateTime dob) {
      DateTime currentDate = DateTime.now();
      int age = currentDate.year - dob.year;

      // Adjust the age if the current date is before the person's birthday this year
      if (currentDate.month < dob.month ||
          (currentDate.month == dob.month && currentDate.day < dob.day)) {
        age--;
      }

      return age;
    }

    return !isLoading && sendResponses.isEmpty?
    Center(
      child: AppText(
        "No sent request from you yet",
        size: 15.sp,
        weight: FontWeight.w600,
      ),
    ):
    GridView.builder(
      itemCount: isLoading && sendResponses.isEmpty? 3: sendResponses.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.sp,
          mainAxisSpacing: 16.sp,
          childAspectRatio: 1.5,
          mainAxisExtent: (232/844) * height(context),
        ),
      itemBuilder: (context, i) {
        return isLoading && sendResponses.isEmpty?
        AppCard(
          bordered: true,
          borderWidth: 1.sp,
          padding: 4.sp.padA,
          borderColor: const Color(0xFFE5DEDE),
          child: const ShimmerCard(),
        ):
        AppCard(
          onTap: ()=> goToUser(sendResponses[i].recipient??User(), i),
          bordered: true,
          borderWidth: 1.sp,
          padding: 4.sp.padA,
          borderColor: const Color(0xFFE5DEDE),
          child: Column(
            children: [
              Hero(
                tag: sendResponses[i].recipient?.basicDetails?.id??"",
                child: Container(
                  height: (172/844) * height(context),
                  padding: 10.sp.padA,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(12.sp),
                    image: DecorationImage(
                      image: CachedNetworkImageProvider(
                        sendResponses[i].recipient?.basicDetails?.profileImage??sendResponses[i].recipient?.basicDetails?.uploads?.first??""
                      ),
                      fit: BoxFit.cover
                    )
                  ),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        padding: EdgeInsets.symmetric(horizontal: 6.sp, vertical: 3.sp),
                        decoration: BoxDecoration(
                          color: sendResponses[i].rejected == true? const Color(0xFFDD3535) : const Color(0xFFFFB417),
                          borderRadius: BorderRadius.circular(4.sp)
                        ),
                        child: AppText(
                          sendResponses[i].rejected == true?"Rejected":"Pending",
                          size: 11.sp,
                          weight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      )
                    ],
                  ),
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppText(
                      "${(sendResponses[i].recipient?.name??"").split(" ").first}, ${calculateAge(sendResponses[i].recipient?.basicDetails?.dob == null? DateTime.now(): DateTime.parse(sendResponses[i].recipient?.basicDetails?.dob??""))}"
                    ),
                    AppText(
                      sendResponses[i].recipient?.basicDetails?.profession??"",
                      size: 10.sp,
                      color: const Color(0xFF948181),
                    ),
                    10.sp.sbW
                  ],
                ),
              )
            ],
          ),
        );
      },
    );
  }
}
