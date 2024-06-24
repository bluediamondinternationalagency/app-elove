import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';
import 'package:r4m/data/services/local/location.service.dart';
import 'package:r4m/locator.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../data/services/local/notification.service.dart';
import '../../../../utils/app-buttom-sheet.dart';
import '../../../../utils/snack_message.dart';
import '../../../base.vm.dart';
import '../../bottom.nav.ui.dart';
import '../profile.home.ui.dart';
import 'birthday.update.dart';
import 'images.upload.ui.dart';
import 'location.range.ui.dart';
import 'profile.picture.upload.dart';
import 'religion.ui.dart';
import 'state.ui.dart';
import 'take.on.religion.dart';
import 'visible.profile.ui.dart';
import 'what.are.you.looking.ui.dart';
import 'work.screen.ui.dart';

class ProfileEditViewModel extends BaseViewModel {
  ScrollController scrollController = ScrollController();
  bool isAccepted = false;

  List<String> imagePaths = [];
  String? selectedProfilePicture;
  List<File> images = [];
  List<String> profileImages = [];
  DateTime? dob;

  imageInit()async{
    profileImages = userService.user.basicDetails?.uploads??[];
    print(profileImages.length);
    notifyListeners();
  }

  changeDateOfBirth(DateTime val){
    dob = val;
    notifyListeners();
  }

