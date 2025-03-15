import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/services/local/user.service.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/shimmer_loaders.dart';

import '../../../../data/model/match-response.dart';
import '../../../../data/model/sent-match-response.dart';
import '../../../../data/model/user.model.dart';

class MatchView extends StatelessWidget {
  final List<MatchResponse> matchResponses;
  final bool isLoading;
  final Function(MatchResponse) goToMatchDetail;
  const MatchView({
    super.key,
    required this.matchResponses,
    required this.isLoading,
    required this.goToMatchDetail
  });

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

    return !isLoading && matchResponses.isEmpty?
    Center(
      child: AppText(
        "You have no match yet, keep trying",
        size: 15.sp,
        weight: FontWeight.w600,
      ),
    ):
    GridView.builder(
      itemCount: isLoading && matchResponses.isEmpty? 3: matchResponses.length,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16.sp,
          mainAxisSpacing: 16.sp,
          childAspectRatio: 1.5,
          mainAxisExtent: (232/844) * height(context),
        ),
      itemBuilder: (context, i) {
        User? showOther = userService.user.id == matchResponses[i].initiatorId? matchResponses[i].match: matchResponses[i].initiator;

        return isLoading && matchResponses.isEmpty?
        AppCard(
          bordered: true,
          borderWidth: 1.sp,
          padding: 4.sp.padA,
          borderColor: const Color(0xFFE5DEDE),
          child: const ShimmerCard(),
        ):
        AppCard(
          bordered: true,
          borderWidth: 1.sp,
          onTap: ()=> goToMatchDetail(matchResponses[i]),
          padding: 4.sp.padA,
          borderColor: const Color(0xFFE5DEDE),
          child: Column(
            children: [
              Container(
                height: (172/844) * height(context),
                padding: 10.sp.padA,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.sp),
                  image: DecorationImage(
                    image: CachedNetworkImageProvider(
                        showOther?.basicDetails?.profileImage?? showOther?.basicDetails?.uploads?.first??""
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
                        color: const Color(0xFF07C25A),
                        borderRadius: BorderRadius.circular(4.sp)
                      ),
                      child: AppText(
                        "Matched!",
                        size: 11.sp,
                        weight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    )
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    AppText(
                      "${(showOther?.name??"").split(" ").first}, ${calculateAge(showOther?.basicDetails?.dob == null? DateTime.now(): DateTime.parse(showOther?.basicDetails?.dob??""))}"
                    ),
                    AppText(
                      showOther?.basicDetails?.profession??"",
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
