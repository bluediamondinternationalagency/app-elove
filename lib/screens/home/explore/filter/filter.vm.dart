import 'package:flutter/material.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../../data/model/country-res.dart';
import '../../../../utils/snack_message.dart';
import '../../../base.vm.dart';

class FilterViewModel extends BaseViewModel {

  init()async{
    numberOfChildren = List.generate(16, (index) => index.toString());
    country();
    notifyListeners();
  }

  int startAge = 18;
  int endAge = 100;

  String? children;

  int startHeight = 50;
  int endHeight = 250;

  int startWeight = 20;
  int endWeight = 300;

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

  onAgeRangeChanged(double lower, double upper){
    startAge = lower.toInt();
    endAge = upper.toInt();
    notifyListeners();
  }

  selectState(LgaData? val){
    selectedState = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  onHeightRangeChanged(double lower, double upper){
    startHeight = lower.toInt();
    endHeight = upper.toInt();
    notifyListeners();
  }

  onWeightRangeChanged(double lower, double upper){
    startWeight = lower.toInt();
    endWeight = upper.toInt();
    notifyListeners();
  }

  changeBloodGroup(String? val){
    selectedBloodGroup = val;
    formKey.currentState!.validate();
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
      print(userService.user.advancedDetails?.countryOfOrigin);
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
        print(userService.user.advancedDetails?.countryOfOrigin);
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
    formKey.currentState!.validate();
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
    formKey.currentState!.validate();
    notifyListeners();
  }

  changeNumberOfChildren(String? val){
    children = val;
    formKey.currentState!.validate();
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
    formKey.currentState!.validate();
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
    formKey.currentState!.validate();
    notifyListeners();
  }

  changeEyeColor(String? val){
    selectedEyeColor = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  changeBodyType(String? val){
    selectedBodyType = val;
    formKey.currentState!.validate();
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
    formKey.currentState!.validate();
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
    formKey.currentState!.validate();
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
    "Biological Characteristics",
    "Personal Characteristics",
    "Culture and tribe",
    "Family and Relationship",
  ];

  List<String> gender = [
    "Male",
    "Female"
  ];

}