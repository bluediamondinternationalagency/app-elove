import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:r4m/data/cache/palette.dart';
import 'package:r4m/localization/locales.dart';
import 'package:r4m/utils/string-extensions.dart';
import 'package:r4m/utils/validator.dart';
import 'package:r4m/utils/widget_extensions.dart';
import 'package:r4m/widget/app-button.dart';
import 'package:r4m/widget/app-card.dart';
import 'package:r4m/widget/text_field.dart';

import '../../../../data/model/country-res.dart';
import '../../../../widget/apptexts.dart';
import '../../../base.ui.dart';
import 'advance.profile.home.vm.dart';

class AdvanceProfileHomeScreen extends StatelessWidget {
  const AdvanceProfileHomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BaseView<AdvanceProfileViewModel>(
      notDefaultLoading: true,
      onModelReady: (m)=>m.init(),
      builder: (_, model, theme, child)=> Scaffold(
        appBar: AppBar(
          title: Text(LocaleData.advanceProfile.convertString()),
          centerTitle: true,
        ),
        body: RefreshIndicator(
          onRefresh: ()async => model.getUser(),
          child: Padding(
            padding: 16.sp.padH,
            child: Column(
              children: [
                AdvanceDropDown(
                  value: model.selectedProfileType,
                  items: model.profileType,
                  onChanged: (v)=> model.onChangeType(val: v),
                ),
                16.sp.sbH,
                Expanded(
                  child: ListView(
                    children: [
                      model.selectedProfileType == model.profileType[0]?
                      BioGraphy(
                        model: model
                      ):
                      model.selectedProfileType == model.profileType[1]?
                      TraitsScreen(
                        model: model
                      ):
                      model.selectedProfileType == model.profileType[2]?
                      CultureAndTribe(
                        model: model
                      ):
                      model.selectedProfileType == model.profileType[3]?
                      MaritalAndFamily(
                        model: model
                      ):
                      Column()
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TraitsScreen extends StatelessWidget {
  final AdvanceProfileViewModel model;
  const TraitsScreen({super.key, required this.model});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        10.sp.sbH,
        const AppText(
          "Select your top 10 traits",
          color : Color(0xFF3B3434),
        ),
        20.0.sbH,
        GridView.builder(
          itemCount: model.traits.length,
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 3,
            crossAxisSpacing: 8.sp,
            mainAxisSpacing: 8.sp,
            childAspectRatio: 1.5,
            mainAxisExtent: 53.sp,
          ),
          itemBuilder: (_,i){
            return AppCard(
              onTap: ()=> model.changeStraits(model.traits[i]),
              color: model.selectedTraits.any((element) => element == model.traits[i])? primaryColor: Theme.of(context).colorScheme.secondary,
              borderWidth: 1.sp,
              bordered: true,
              borderColor: model.selectedTraits.any((element) => element == model.traits[i])? primaryColor: Theme.of(context).colorScheme.onPrimary,
              child: AppText(
                model.traits[i],
                color: model.selectedTraits.any((element) => element == model.traits[i])? Colors.white:textColorLightMode,
                align: TextAlign.center,
              ),
            );
          },
        ),
        20.sp.sbH,
        AppButton(
          isLoading: model.isLoading,
          onTap: model.selectedTraits.isNotEmpty? model.sendTraits : null,
          text: "Save and Continue",
        ),
        20.sp.sbH,
      ],
    );
  }
}

class BioGraphy extends StatelessWidget {
  final AdvanceProfileViewModel model;
  const BioGraphy({
    super.key, required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: model.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 10.sp.sbH,
          // const AppText(
          //   "1. Gender",
          //   color : Color(0xFF3B3434),
          // ),
          // 10.0.sbH,
          // GridView.builder(
          //   itemCount: model.gender.length,
          //   physics: const NeverScrollableScrollPhysics(),
          //   shrinkWrap: true,
          //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //     crossAxisCount: 2,
          //     crossAxisSpacing: 16.sp,
          //     mainAxisSpacing: 16.sp,
          //     childAspectRatio: 1.5, // Adjust the aspect ratio as needed
          //     // Set the itemExtent to fix the height of each item
          //     // You may need to adjust the value based on your design
          //     mainAxisExtent: 53.sp,
          //   ),
          //   itemBuilder: (_,i){
          //     return AppCard(
          //       onTap: ()=> model.onChangeGender(model.gender[i]),
          //       color: model.selectedGender == model.gender[i]? primaryColor: Theme.of(context).colorScheme.secondary,
          //       borderWidth: 1.sp,
          //       bordered: true,
          //       borderColor: model.selectedGender == model.gender[i]? primaryColor: Theme.of(context).colorScheme.onPrimary,
          //       child: AppText(
          //         model.gender[i],
          //         color: model.selectedGender == model.gender[i]? Colors.white:textColorLightMode,
          //         align: TextAlign.center,
          //       ),
          //     );
          //   },
          // ),
          // 20.sp.sbH,
          // Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          // 16.sp.sbH,
          // AppTextField(
          //   controller: model.ageController,
          //   inputFormatters: [
          //     FilteringTextInputFormatter.digitsOnly,
          //   ],
          //   onChanged: model.onChange,
          //   hint: "2. Age",
          //   hintText: "Enter your age",
          //   hintColor: const Color(0xFFBFACAC),
          //   validator: (val){
          //     String value = val??"";
          //     if(value.isEmpty){
          //       return "";
          //     }else{
          //       num valueInt = num.parse(value);
          //       if(valueInt < 18){
          //         return "You are too young for this app";
          //       }
          //       return null;
          //     }
          //     return null;
          //   },
          // ),
          // 10.sp.sbH,
          // Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          AppTextField(
            controller: model.heightController,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            onChanged: model.onChange,
            hint: "1. Height",
            hintText: "Height in CM e.g. 170",
            hintColor: const Color(0xFFBFACAC),
            validator: (val){
              String value = val??"";
              if(value.isEmpty){
                return "";
              }
              return null;
            },
          ),
          16.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          AppTextField(
            controller: model.weightController,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            onChanged: model.onChange,
            hint: "2. Weight",
            hintText: "Weight in kg e.g. 73",
            hintColor: const Color(0xFFBFACAC),
            validator: (val){
              String value = val??"";
              if(value.isEmpty){
                return "";
              }
              return null;
            },
          ),
          16.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedHairColor,
            items: model.hairColor,
            onChanged: model.changeHairColor,
            hintText: "3. Hair colour",
            hint: "Select your hair colour",
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedEyeColor,
            items: model.eyeColor,
            onChanged: model.changeEyeColor,
            hintText: "4. Eye colour",
            hint: "Select your eye colour",
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedBodyType,
            items: model.bodyType,
            onChanged: model.changeBodyType,
            hintText: "5. Body Type",
            hint: "Select your body type",
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedGenotype,
            items: model.genoTypes,
            onChanged: model.changeGenotype,
            hintText: "6. Genotype",
            hint: "Select your genotype",
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedBloodGroup,
            items: model.bloodGroups,
            onChanged: model.changeBloodGroup,
            hintText: "7. Blood group",
            hint: "Select your blood group",
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          16.sp.sbH,
          NewDropDownSelect(
            value: model.selectedSkinTone,
            items: model.skinTones,
            onChanged: model.changeSkinTone,
            hintText: "8. Skin tone",
            hint: "Select your skin tone",
          ),
          35.sp.sbH,
          AppButton(
            isLoading: model.isLoading,
            onTap: model.sendBio,
            text: "Save and Continue",
          ),
          35.sp.sbH,
        ],
      ),
    );
  }
}

class MaritalAndFamily extends StatelessWidget {
  final AdvanceProfileViewModel model;
  const MaritalAndFamily({
    super.key, required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: model.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.sp.sbH,
          NewDropDownSelect(
            onChanged: model.onChangeMaritalStatus,
            items: model.maritalStatus,
            hintText: "1. Marital Status",
            hint: "Select",
            value: model.selectedMaritalStatus,
          ),
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          20.sp.sbH,
          AppTextField(
            controller: model.numberOfChildrenController,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            onChanged: model.onChange,
            hint: "2. Number of children",
            hintText: "Enter amount of children",
            hintColor: const Color(0xFFBFACAC),
          ),
          20.sp.sbH,
          AppButton(
            isLoading: model.isLoading,
            onTap: model.selectedMaritalStatus != null? model.sendFamily : null,
            text: "Save and Continue",
          )
        ],
      ),
    );
  }
}

class CultureAndTribe extends StatelessWidget {
  final AdvanceProfileViewModel model;
  const CultureAndTribe({
    super.key, required this.model,
  });