  selectImage({ImageSource source = ImageSource.gallery, bool? profilePicture}) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image == null) {

    } else {
      var files = File(image.path.toString(),);
      pickCroppedImage(files, profilePicture: profilePicture);
    }
    notifyListeners();
  }

  pickCroppedImage(File imageFile, {bool? profilePicture}) async {
    CroppedFile? croppedFile = await ImageCropper().cropImage(
      sourcePath: imageFile.path,
      aspectRatio: CropAspectRatio(ratioX: 1080, ratioY:profilePicture==true? 1080: 1920),
      compressQuality: 100,
      aspectRatioPresets: [
        CropAspectRatioPreset.ratio3x2,
      ],
      uiSettings: [
        AndroidUiSettings(
          toolbarTitle: 'Image Cropper',
          toolbarColor: primaryColor,
          toolbarWidgetColor: Colors.white,
          initAspectRatio: CropAspectRatioPreset.original,
          lockAspectRatio: true
        ),
        IOSUiSettings(
            title: 'Image Cropper',
            aspectRatioLockEnabled: true
        ),
      ],
    );
    if (croppedFile != null) {
      String croppedFilePath = croppedFile.path;
      if(profilePicture == true){
        selectedProfilePicture = croppedFilePath;
      }else{
        images.add(File(croppedFilePath));
        imagePaths.add(croppedFilePath);
      }
    } else {
      showCustomToast("No image selected");
    }
    notifyListeners();
  }

  check()async{
    if(imagePaths.length <2){
      uploadSingleImage();
    }else{
      uploadMultipleImage();
    }
  }

  uploadSingleImage({String? image})async{
    startLoader();
    try{
      var res = await repository.uploadImage(image: image?? imagePaths[0]);
      if(res.isRight()){
        if(image != null){
          await updateUserObject(
              goNext: navigateToBirthday,
              profileImage: res.asRight().publicUrl??""
          );
        }else{
          await updateUserObject(
              goNext: navigateToProfilePic,
              uploads: imagePaths
          );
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

  List<String> convertJsonToListOfStrings(Map<String, dynamic> json) {
    // Initialize an empty list to store the strings
    List<String> stringList = [];

    // Iterate over each key-value pair in the JSON object
    json.forEach((key, value) {
      // Add the value to the list if it is a string
      if (value is String) {
        stringList.add(value);
      }
    });

    // Return the list of strings
    return stringList;
  }
  
  submitDOB(){
    updateUserObject(
      goNext: goToWhatAreYouLookingFor,
      dob: "${dob??DateTime.now()}"
    );
  }

  goToWhatAreYouLookingFor(){
    navigationService.navigateToWidget(const WhatAreYouLookingScreen());
  }


  uploadMultipleImage()async{
    startLoader();
    try{
      var res = await repository.uploadImages(images: imagePaths);
      if(res.isRight()){
        await updateUserObject(uploads: [...userService.user.basicDetails?.uploads??[], ...convertJsonToListOfStrings(jsonDecode(jsonEncode(res.asRight())))], goNext:()=> navigateToProfilePic());
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  updateUserObject({
    String? name,
    String? dob,
    String? profession,
    String? state,
    num? longitude,
    num? latitude,
    String? preferredAgeRange,
    num? preferredLocationRadius,
    String? profileImage,
    String? profileAudio,
    String? prospect,
    String? religion,
    String? takeOnReligion,
    List<String>? uploads,
    required VoidCallback goNext,
  })async{
    startLoader();
    try{
      var res = await repository.updateUserObject(
        name: name,
        dob: dob,
        profession: profession,
        state: state,
        longitude: longitude,
        latitude: latitude,
        preferredAgeRange: preferredAgeRange,
        preferredLocationRadius: preferredLocationRadius,
        profileImage: profileImage,
        profileAudio: profileAudio,
        prospect: prospect,
        religion: religion,
        takeOnReligion: takeOnReligion,
        uploads: uploads,
      );
      if(res.isRight()){
        userService.storeUser(res.asRight());
        showCustomToast("Profile Updated successful", success: true);
        stopLoader();
        notifyListeners();
        goNext();
      }
      stopLoader();
      notifyListeners();
    }catch(err){
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  navigateToProfilePic()async{
    navigationService.navigateToWidget(const ProfilePicUpload());
  }

  navigateToBirthday()async{
    navigationService.navigateToWidget(const BirthdayUpdate());
  }

  showCompleteProfile() async {
    BuildContext context = navigationService.navigatorKey.currentState!.context;
    double height = ((360/844) * MediaQuery.of(context).size.height) - 60.sp;

    if(isAccepted){
      showImageChoices();
    }else{
      var res = await appBottomSheet(contexts: context, ratio: 360/844, child: AcceptPolicyImage(height: height));
      if(res == true){
        isAccepted = true;
        showImageChoices();
      }
    }
  }

  showImageChoices({bool? profilePicture}) async {
    BuildContext context = navigationService.navigatorKey.currentState!.context;
    double height = ((244/844) * MediaQuery.of(context).size.height) - 60.sp;

    var res = await appBottomSheet(contexts: context, ratio: 244/844, child: ImagePickerChoiceScreen(height: height));
    if(res == 0){
      selectImage(profilePicture: profilePicture);
    }else if(res == 1){
      selectImage(source: ImageSource.camera, profilePicture: profilePicture);
    }else{

    }
  }

  String? lookingFor;
  String? takeOnReligion;
  String? religion;

  submitLookingFor(){
    updateUserObject(goNext: navigateToTakeOnReligion, prospect: lookingFor??"");
  }

  submitTakeOnReligion(){
    updateUserObject(goNext: navigateToReligion, takeOnReligion: takeOnReligion??"");
  }

  submitReligion(){
    updateUserObject(goNext: navigateToState, religion: religion??"");
  }

  submitState(){
    updateUserObject(goNext: navigateToWork, state: removeLastSixCharacters(selectedState?.name??""));
  }

  submitWork(){
    updateUserObject(goNext: navigateToTakeLocation, profession: workTypeController.text.trim());
  }

  final Location _locationService = Location();

  navigateToTakeLocation() async {
    print("Here");
    bool _serviceEnabled = await _locationService.serviceEnabled();
    if (!_serviceEnabled) {
      _serviceEnabled = await _locationService.requestService();
      if (!_serviceEnabled) {
        // If the user does not enable the service, return
        showCustomToast("Enable location to proceed");
        return;
      }
    }

    // Check if the necessary permissions are granted
    PermissionStatus permissionGranted = await _locationService.hasPermission();
    if (permissionGranted == PermissionStatus.denied) {
      permissionGranted = await _locationService.requestPermission();
      if (permissionGranted != PermissionStatus.granted) {
        showCustomToast("Enable location to proceed");
        // If the permission is not granted, return
        return;
      }
    }

    // If the service is enabled and permissions are granted, navigate to the map page
    String? val = await navigationService.navigateToWidget(const LocationRangeScreen());
  }

  // navigateToTakeLocation()async{
  //   navigationService.navigateToWidget(const LocationRangeScreen());
  // }

  navigateToTakeOnReligion()async{
    navigationService.navigateToWidget(const TakeOnReligionScreen());
  }

  navigateToWork()async{
    navigationService.navigateToWidget(const WorkSituationScreen());
  }

  navigateToReligion()async{
    navigationService.navigateToWidget(const ReligionScreen());
  }

  navigateToState()async{
    navigationService.navigateToWidget(const StateScreen());
  }

  selectLookingFor(Map<String, String> val)async{
    lookingFor = val["value"];
    notifyListeners();
  }

  prospectInit(){
    if(userService.user.basicDetails?.prospect != null){
      selectLookingFor(lookingForOptions.firstWhere((element) => element['value']== userService.user.basicDetails?.prospect));
    }
    notifyListeners();
  }

  religiousTakeInit(){
    if(userService.user.basicDetails?.takeOnReligion != null){
      selectTakeOnReligion(takeOnReligionOptions.firstWhere((element) => element['value']== userService.user.basicDetails?.takeOnReligion));
    }
    notifyListeners();
  }

  religionInit(){
    if(userService.user.basicDetails?.religion != null){
      selectReligion(religionOptions.firstWhere((element) => element['value']== userService.user.basicDetails?.religion));
    }
    notifyListeners();
  }

  workInit(){
    if(userService.user.basicDetails?.profession != null){
      workTypeController = TextEditingController(text: userService.user.basicDetails?.profession);
      formKey.currentState?.validate();
      notifyListeners();
    }
    notifyListeners();
  }

  selectTakeOnReligion(Map<String, String> val)async{
    takeOnReligion = val["value"];
    notifyListeners();
  }

  selectReligion(Map<String, String> val)async{
    religion = val["value"];
    notifyListeners();
  }

  List<Map<String, String>> lookingForOptions =[
    {
      "title":"Marriage",
      "value":"MARRIAGE",
    },
    {
      "title":"A committed relationship",
      "value":"COMMITTED_RELATIONSHIP",
    },
    {
      "title":"Just a date",
      "value":"DATE",
    },
    {
      "title":"Not sure yet",
      "value":"UNSURE",
    },

  ];

  List<Map<String, String>> takeOnReligionOptions =[
    {
      "title":"It is very important to me",
      "value":"VERY_IMPORTANT",
    },
    {
      "title":"I don’t really mind",
      "value":"DONT_MIND",
    },
    {
      "title":"Not sure yet",
      "value":"UNSURE",
    },
  ];

  List<Map<String, String>> religionOptions =[
    {
      "title":"Christian",
      "value":"CHRISTIANITY",
    },
    {
      "title":"Muslim",
      "value":"ISLAM",
    },
    {
      "title":"Atheist",
      "value":"ATHEIST",
    },
    {
      "title":"Agnostic",
      "value":"AGNOSTIC",
    },
    {
      "title":"Others",
      "value":"OTHERS",
    },
    {
      "title":"I’d rather not say",
      "value":"PREFER_NOT_TO_SAY",
    },

  ];

  locationInit()async{
    await getLocalLocation();
    if(countries.isEmpty){
      await getLocation();
    }
  }

  List<Countries> countries = [];
  List<States> states = [];
  Countries? selectedCountry;
  States? selectedState;

  changeCountry(Countries? country){
    selectedCountry = country;
    states = country?.states??[];
    selectedState = null;
    notifyListeners();
  }

  getLocalLocation()async{
    var res = await repository.getLocalCountriesAndState();
    if(res?.data != null){
      countries = res?.data??[];
      await changeCountry(countries.firstWhere((country) => country.name!.toLowerCase().contains("nigeria")));
      if(userService.user.basicDetails?.state != null){
        changeState(states.firstWhere((element) => element.name!.toUpperCase().contains((userService.user.basicDetails?.state??"").toUpperCase())));
      }
    }
    notifyListeners();
  }

  getLocation()async{
    startLoader();
    try{
      var res = await repository.getCountriesAndState();
      if(res?.data != null){
        countries = res?.data??[];
        await changeCountry(countries.firstWhere((country) => country.name!.toLowerCase().contains("nigeria")));
        if(userService.user.basicDetails?.state != null){
          changeState(states.firstWhere((element) => element.name!.toUpperCase().contains((userService.user.basicDetails?.state??"").toUpperCase())));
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

  String removeLastSixCharacters(String inputString) {
    if (inputString.length <= 6) {
      // If the input string is 6 characters or shorter, return an empty string
      return inputString;
    } else {
      if(inputString.toLowerCase().endsWith(" state")){
        // Otherwise, remove the last 6 characters using the substring method
        return inputString.substring(0, inputString.length - 6);
      }
      return inputString;
    }
  }

  changeState(States? states){
    selectedState = states;
    notifyListeners();
  }

  var workTypeController = TextEditingController();

  onWorkChange(String? val){
    formKey.currentState!.validate();
    notifyListeners();
  }

  bool hasLocationPermission = false;
  Position? position;
  LatLng? center;

  mapInit()async{
    hasLocationPermission = await locator<LocationViewModel>().handlePermission()??false;
    if(hasLocationPermission){
      startLoader();
      position =  await locator<LocationViewModel>().getCurrentPosition();
      if(userService.user.basicDetails?.longitude != null){
        center = LatLng(userService.user.basicDetails?.latitude??0, userService.user.basicDetails?.longitude??0);
      }else if(position?.longitude != null){
        center = LatLng(position!.latitude, position!.longitude);
      }

      if(userService.user.basicDetails?.preferredAgeRange != null){
        currentLowerValue = double.parse((userService.user.basicDetails?.preferredAgeRange??"").split("-").first);
        currentUpperValue = double.parse((userService.user.basicDetails?.preferredAgeRange??"").split("-").last);
      }

      if(userService.user.basicDetails?.preferredLocationRadius != null){
        radius = (userService.user.basicDetails?.preferredLocationRadius??1000).toDouble();
      }

      if(userService.user.basicDetails?.preferredLocationRadius != null){
        radius = (userService.user.basicDetails?.preferredLocationRadius??1000).toDouble();
      }

      stopLoader();
    }
    notifyListeners();
  }

  GoogleMapController? mopController;
  double radius = 100.0;

  changeRadius(double value){
    radius = value;
    notifyListeners();
  }

  onMapControllerChange(GoogleMapController controller){
    mopController = controller;
    notifyListeners();
  }

  double currentLowerValue = 18.0;
  double currentUpperValue = 60.0;

  void onRangeChanged(double lower, double upper) {
    currentLowerValue = lower;
    currentUpperValue = upper;
    notifyListeners();
  }

  submitRange()async{
    updateUserObject(
      goNext: goToVisible,
      preferredAgeRange: "${currentLowerValue.toInt()}-${currentUpperValue.toInt()}",
      preferredLocationRadius: radius,
      longitude: position?.longitude??0.0,
      latitude: position?.latitude??0.0,
    );
  }

  goToVisible() async {
    await NotificationService.initialize();
    navigationService.navigateToWidget(const YourProfileVisibleScreen());
  }

  goToExplore(){
    navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen());
  }

  goToProfile(){
    navigationService.navigateToAndRemoveUntilWidget(const BottomNavigationScreen());
    navigationService.navigateToWidget(const ProfileHomeScreen());
  }

}

