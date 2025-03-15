import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../localization/locales.dart';
import '../../../../widget/app-button.dart';
import '../../../../widget/app-card.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'profile.edit.vm.dart';

class StateScreen extends StatelessWidget {
  const StateScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<ProfileEditViewModel>(
      onModelReady: (m)=> m.locationInit(),
      notDefaultLoading: true,
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          actions: [
            model.userService.user.basicDetails?.state != null ? InkWell(
              onTap: model.navigateToWork,
              child: Padding(
                padding: 16.sp.padH,
                child: AppText(
                  LocaleData.skip.convertString(), color: primaryColor,
                ),
              ),
            ): 0.0.sbH
          ],
        ),
        body: Padding(
          padding: 16.sp.padA,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                LocaleData.whereAreYouLocated.convertString(),
                size: 16.sp,
                weight: FontWeight.w600,
              ),
              30.sp.sbH,
              Expanded(
                child: Column(
                  children: [
                    DropdownButtonFormField<States?>(
                      menuMaxHeight: height(context)*0.6,
                      style: Theme.of(context).textTheme.bodyMedium,
                      borderRadius: BorderRadius.circular(12),
                      icon: const Icon(Icons.keyboard_arrow_down),
                      value: model.selectedState,
                      items: model.states.map((e) => DropdownMenuItem(
                        value: e,
                        child: Row(
                          children: [
                            Expanded(
                              child: AppText(model.removeLastSixCharacters(e.name??""), style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Satoshi'),),
                            ),
                          ],
                        ),
                      )).toList(),
                      onChanged: model.changeState,
                      isExpanded: true,
                      validator: (val){
                        if(model.selectedState==null){
                          return "Select State";
                        }
                        return null;
                      },
                      dropdownColor: Theme.of(context).colorScheme.secondary,
                      decoration: InputDecoration(
                        errorMaxLines: 3,
                        border: InputBorder.none,
                        isDense: true,
                        hintText: "Select State",
                        hintStyle: Theme.of(context).textTheme.bodyMedium?.copyWith(color: const Color(0xFFD9D9D9)),
                        filled: true,
                        fillColor: Colors.transparent,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
                        focusedBorder: OutlineInputBorder(borderSide: BorderSide(color:successColor, width: 2),
                            borderRadius: BorderRadius.circular(8)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 0.8, color: Theme.of(context).cardColor == Colors.black? Colors.white.withOpacity(0.9) : const Color(0xFF2A2A2A).withOpacity(0.6)),
                            borderRadius: BorderRadius.circular(8)),
                        errorBorder:OutlineInputBorder(
                            borderSide: BorderSide(width: 2, color: errorColor),
                            borderRadius: BorderRadius.circular(8)),
                        errorStyle: const TextStyle(fontSize: 12, fontWeight: FontWeight.w400),
                        focusedErrorBorder:OutlineInputBorder(
                            borderSide: BorderSide(width: 2, color :primaryColor,),
                            borderRadius: BorderRadius.circular(8)),
                        disabledBorder: OutlineInputBorder(
                            borderSide:
                            const BorderSide(color: Colors.transparent, width: 0.8),
                            borderRadius: BorderRadius.circular(8)),
                      ),
                    )
                  ],
                )
              ),
              35.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: LocaleData.continues.convertString(),
                onTap: model.selectedState == null? null: model.submitState,
              ),
              20.sp.sbH
            ],
          ),
        ),
      ),
    );
  }
}
