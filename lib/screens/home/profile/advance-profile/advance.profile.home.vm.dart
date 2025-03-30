import 'package:flutter/cupertino.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/snack_message.dart';

import '../../../../data/model/country-res.dart';
import '../../../../utils/app_logger.dart';
import '../../../base.vm.dart';

class AdvanceProfileViewModel extends BaseViewModel{

  var ageController = TextEditingController();
  var heightController = TextEditingController();
  var weightController = TextEditingController();
  var languagesController = TextEditingController();
  var numberOfChildrenController = TextEditingController();

  List<String> convertToList(String input) {
    return input.split(',')
        .map((e) => e.trim())
        .where((e) => e.isNotEmpty)
        .toList();
  }

  String convertToString(List<String> input) {
    return input.join(', ');
  }

  List<String> languages = [];
  List<LgaData> countries = [];
  List<LgaData> states = [];
  List<LgaData> LGAs = [];

  LgaData? selectedCountry;
  LgaData? selectedState;
  LgaData? selectedLGA;

  bool? canSpeakLanguage;

  changeCanSpeakLanguage(bool val){
    canSpeakLanguage = val;
    notifyListeners();
  }

  selectCountry(LgaData? val){
    selectedCountry = val;
    formKey.currentState!.validate();
    clearState();
    getTheState(val!.code??"");
    notifyListeners();
  }

  selectState(LgaData? val){
    selectedState = val;
    formKey.currentState!.validate();
    clearLGA();
    getTheLGA(val!.code??"");
    notifyListeners();
  }