  @override
  Widget build(BuildContext context) {
    return Form(
      key: model.formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          10.sp.sbH,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                "1. Nationality",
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
                  value: model.selectedCountry,
                  items: model.countries.map((e) => DropdownMenuItem(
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
                  onChanged: model.selectCountry,
                  isExpanded: true,
                  validator: (val){
                    if(model.selectedCountry == null){
                      return "Select Country";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    errorMaxLines: 3,
                    border: InputBorder.none,
                    isDense: true,
                    hintText: model.countryLoading? "Loading...": "Select Country",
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
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          20.sp.sbH,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                "2. State of Origin",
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
                    hintText: model.stateLoading? "Loading...": "Select State",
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
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          20.sp.sbH,
          Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AppText(
                "3. Local Gov. Area",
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
                  value: model.selectedLGA,
                  items: model.LGAs.map((e) => DropdownMenuItem(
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
                  onChanged: model.selectLGA,
                  isExpanded: true,
                  validator: (val){
                    if(model.selectedLGA == null){
                      return "Select Local Government";
                    }
                    return null;
                  },
                  decoration: InputDecoration(
                    errorMaxLines: 3,
                    border: InputBorder.none,
                    isDense: true,
                    hintText: model.lGALoading? "Loading...": "Select Local Government",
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
          20.sp.sbH,
          Divider(height: 1.sp, color: Theme.of(context).dividerColor,),
          20.sp.sbH,
          const AppText(
            "4. What languages do your speak?",
            color : Color(0xFF3B3434),
          ),
          20.sp.sbH,
          TextArea(
            controller: model.languagesController,
            hintText: "Use a comma (,) to seperate each langauge",
            validationCallback: emptyValidator,
            onChanged: model.onLanguageChange,
          ),


          // 20.0.sbH,
          // GridView.builder(
          //   itemCount: 2,
          //   physics: const NeverScrollableScrollPhysics(),
          //   shrinkWrap: true,
          //   gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          //     crossAxisCount: 2,
          //     crossAxisSpacing: 8.sp,
          //     mainAxisSpacing: 8.sp,
          //     childAspectRatio: 1.5,
          //     mainAxisExtent: 53.sp,
          //   ),
          //   itemBuilder: (_,i){
          //     return AppCard(
          //       onTap: ()=> model.changeCanSpeakLanguage(i==0? true: false),
          //       color: i==0? (model.canSpeakLanguage == true? primaryColor: Theme.of(context).colorScheme.secondary): model.canSpeakLanguage == false? primaryColor: Theme.of(context).colorScheme.secondary,
          //       borderWidth: 1.sp,
          //       bordered: true,
          //       borderColor: i==0? (model.canSpeakLanguage == true? primaryColor: Theme.of(context).colorScheme.secondary): model.canSpeakLanguage == false? primaryColor: Theme.of(context).colorScheme.secondary,
          //       child: AppText(
          //         i==0? "Yes": "No",
          //         color: i==0? (model.canSpeakLanguage == true? Colors.white:textColorLightMode): model.canSpeakLanguage == false? Colors.white:textColorLightMode,
          //         align: TextAlign.center,
          //       ),
          //     );
          //   },
          // ),
          40.sp.sbH,
          AppButton(
            isLoading: model.isLoading,
            onTap: model.formKey.currentState?.validate() == true ? model.sendNationality : null,
            text: "Save and Continue",
          )
        ],
      ),
    );
  }
}
