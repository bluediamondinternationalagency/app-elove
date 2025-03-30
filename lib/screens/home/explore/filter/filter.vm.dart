import 'package:flutter/material.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../../data/model/country-res.dart';
import '../../../../data/model/get-filter-response.dart';
import '../../../../utils/app_logger.dart';
import '../../../../utils/snack_message.dart';
import '../../../base.vm.dart';

class FilterViewModel extends BaseViewModel {

  init()async{
    numberOfChildren = List.generate(16, (index) => index.toString());
    getFilters();
    country();
    notifyListeners();
  }

  updateFilter(bool clear) async {
    startLoader();
    try{
      var res = await repository.updateFilter(
        clear: clear,
        traits: selectedTraits,
        hairColor: selectedHairColor,
        eyeColor: selectedEyeColor,
        bodyType: selectedBodyType,
        smallAge: startAge,
        smallWeight: startWeight,
        smallHeight: startHeight,
        bigAge: endAge,
        mustSpeak: languagesController.text.trim(),
        bigWeight: endWeight,
        bigHeight: endHeight,
        genotype: selectedGenotype,
        bloodGroup: selectedBloodGroup,
        skinTone: selectedSkinTone,
        stateOfOrigin: selectedState?.name,
        maritalStatus: selectedMaritalStatus,
        numChildren: children == null? null : num.parse(children??"0").toInt()
      );
      if(res.isRight()){
        if(clear){
          await init();
        }else{
          showCustomToast("Search filter set", success: true);
          stopLoader();
          notifyListeners();
        }

      }else{
        showCustomToast(res.asLeft().message??"");
        stopLoader();
        notifyListeners();
      }
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  int startAge = 18;
  int endAge = 100;

  String? children;

  int startHeight = 50;
  int endHeight = 250;

  int startWeight = 20;
  int endWeight = 300;

  GetFilterResponse? getFilterResponse;

  getFilters() async {
    startLoader();
    try{
      var res = await repository.getFilters();
      if(res.isRight()){
        getFilterResponse = res.asRight();
        onAgeRangeChanged(
          res.asRight().ageRange == null? 18 : int.tryParse((res.asRight().ageRange??"").split("-").first.trim())??0,
          res.asRight().ageRange == null? 100 : int.tryParse((res.asRight().ageRange??"").split("-").last.trim())??0
        );
        onHeightRangeChanged(
            res.asRight().heightRange == null? 50 : int.tryParse((res.asRight().heightRange??"").split("-").first.trim())??0,
            res.asRight().heightRange == null? 250 : int.tryParse((res.asRight().heightRange??"").split("-").last.trim())??0
        );
        onWeightRangeChanged(
            res.asRight().weightRange == null? 20 : int.tryParse((res.asRight().weightRange??"").split("-").first.trim())??0,
            res.asRight().weightRange == null? 300 : int.tryParse((res.asRight().weightRange??"").split("-").last.trim())??0
        );
        selectTrait(res.asRight().personalityTraits??[]);
        changeBodyType(res.asRight().bodyType);
        changeEyeColor(res.asRight().eyeColor);
        changeHairColor(res.asRight().hairColor);
        changeGenotype(res.asRight().genotype);
        changeSkinTone(res.asRight().skinTone);
        onChangeMaritalStatus(res.asRight().maritalStatus);
        changeNumberOfChildren(res.asRight().numChildren == null? null : "${res.asRight().numChildren}");
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      LoggerForApp.debug(err.toString());
      stopLoader();
    }
  }

  List<LgaData> countries = [];
  List<LgaData> states = [];
  LgaData? selectedCountry;
  LgaData? selectedState;

  String? selectedGender;
  String? selectedMaritalStatus;
  String? selectedSkinTone;
  String? selectedBloodGroup;
  String? selectedGenotype;
  String? selectedHairColor;
  String? selectedEyeColor;
  String? selectedBodyType;

  onAgeRangeChanged(num lower, num upper){
    startAge = lower.toInt();
    endAge = upper.toInt();
    notifyListeners();
  }

  selectState(LgaData? val){
    selectedState = val;
    notifyListeners();
  }

  onHeightRangeChanged(num lower, num upper){
    startHeight = lower.toInt();
    endHeight = upper.toInt();
    notifyListeners();
  }

  onWeightRangeChanged(num lower, num upper){
    startWeight = lower.toInt();
    endWeight = upper.toInt();
    notifyListeners();
  }

  changeBloodGroup(String? val){
    selectedBloodGroup = val;
    notifyListeners();
  }

  changeStraits(String traits){
    if(selectedTraits.any((element) => element == traits)){
      selectedTraits.remove(traits);
    }else{
      if(selectedTraits.length == 10){
        showCustomToast("You cannot add more than 10 traits");
      }else{
        selectedTraits.add(traits);
      }
    }
    notifyListeners();
  }

  country()async {
    await getLocalCountry();
    if(countries.isEmpty){
      getCountries();
    }
  }

  getLocalCountry()async{
    var res = await repository.getAllLocalCountries();
    if(res?.data != null){
      countries = res?.data??[];
      LoggerForApp.debug(userService.user.advancedDetails?.countryOfOrigin??"");
      await selectCountry(countries.firstWhere((element) => (element.name??"").toLowerCase().contains("nigeria")));
    }
    debugPrint("LOCAL COUNTRY LENGTH ::::: ${countries.length}");
    notifyListeners();
  }

  getCountries()async{
    startLoader();
    try{
      var res = await repository.getCountries();
      if(res.isRight()){
        countries = res.asRight().data??[];
        LoggerForApp.debug(userService.user.advancedDetails?.countryOfOrigin??"");
        await selectCountry(countries.firstWhere((element) => (element.name??"").toLowerCase().contains("nigeria")));
      }
      debugPrint("SERVER COUNTRY LENGTH ::::: ${countries.length}");
      notifyListeners();
      stopLoader();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
    }
  }

  selectCountry(LgaData? val){
    selectedCountry = val;
    
    getTheState(val!.code??"");
    notifyListeners();
  }

  getTheState(String countyID) async {
    await getLocalStates(countyID);
    if(states.isEmpty){
      getStates(countyID);
    }
  }

  getStates(String countyID)async{
    startLoader();
    try{
      var res = await repository.getStates(countryCode: countyID);
      if(res.isRight()){
        states = res.asRight().data??[];
        if(getFilterResponse?.stateOfOrigin!=null){
          await selectState(states.firstWhere((element) => (element.name??"").toLowerCase() == (getFilterResponse?.stateOfOrigin??"").toLowerCase()));
        }
      }
      notifyListeners();
      stopLoader();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
    }
  }

  getLocalStates(String countyID)async{
    var res = await repository.getAllLocalStates(country: countyID);
    if(res?.data != null){
      states = res?.data??[];
    }
    notifyListeners();
  }

  changeSkinTone(String? val){
    selectedSkinTone = val;
    notifyListeners();
  }

  changeNumberOfChildren(String? val){
    children = val;
    notifyListeners();
  }

  onChangeGender(String? val)async{
    FocusManager.instance.primaryFocus?.unfocus();
    if(val != null){
      selectedGender = val;
      notifyListeners();
      return;
    }
  }

  changeGenotype(String? val){
    selectedGenotype = val;
    notifyListeners();
  }

  onChangeMaritalStatus(String? val)async{
    FocusManager.instance.primaryFocus?.unfocus();
    if(val != null){
      selectedMaritalStatus = val;
      notifyListeners();
      return;
    }
  }

  changeHairColor(String? val){
    selectedHairColor = val;
    notifyListeners();
  }

  changeEyeColor(String? val){
    selectedEyeColor = val;
    notifyListeners();
  }

  changeBodyType(String? val){
    selectedBodyType = val;
    notifyListeners();
  }


  List<String> bodyType = [
    "Skinny",
    "Slim",
    "Average",
    "Thick",
    "Chubby",
  ];

  List<String> eyeColor = [
    "Black",
    "Brown",
    "Green",
    "Hazel",
    "Grey",
  ];

  List<String> hairColor = [
    "Blonde",
    "Brown",
    "Black",
    "Red",
    "White",
  ];

  List<String> genoTypes = [
    "AA",
    "AC",
    "AS",
    "CC",
    "SC",
    "SS",
  ];

  List<String> skinTones = [
    "Fair",
    "Light",
    "Light Medium",
    "Medium",
    "Olive",
    "Tan",
    "Dark",
    "Black",
  ];

  List<String> maritalStatus = [
    "Single",
    "Married",
    "Divorced",
  ];

  List<String> numberOfChildren = [];

  selectTrait(List<String> value) async{
    selectedTraits = value;
    if(value.isEmpty){
      traitsText = null;
    }else{
      traitsText = convertToString(value);
    }
    notifyListeners();
  }

  List<String> languages = [];

  var languagesController = TextEditingController();

  onLanguageChange(String? val)async{
    String input = val??"";
    languages = convertToList(input.trim(),);
    notifyListeners();
  }

  List<String> convertToList(String input) {
    return input.split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  String convertToString(List<String> input) {
    return input.join(', ');
  }

  String? traitsText;



  List<String> selectedTraits = [];

  List<String> traits = [
    "Introvert",
    "Extrovert",
    "Honest",
    "Trustworthy",
    "Relaxed",
    "Out going",
    "Adventurous",
    "Busy",
    "Kind",
    "Thinker",
    "Creative",
    "Lover",
    "Soft",
    "Peaceful",
    "Foodie",
    "Romantic",
    "Spender",
    "Baller",
    "Talkative",
    "Fun",
    "Listener",
    "Protective",
    "Passionate",
    "Caring",
    "Patient",
    "Empathy",
    "Reserved",
    "Purposeful",
    "Reckless",
    "Free-Spirit ",
  ];

  List<String> bloodGroups = [
    "O-",
    "O+",
    "A-",
    "A+",
    "B-",
    "B+",
    "AB-",
    "AB+",
  ];

  List<String> profileType = [
    "Physical Attributes",
    "Personal Traits",
    "Cultural Background and Tribe",
    "Family and Relationship",
  ];

  List<String> gender = [
    "Male",
    "Female"
  ];

}