  selectLGA(LgaData? val){
    selectedLGA = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  init()async{
    onChangeType(index: 0);
    getData();
    await country();
    // locationFromUser();
  }

  getData()async{
    selectedTraits = userService.user.advancedDetails?.personalCharacteristics??[];
    selectedMaritalStatus = userService.user.advancedDetails?.maritalStatus;
    selectedSkinTone = userService.user.advancedDetails?.skinTone;
    selectedHairColor = userService.user.advancedDetails?.hairColor;
    selectedEyeColor = userService.user.advancedDetails?.eyeColor;
    selectedBodyType = userService.user.advancedDetails?.bodyType;
    selectedGenotype = userService.user.advancedDetails?.genotype;
    selectedBloodGroup = userService.user.advancedDetails?.bloodGroup;
    if(userService.user.advancedDetails?.languagesSpoken != null){
      languagesController = TextEditingController(text: convertToString(userService.user.advancedDetails?.languagesSpoken??[]));
      languages = userService.user.advancedDetails?.languagesSpoken??[];
    }
    numberOfChildrenController = userService.user.advancedDetails?.numChildren ==null? TextEditingController(): TextEditingController(text: "${userService.user.advancedDetails?.numChildren}");
    heightController = userService.user.advancedDetails?.height ==null? TextEditingController(): TextEditingController(text: "${userService.user.advancedDetails?.height}");
    weightController = userService.user.advancedDetails?.weight ==null? TextEditingController(): TextEditingController(text: "${userService.user.advancedDetails?.weight}");
    LoggerForApp.debug(selectedTraits.toString());
    notifyListeners();
  }

  bool countryLoading = false;
  changeCountryLoader()async{
    countryLoading = !countryLoading;
    notifyListeners();
  }

  bool stateLoading = false;
  changeStateLoader()async{
    stateLoading = !stateLoading;
    notifyListeners();
  }

  bool lGALoading = false;
  changeLGALoader()async{
    lGALoading = !lGALoading;
    notifyListeners();
  }

  country()async {
    await getLocalCountry();
    if(countries.isEmpty){
      getCountries();
    }
  }

  clearState(){
    states.clear();
    selectedState = null;
    notifyListeners();
    clearLGA();
  }

  clearLGA(){
    LGAs.clear();
    selectedLGA = null;
    notifyListeners();
  }

  getLocalCountry()async{
    var res = await repository.getAllLocalCountries();
    if(res?.data != null){
      countries = res?.data??[];
      LoggerForApp.debug(userService.user.advancedDetails?.countryOfOrigin??"");
      if(userService.user.advancedDetails?.countryOfOrigin!=null && countries.isNotEmpty){
        await selectCountry(countries.firstWhere((element) => element.name == userService.user.advancedDetails?.countryOfOrigin));
      }
    }
    debugPrint("LOCAL COUNTRY LENGTH ::::: ${countries.length}");
    notifyListeners();
  }

  getCountries()async{
    changeCountryLoader();
    try{
      var res = await repository.getCountries();
      if(res.isRight()){
        countries = res.asRight().data??[];
        LoggerForApp.debug(userService.user.advancedDetails?.countryOfOrigin??"");
        if(userService.user.advancedDetails?.countryOfOrigin!=null && countries.isNotEmpty){
          await selectCountry(countries.firstWhere((element) => element.name == userService.user.advancedDetails?.countryOfOrigin));
        }
      }
      debugPrint("SERVER COUNTRY LENGTH ::::: ${countries.length}");
      notifyListeners();
      changeCountryLoader();
    }catch(err){
      debugPrint(err.toString());
      changeCountryLoader();
    }
  }

  getTheState(String countyID) async {
    await getLocalStates(countyID);
    if(states.isEmpty){
      getStates(countyID);
    }
  }

  getLocalStates(String countyID)async{
    var res = await repository.getAllLocalStates(country: countyID);
    if(res?.data != null){
      states = res?.data??[];
      if(userService.user.advancedDetails?.stateOfOrigin!=null && states.isNotEmpty){
        await selectState(states.firstWhere((element) => element.name == userService.user.advancedDetails?.stateOfOrigin));
      }
    }else{
      clearState();
    }
    notifyListeners();
  }

  getStates(String countyID)async{
    changeStateLoader();
    try{
      var res = await repository.getStates(countryCode: countyID);
      if(res.isRight()){
        states = res.asRight().data??[];
        if(userService.user.advancedDetails?.stateOfOrigin!=null && states.isNotEmpty){
          await selectState(states.firstWhere((element) => element.name == userService.user.advancedDetails?.stateOfOrigin));
        }
      }
      notifyListeners();
      changeStateLoader();
    }catch(err){
      debugPrint(err.toString());
      changeStateLoader();
    }
  }

  getTheLGA(String stateCode) async {
    await getLocalLGA(stateCode);
    if(LGAs.isEmpty){
      getLGA(stateCode);
    }
  }

  getLocalLGA(String stateCode)async{
    var res = await repository.getAllLocalLGAs(state: stateCode);
    if(res?.data != null){
      LGAs = res?.data??[];
      if(userService.user.advancedDetails?.localGovArea!=null && LGAs.isNotEmpty){
        await selectLGA(LGAs.firstWhere((element) => element.name == userService.user.advancedDetails?.localGovArea));
      }
    }else{
      clearLGA();
    }
    notifyListeners();
  }

  getLGA(String stateCode)async{
    changeLGALoader();
    try{
      var res = await repository.getLGAs(stateCode: stateCode);
      if(res.isRight()){
        LGAs = res.asRight().data??[];
        if(userService.user.advancedDetails?.localGovArea!=null && LGAs.isNotEmpty){
          await selectLGA(LGAs.firstWhere((element) => element.name == userService.user.advancedDetails?.localGovArea));
        }
      }
      notifyListeners();
      changeLGALoader();
    }catch(err){
      debugPrint(err.toString());
      changeLGALoader();
    }
  }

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

  String? selectedBodyType;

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

  String? selectedEyeColor;

  changeEyeColor(String? val){
    selectedEyeColor = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  List<String> eyeColor = [
    "Black",
    "Brown",
    "Green",
    "Hazel",
    "Grey",
  ];

  String? selectedHairColor;

  changeHairColor(String? val){
    selectedHairColor = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  List<String> hairColor = [
    "Blonde",
    "Brown",
    "Black",
    "Red",
    "White",
  ];

  String? selectedGenotype;

  changeGenotype(String? val){
    selectedGenotype = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

  List<String> genoTypes = [
    "AA",
    "AC",
    "AS",
    "CC",
    "SC",
    "SS",
  ];

  String? selectedBloodGroup;

  changeBloodGroup(String? val){
    selectedBloodGroup = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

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

  String? selectedSkinTone;

  changeSkinTone(String? val){
    selectedSkinTone = val;
    formKey.currentState!.validate();
    notifyListeners();
  }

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

  List<String> selectedTraits =[];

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

  String? selectedProfileType;
  String? selectedGender;
  String? selectedMaritalStatus;

  onChangeType({String? val, int? index})async{
    if(index!=null){
      selectedProfileType = profileType[index];
      notifyListeners();
      return;
    }
    if(val != null){
      selectedProfileType = val;
      notifyListeners();
      return;
    }
  }

  onChangeGender(String? val)async{
    FocusManager.instance.primaryFocus?.unfocus();
    if(val != null){
      selectedGender = val;
      notifyListeners();
      return;
    }
  }

  onChangeMaritalStatus(String? val)async{
    FocusManager.instance.primaryFocus?.unfocus();
    if(val != null){
      selectedMaritalStatus = val;
      notifyListeners();
      return;
    }
  }

  sendTraits()async{
    updateAdvanceProfile(
      traits: selectedTraits,
      doNext: ()=>  onChangeType(index: 2)
    );
  }

  sendNationality()async{
    updateAdvanceProfile(
      stateOfOrigin: selectedState?.name,
      countryOfOrigin: selectedCountry?.name,
      localGovArea: selectedLGA?.name,
      languagesSpoken: languages.isEmpty ? null : languages,
      doNext: ()=>  onChangeType(index: 3)
    );
  }

  sendFamily()async{
    updateAdvanceProfile(
      maritalStatus: selectedMaritalStatus,
      numChildren: num.tryParse(numberOfChildrenController.text.trim())??0,
    );
  }

  sendBio()async{
    updateAdvanceProfile(
      height: heightController.text.trim().isEmpty? null: num.tryParse(heightController.text.trim())??0,
      weight: weightController.text.trim().isEmpty? null: num.tryParse(weightController.text.trim())??0,
      hairColor: selectedHairColor,
      eyeColor: selectedEyeColor,
      bodyType: selectedBodyType,
      genotype: selectedGenotype,
      bloodGroup: selectedBloodGroup,
      skinTone: selectedSkinTone,
      doNext: ()=> onChangeType(index: 1)
    );
  }

  onChange(String? val)async{
    formKey.currentState!.validate();
    notifyListeners();
  }

  onLanguageChange(String? val)async{
    String input = val??"";
    languages = convertToList(input.trim(),);
    formKey.currentState!.validate();
    notifyListeners();
  }

  updateAdvanceProfile({
    List<String>? traits,
    List<String>? languagesSpoken,
    String? hairColor,
    String? eyeColor,
    String? bodyType,
    num? height,
    num? weight,
    String? genotype,
    String? bloodGroup,
    String? skinTone,
    String? countryOfOrigin,
    String? stateOfOrigin,
    String? localGovArea,
    String? maritalStatus,
    num? numChildren,
    VoidCallback? doNext
  }) async {
    try{
      startLoader();
      var res = await repository.updateAdvanceProfile(
        traits: traits,
        languagesSpoken: languagesSpoken,
        hairColor: hairColor,
        eyeColor: eyeColor,
        bodyType: bodyType,
        height: height,
        weight: weight,
        genotype: genotype,
        bloodGroup: bloodGroup,
        skinTone: skinTone,
        countryOfOrigin: countryOfOrigin,
        stateOfOrigin: stateOfOrigin,
        localGovArea: localGovArea,
        maritalStatus: maritalStatus,
        numChildren: numChildren
      );
      if(res.isRight()){
        userService.storeUser(res.asRight());
        showCustomToast("Profile Updated successful", success: true);
        stopLoader();
        notifyListeners();
        if(doNext != null){
          doNext();
        }
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

}


