import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:multi_select_flutter/dialog/multi_select_dialog_field.dart';
import 'package:multi_select_flutter/util/multi_select_item.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-button.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-res.dart';
import '../../../../widget/apptexts.dart';
import '../../../../widget/text_field.dart';
import '../../../base.ui.dart';
import '../../profile/edits/location.range.ui.dart';
import 'filter.vm.dart';

class FilterScreen extends StatelessWidget {
  const FilterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<FilterViewModel>(
      onModelReady: (m)=> m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: const Text("Explore Filter"),
        ),
        body: Form(
          key: model.formKey,
          child: ListView(
            padding: EdgeInsets.only(left: 16.sp, right: 16.sp, top: 16.sp),
            children: [
              const AppText(
                "Age range",
              ),
              10.0.sbH,
              RangeSliderWidget(
                min: 18,
                max: 120,
                lowerValue: model.startAge.toDouble(),
                upperValue: model.endAge.toDouble(),
                onChanged: model.onAgeRangeChanged,
              ),
              Divider(
                height: 45.sp,
                color: Theme.of(context).dividerColor,
              ),
              const AppText(
                "Height range",
              ),
              10.0.sbH,
              RangeSliderWidget(
                min: 40,
                max: 300,
                lowerValue: model.startHeight.toDouble(),
                upperValue: model.endHeight.toDouble(),
                onChanged: model.onHeightRangeChanged,
                text: " Height (CM)",
              ),
              Divider(
                height: 45.sp,
                color: Theme.of(context).dividerColor,
              ),
              const AppText(
                "Weight range",
              ),
              10.0.sbH,
              RangeSliderWidget(
                min: 10,
                max: 310,
                lowerValue: model.startWeight.toDouble(),
                upperValue: model.endWeight.toDouble(),
                onChanged: model.onWeightRangeChanged,
                text: " Weight (KG)",
              ),
              Divider(
                height: 45.sp,
                color: Theme.of(context).dividerColor,
              ),
              NewDropDownSelect(
                onChanged: model.onChangeMaritalStatus,
                items: model.maritalStatus,
                hintText: "Marital Status",
                hint: "Select",
                value: model.selectedMaritalStatus,
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                onChanged: model.changeNumberOfChildren,
                items: model.numberOfChildren,
                hintText: "Number of kids",
                hint: "Select number of children",
                value: model.children,
                heights: height(context)/2,
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  AppText(
                    "See people from a specific state of origin",
                    color: Theme.of(context).textTheme.bodyMedium?.color,
                    weight: FontWeight.w500,
                  ),
                  20.0.sbH,
                  Container(
                    alignment: Alignment.centerLeft,
                    child: DropdownButtonFormField<LgaData?>(
                      borderRadius: BorderRadius.circular(12),
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                      icon: const Icon(Icons.keyboard_arrow_down),
                      value: model.selectedState,
                      items: model.states.map((e) => DropdownMenuItem(
                        value: e,
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                e.name??"",
                                overflow: TextOverflow.ellipsis,
                                maxLines: 1,
                                softWrap: false,
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 16.sp, fontFamily: 'Aileron'),
                              ),
                            ),
                          ],
                        ),
                      )).toList(),
                      onChanged: model.selectState,
                      isExpanded: true,
                      validator: (val){
                        if(model.selectedState == null){
                          return "Select State";
                        }
                        return null;
                      },
                      decoration: InputDecoration(
                        errorMaxLines: 3,
                        border: InputBorder.none,
                        isDense: true,
                        hintText: model.isLoading || model.states.isEmpty? "Loading...": "Select State",
                        hintStyle: TextStyle(color: Theme.of(context).disabledColor),
                        filled: true,
                        fillColor: Colors.transparent,
                        contentPadding:EdgeInsets.symmetric(horizontal: 16.sp, vertical: 12.sp),
                        focusedBorder: OutlineInputBorder(
                            borderSide: BorderSide(color:successColor, width: 1.sp),
                            borderRadius: BorderRadius.circular(8)),
                        enabledBorder: OutlineInputBorder(
                            borderSide: BorderSide(width: 0.8, color: textFieldBorderColor),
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
                    ),
                  )
                ],
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                onChanged: model.changeNumberOfChildren,
                items: model.numberOfChildren,
                hintText: "Number of kids",
                hint: "Select number of children",
                value: model.children,
                heights: height(context)/2,
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              AppText(
                "Add personality traits (${model.selectedTraits.length})",
                size: 13.5.sp,
                color : Theme.of(context).textTheme.bodyMedium?.color,
                // isBold: true,
                align: TextAlign.start,
                weight: FontWeight.w500,
              ),
              20.0.sbH,
              MultiSelectDialogField<String>(
                items: model.traits.map((trait) => MultiSelectItem<String>(trait, trait)).toList(),
                title: const Text(
                  "Select Items"
                ),
                selectedColor: primaryColor,
                searchable: true,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.sp),
                  border: Border.all(
                    color: textFieldBorderColor,
                    width: 0.8.sp,
                  ),
                ),
                backgroundColor: Theme.of(context).cardColor,
                checkColor: primaryColor,
                buttonIcon: const Icon(
                  Icons.arrow_drop_down,
                ),
                buttonText: Text(
                  "Select Items",
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                onConfirm: model.selectTrait,
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                value: model.selectedHairColor,
                items: model.hairColor,
                onChanged: model.changeHairColor,
                hintText: "Hair colour",
                hint: "Select your hair colour",
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                value: model.selectedEyeColor,
                items: model.eyeColor,
                onChanged: model.changeEyeColor,
                hintText: "Eye colour",
                hint: "Select your eye colour",
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                value: model.selectedBodyType,
                items: model.bodyType,
                onChanged: model.changeBodyType,
                hintText: "Body Type",
                hint: "Select your body type",
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                value: model.selectedGenotype,
                items: model.genoTypes,
                onChanged: model.changeGenotype,
                hintText: "Genotype",
                hint: "Select your genotype",
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              NewDropDownSelect(
                value: model.selectedBloodGroup,
                items: model.bloodGroups,
                onChanged: model.changeBloodGroup,
                hintText: "Blood group",
                hint: "Select your blood group",
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              AppText(
                "Must speak a certain language",
                size: 13.5.sp,
                color : Theme.of(context).textTheme.bodyMedium?.color,
                // isBold: true,
                align: TextAlign.start,
                weight: FontWeight.w500,
              ),
              20.0.sbH,
              TextArea(
                controller: model.languagesController,
                hintText: "Use a comma (,) to seperate each langauge",
                onChanged: model.onLanguageChange,
                hintColor: const Color(0xFFBFACAC),
              ),
              Divider(height: 45.sp, color: Theme.of(context).dividerColor,),
              50.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: "Save Filter",
                onTap: (){},
              ),
              10.sp.sbH,
              AppButton(
                isLoading: model.isLoading,
                text: "Clear",
                backGroundColor: Colors.white,
                textColor: primaryColor,
                onTap: (){},
              ),
              100.sp.sbH,
            ],
          ),
        ),
      ),
    );
  }
}
