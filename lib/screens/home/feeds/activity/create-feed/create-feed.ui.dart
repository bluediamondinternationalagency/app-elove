import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/data/cache/palette.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';
import 'package:e_love_lounge/widget/app-button.dart';
import 'package:e_love_lounge/widget/app-card.dart';
import 'package:e_love_lounge/widget/apptexts.dart';
import 'package:e_love_lounge/widget/default-profile-pic.dart';
import 'package:e_love_lounge/widget/text_field.dart';

import '../../../../base.ui.dart';
import 'create-feed.vm.dart';

class CreateFeedScreen extends StatelessWidget {
  const CreateFeedScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<CreateFeedViewModel>(
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            children: [
              Expanded(
                child: AppCard(
                  padding: 20.sp.padA,
                  bordered: true,
                  borderWidth: 1.sp,
                  borderColor: model.totalCharacter < 0? primaryColor:  const Color(0xFFE5DEDE),
                  radius: 16.sp,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      DefaultProfilePic(
                        user: model.userService.user,
                        size: 40.sp,
                      ),
                      7.sp.sbH,
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.start,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            AppText(
                              "What question are you thinking about?",
                              color: const Color(0xFF776767),
                              size: 13.sp,
                            ),
                            10.sp.sbH,
                            TextArea(
                              controller: model.messageController,
                              onChanged: model.onChange,
                              noBoarder: true,
                              autoFocus: true,
                              contentPadding: 0.0.padA,
                              hintColor: const Color(0xFF776767),
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 20.sp, fontWeight: FontWeight.w700, color: const Color(0xFF3B3434)),
                            ),
                          ],
                        )
                      ),
                      16.sp.sbH,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          AppText(
                            "${model.totalCharacter} characters",
                            size: 12.sp,
                            color: const Color(0xFF776767),
                          )
                        ],
                      )
                    ],
                  ),
                ),
              ),
              16.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: "Submit Question",
                onTap: model.messageController.text.trim().isEmpty || model.totalCharacter < 0? null: model.createPost,
              ),
              16.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
