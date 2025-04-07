import 'dart:async';
import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:native_image_cropper/native_image_cropper.dart';
import 'package:video_player/video_player.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:image_picker/image_picker.dart';
import 'package:location/location.dart';
import 'package:e_love_lounge/data/services/local/location.service.dart';
import 'package:e_love_lounge/locator.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';
import 'package:e_love_lounge/utils/utils.dart';

import '../../../../data/cache/palette.dart';
import '../../../../data/model/country-state-response.dart';
import '../../../../data/services/local/notification.service.dart';
import '../../../../utils/app-buttom-sheet.dart';
import '../../../../utils/app_logger.dart';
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

  List<String> filePath = [];
  String? selectedProfilePicture;
  List<File> files = [];
  List<String> profileImages = [];
  DateTime? dob;
  DateTime dateOfBirth = DateTime.now();

  imageInit() async {
    profileImages = userService.user.basicDetails?.uploads ?? [];
    LoggerForApp.debug(profileImages.length.toString());
    notifyListeners();
  }

  changeDateOfBirth(DateTime val) {
    dob = val;
    notifyListeners();
  }

  Future<File?> pickAndProcessVideo(bool fromCamera) async {
    final ImagePicker picker = ImagePicker();
    final XFile? videoFile =
        await picker.pickVideo(source: fromCamera? ImageSource.camera: ImageSource.gallery);

    if (videoFile == null) return null; // User canceled the picker

    // Check video duration
    VideoPlayerController controller = VideoPlayerController.file(File(videoFile.path));
    await controller.initialize();
    final Duration videoDuration = controller.value.duration;

    if(videoDuration > const Duration(seconds: 45)){
      showCustomToast("Video must be shorter than 45 seconds");
      return null;
    }

    // // If video duration exceeds 30 seconds, trim it to 30 seconds
    // if (videoDuration.inSeconds > 30) {
    //   final File? trimmedVideo = await _trimVideo(File(videoFile.path), 30);
    //   files.add(trimmedVideo!);
    //   filePath.add(trimmedVideo.path);
    //   notifyListeners();
    //   log("Just trimmed video");
    //   return trimmedVideo;
    // }

    // // Check video orientation and process accordingly
    // if (controller.value.size.width > controller.value.size.height) {
    //   // Handle landscape video
    //   final File? processedVideo =
    //       await _processLandscapeVideo(File(videoFile.path));
    //   files.add(processedVideo!);
    //   filePath.add(processedVideo.path);
    //   notifyListeners();
    //   log("Just portrait video");
    //   return processedVideo;
    // }

    // If video is portrait or already valid, return the original file
    files.add(File(videoFile.path));
    filePath.add(videoFile.path);
    notifyListeners();
    log("Just Normal video");
    return File(videoFile.path);
  }

  // Future<File?> _trimVideo(File videoFile, int maxDurationInSeconds) async {
  //   final String outputFilePath = "${videoFile.path}_trimmed.mp4";
  //   final String command =
  //       "-i ${videoFile.path} -t $maxDurationInSeconds -c copy $outputFilePath";
  //
  //   await FFmpegKit.execute(command);
  //
  //   return File(outputFilePath);
  // }

  // Future<File?> _processLandscapeVideo(File videoFile) async {
  //   final String outputFilePath = "${videoFile.path}_processed.mp4";
  //
  //   // FFmpeg command to center the video and add a blurred background
  //   final String command =
  //       "-i ${videoFile.path} -vf \"pad=iw*max(1\\,ih/iw):ih*max(1\\,iw/ih):(ow-iw)/2:(oh-ih)/2,scale=iw:ih,setsar=1\" -c:v libx264 -preset veryfast -crf 22 -c:a copy $outputFilePath";
  //
  //   await FFmpegKit.execute(command);
  //
  //   return File(outputFilePath);
  // }

  selectImage(
      {ImageSource source = ImageSource.gallery,
      bool? profilePicture,
      bool fromEdit = false}) async {
    final ImagePicker picker = ImagePicker();
    final image = await picker.pickImage(source: source);
    if (image != null) {
      var files = File(
        image.path.toString(),
      );
      await pickCroppedImage(files,
          profilePicture: profilePicture, fromEdit: fromEdit);
    }
    notifyListeners();
  }

  pickCroppedImage(File imageFile,
      {bool? profilePicture, bool fromEdit = false}) async {
    var croppedFile = await pickCroppedImages(
        imageFile,
        aspectRatio: profilePicture == true? 1 : (1080/1920),
      mode: CropMode.rect
    );

    if (croppedFile != null) {
      String croppedFilePath = croppedFile;
      if (profilePicture == true) {
        selectedProfilePicture = croppedFilePath;
        if (fromEdit) {
          uploadPicture();
        }
      } else {
        files.add(File(croppedFilePath));
        filePath.add(croppedFilePath);
      }
    } else {
      showCustomToast("No image selected");
    }
    notifyListeners();
  }

  check() async {
    if (filePath.length < 2) {
      uploadSingleImage();
    } else {
      multipleUpload();
    }
  }

  multipleUpload() async {
    startLoader();
    var res = await Future.wait<String?>(List.generate(
      filePath.length,
      (index)=> justUpload(filePath[index])
    ));
    filePath.clear();
    await updateUserObject(
        goNext: navigateToProfilePic, uploads: [
      ...userService.user.basicDetails?.uploads ?? [], ...(res ?? []).whereType<String>(),
    ]);

  }

  deleteFromPath(int index) async {
    filePath.removeAt(index);
    files.removeAt(index);
    notifyListeners();
  }

  delete(int index) async {
    popDialog(
        context: navigationService.navigatorKey.currentState!.context,
        title: "Delete Image",
        onTap: () async {
          startLoader();
          try {
            List<String> images = userService.user.basicDetails?.uploads ?? [];
            images.removeAt(index);
            await updateUserObject(uploads: images, goNext: imageInit);
            stopLoader();
            notifyListeners();
          } catch (err) {
            LoggerForApp.debug(err.toString());
            stopLoader();
          }
        });
  }

  uploadSingleImage({String? image}) async {
    startLoader();
    try {
      var res = await repository.uploadImage(image: image ?? filePath[0]);
      if (res.isRight()) {
        if (image != null) {
          await updateUserObject(
              goNext: navigateToBirthday,
              profileImage: res.asRight().publicUrl ?? "");
        } else {
          await updateUserObject(
              goNext: navigateToProfilePic, uploads: filePath);
        }
      }
      stopLoader();
      notifyListeners();
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  Future<String?> justUpload(String image) async {
    startLoader();
    try {
      var res = await repository.uploadImage(image: image);
      startLoader();
      notifyListeners();
      if (res.isRight()) {
        return res.asRight().publicUrl;
      }
      return null;
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
      return null;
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

  submitDOB() {
    updateUserObject(
        goNext: goToWhatAreYouLookingFor, dob: "${dob ?? DateTime.now()}");
  }

  goToWhatAreYouLookingFor() {
    navigationService.navigateToWidget(const WhatAreYouLookingScreen());
  }

  uploadMultipleImage() async {
    startLoader();
    if(filePath.any((element) => !isVideoFile(File(element)))){
      try {
        var res = await repository.uploadImages(images: filePath.where((element) => !isVideoFile(File(element))).toList());
        if (res.isRight()) {
          if(filePath.any((element) => isVideoFile(File(element)))){
            var rest = await repository.uploadVideos(images: filePath.where((element) => isVideoFile(File(element))).toList());
            if (rest.isRight()) {
              await updateUserObject(uploads: [
                ...userService.user.basicDetails?.uploads ?? [],
                ...convertJsonToListOfStrings(jsonDecode(jsonEncode(res.asRight()))),
                ...convertJsonToListOfStrings(jsonDecode(jsonEncode(rest.asRight()))),
              ], goNext: () => navigateToProfilePic());
            }
          } else {
            await updateUserObject(uploads: [
              ...userService.user.basicDetails?.uploads ?? [],
              ...convertJsonToListOfStrings(jsonDecode(jsonEncode(res.asRight())))
            ], goNext: () => navigateToProfilePic());
          }
        }
        stopLoader();
        notifyListeners();
      } catch (err) {
        debugPrint(err.toString());
        stopLoader();
        notifyListeners();
      }
    }else{
      try{
        var rest = await repository.uploadVideos(images: filePath.where((element) => isVideoFile(File(element))).toList());
        if (rest.isRight()) {
          await updateUserObject(uploads: [
            ...userService.user.basicDetails?.uploads ?? [],
            ...convertJsonToListOfStrings(jsonDecode(jsonEncode(rest.asRight()))),
          ], goNext: () => navigateToProfilePic());
        }
        stopLoader();
        notifyListeners();
      }catch (err){
        debugPrint(err.toString());
        stopLoader();
        notifyListeners();
      }
    }


  }

  Future<bool> updateUserObject({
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
  }) async {
    startLoader();
    try {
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
      if (res.isRight()) {
        userService.storeUser(res.asRight());
        showCustomToast("Profile Updated successful", success: true);
        stopLoader();
        notifyListeners();
        goNext();
        return true;
      }
      stopLoader();
      notifyListeners();
      return false;
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
      return false;
    }
  }

  navigateToProfilePic() async {
    navigationService.navigateToWidget(const ProfilePicUpload());
  }

  navigateToBirthday() async {
    navigationService.navigateToWidget(const BirthdayUpdate());
  }

  showCompleteProfile() async {
    BuildContext context = navigationService.navigatorKey.currentState!.context;
    double height = ((360 / 844) * MediaQuery.of(context).size.height) - 60.sp;

    if (isAccepted) {
      showImageChoices();
    } else {
      var res = await appBottomSheet(
          contexts: context,
          ratio: 360 / 844,
          child: AcceptPolicyImage(height: height));
      if (res == true) {
        isAccepted = true;
        showImageChoices();
      }
    }
  }

  showImageChoices({bool? profilePicture, bool fromEdit = false}) async {
    BuildContext context = navigationService.navigatorKey.currentState!.context;
    double height = (((profilePicture == true? 244: 430) / 844) * MediaQuery.of(context).size.height) - 60.sp;

    var res = await appBottomSheet(
        contexts: context,
        ratio: profilePicture == true? 244/ 844: 430 / 844,
        child: ImagePickerChoiceScreen(height: height, profilePicture: profilePicture,));
    if (res == 0) {
      selectImage(profilePicture: profilePicture, fromEdit: fromEdit);
    } else if (res == 1) {
      selectImage(
          source: ImageSource.camera,
          profilePicture: profilePicture,
          fromEdit: fromEdit);
    } else if (res == 2) {
      pickAndProcessVideo(false);
    } else if (res == 3) {
      pickAndProcessVideo(true);
    }
  }

  uploadPicture() async {
    startLoader();
    try {
      var res =
          await repository.uploadImage(image: selectedProfilePicture ?? "");
      if (res.isRight()) {
        await updateUserObject(
            goNext: () {}, profileImage: res.asRight().publicUrl ?? "");
      }
      stopLoader();
      notifyListeners();
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  onChange(String val) async {
    formKey.currentState!.validate();
    notifyListeners();
  }

  String? lookingFor;
  String? takeOnReligion;
  String? religion;
  Map<String, String>? selectedeligion;

  submitLookingFor() {
    updateUserObject(
        goNext: navigateToTakeOnReligion, prospect: lookingFor ?? "");
  }

  submitTakeOnReligion() {
    updateUserObject(
        goNext: navigateToReligion, takeOnReligion: takeOnReligion ?? "");
  }

  submitReligion() {
    updateUserObject(goNext: navigateToState, religion: religion ?? "");
  }

  submitState() {
    updateUserObject(
        goNext: navigateToWork,
        state: removeLastSixCharacters(selectedState?.name ?? ""));
  }

  submitWork() {
    updateUserObject(
        goNext: navigateToTakeLocation,
        profession: workTypeController.text.trim());
  }

  final Location _locationService = Location();

  navigateToTakeLocation() async {
    LoggerForApp.debug("Here");
    bool serviceEnabled = await _locationService.serviceEnabled();
    if (!serviceEnabled) {
      serviceEnabled = await _locationService.requestService();
      if (!serviceEnabled) {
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
    String? val =
        await navigationService.navigateToWidget(const LocationRangeScreen());
  }

  // navigateToTakeLocation()async{
  //   navigationService.navigateToWidget(const LocationRangeScreen());
  // }

  navigateToTakeOnReligion() async {
    navigationService.navigateToWidget(const TakeOnReligionScreen());
  }

  navigateToWork() async {
    navigationService.navigateToWidget(const WorkSituationScreen());
  }

  navigateToReligion() async {
    navigationService.navigateToWidget(const ReligionScreen());
  }

  navigateToState() async {
    navigationService.navigateToWidget(const StateScreen());
  }

  selectLookingFor(Map<String, String> val) async {
    lookingFor = val["value"];
    notifyListeners();
  }

  prospectInit() {
    if (userService.user.basicDetails?.prospect != null) {
      selectLookingFor(lookingForOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.prospect));
    }
    notifyListeners();
  }

  religiousTakeInit() {
    if (userService.user.basicDetails?.takeOnReligion != null) {
      selectTakeOnReligion(takeOnReligionOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.takeOnReligion));
    }
    notifyListeners();
  }

  religionInit() {
    if (userService.user.basicDetails?.religion != null) {
      selectReligion(religionOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.religion));
    }
    notifyListeners();
  }

  workInit() {
    if (userService.user.basicDetails?.profession != null) {
      workTypeController = TextEditingController(
          text: userService.user.basicDetails?.profession);
      formKey.currentState?.validate();
      notifyListeners();
    }
    notifyListeners();
  }

  selectTakeOnReligion(Map<String, String> val) async {
    takeOnReligion = val["value"];
    notifyListeners();
  }

  selectReligion(Map<String, String>? val) async {
    religion = val?["value"];
    selectedeligion = val ?? <String, String>{};
    notifyListeners();
  }

  var fullNameController = TextEditingController();
  var dateOfBirthController = TextEditingController();
  var jobController = TextEditingController();

  updateProfileEdit() async {
    FocusManager.instance.primaryFocus?.unfocus();
    startLoader();
    try {
      // if(path != null){
      //   var res = await repository.uploadImage(image: path??"", isAudio: true);
      //   if(res.isRight()){
      //     bool done = await updateUserObject(
      //       goNext: editProfileInit,
      //       profileAudio: res.asRight().publicUrl??"",
      //       name: fullNameController.text.trim(),
      //       profession: jobController.text.trim(),
      //       religion: religion,
      //       dob: dob == null? null : '${dob??DateTime.now()}'
      //     );
      //   }
      //   stopLoader();
      //   notifyListeners();
      // }else{
      //   await updateUserObject(
      //       goNext: editProfileInit,
      //       name: fullNameController.text.trim(),
      //       profession: jobController.text.trim(),
      //       religion: religion,
      //       dob: dob == null? null : '${dob??DateTime.now()}'
      //   );
      // }
      bool res = await updateUserObject(
          goNext: () {},
          name: fullNameController.text.trim(),
          profession: jobController.text.trim(),
          religion: religion,
          dob: dob == null ? null : '${dob ?? DateTime.now()}');
      if (res) {
        await getUser();
        editProfileInit();
      }
      stopLoader();
      notifyListeners();
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  uploadAudio() async {
    startLoader();
    try {
      var res = await repository.uploadImage(image: audioPath, isAudio: true);
      if (res.isRight()) {
        deletePath();
        await updateUserObject(
            goNext: () {}, profileAudio: res.asRight().publicUrl ?? "");
      }
      stopLoader();
      notifyListeners();
    } catch (err) {
      debugPrint(err.toString());
      stopLoader();
      notifyListeners();
    }
  }

  deletePath() {
    audioPath = "";
    notifyListeners();
  }

  String audioPath = "";

  getAudio(String val) {
    audioPath = val;
    notifyListeners();
  }

  late ChatState chatState;
  // String recordingPath = "";

  editProfileInit() async {
    chatState = ChatState.none;
    fullNameController = TextEditingController(text: userService.user.name);
    jobController =
        TextEditingController(text: userService.user.basicDetails?.profession);
    dateOfBirthController = TextEditingController(
        text: Utils.toDate(DateTime.parse(
            userService.user.basicDetails?.dob ?? dateOfBirth.toString())));
    dob = userService.user.basicDetails?.dob == null
        ? null
        : DateTime.parse(
            userService.user.basicDetails?.dob ?? DateTime.now().toString());
    dateOfBirth = userService.user.basicDetails?.dob == null
        ? DateTime.now()
        : DateTime.parse(
            userService.user.basicDetails?.dob ?? DateTime.now().toString());
    profileImages = userService.user.basicDetails?.uploads ?? [];
    if (userService.user.basicDetails?.prospect != null) {
      selectLookingFor(lookingForOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.prospect));
    }
    if (userService.user.basicDetails?.takeOnReligion != null) {
      selectTakeOnReligion(takeOnReligionOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.takeOnReligion));
    }
    if (userService.user.basicDetails?.religion != null) {
      selectReligion(religionOptions.firstWhere((element) =>
          element['value'] == userService.user.basicDetails?.religion));
    }
    if (userService.user.basicDetails?.profession != null) {
      workTypeController = TextEditingController(
          text: userService.user.basicDetails?.profession);
    }
    // locationInit();
  }

  List<Map<String, String>> lookingForOptions = [
    {
      "title": "Marriage",
      "value": "MARRIAGE",
    },
    {
      "title": "A committed relationship",
      "value": "COMMITTED_RELATIONSHIP",
    },
    {
      "title": "Just a date",
      "value": "DATE",
    },
    {
      "title": "Not sure yet",
      "value": "UNSURE",
    },
  ];

  List<Map<String, String>> takeOnReligionOptions = [
    {
      "title": "It is very important to me",
      "value": "VERY_IMPORTANT",
    },
    {
      "title": "I don’t really mind",
      "value": "DONT_MIND",
    },
    {
      "title": "Not sure yet",
      "value": "UNSURE",
    },
  ];

  List<Map<String, String>> religionOptions = [
    {
      "title": "Christian",
      "value": "CHRISTIANITY",
    },
    {
      "title": "Muslim",
      "value": "ISLAM",
    },
    {
      "title": "Atheist",
      "value": "ATHEIST",
    },
    {
      "title": "Agnostic",
      "value": "AGNOSTIC",
    },
    {
      "title": "Others",
      "value": "OTHERS",
    },
    {
      "title": "I’d rather not say",
      "value": "PREFER_NOT_TO_SAY",
    },
  ];

  locationInit() async {
    await getLocalLocation();
    if (countries.isEmpty) {
      getLocation();
    }
  }

  List<Countries> countries = [];
  List<States> states = [];
  Countries? selectedCountry;
  States? selectedState;

  changeCountry(Countries? country) {
    selectedCountry = country;
    states = country?.states ?? [];
    selectedState = null;
    notifyListeners();
  }

  getLocalLocation() async {
    var res = await repository.getLocalCountriesAndState();
    if (res?.data != null) {
      countries = res?.data ?? [];
      await changeCountry(countries.firstWhere(
          (country) => country.name!.toLowerCase().contains("nigeria")));
      if (userService.user.basicDetails?.state != null) {
        changeState(states.firstWhere((element) => element.name!
            .toUpperCase()
            .contains(
                (userService.user.basicDetails?.state ?? "").toUpperCase())));
      }
    }
    notifyListeners();
  }

  getLocation() async {
    startLoader();
    try {
      var res = await repository.getCountriesAndState();
      if (res?.data != null) {
        countries = res?.data ?? [];
        await changeCountry(countries.firstWhere(
            (country) => country.name!.toLowerCase().contains("nigeria")));
        if (userService.user.basicDetails?.state != null) {
          changeState(states.firstWhere((element) => element.name!
              .toUpperCase()
              .contains(
                  (userService.user.basicDetails?.state ?? "").toUpperCase())));
        }
      }
      stopLoader();
      notifyListeners();
    } catch (err) {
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
      if (inputString.toLowerCase().endsWith(" state")) {
        // Otherwise, remove the last 6 characters using the substring method
        return inputString.substring(0, inputString.length - 6);
      }
      return inputString;
    }
  }

  changeState(States? states) {
    selectedState = states;
    notifyListeners();
  }

  var workTypeController = TextEditingController();

  onWorkChange(String? val) {
    formKey.currentState!.validate();
    notifyListeners();
  }

  bool hasLocationPermission = false;
  Position? position;
  LatLng? center;

  mapInit() async {
    hasLocationPermission =
        await locator<LocationViewModel>().handlePermission() ?? false;
    if (hasLocationPermission) {
      startLoader();
      position = await locator<LocationViewModel>().getCurrentPosition();
      if (userService.user.basicDetails?.longitude != null) {
        center = LatLng(userService.user.basicDetails?.latitude ?? 0,
            userService.user.basicDetails?.longitude ?? 0);
      } else if (position?.longitude != null) {
        center = LatLng(position!.latitude, position!.longitude);
      }

      if (userService.user.basicDetails?.preferredAgeRange != null) {
        currentLowerValue = double.parse(
            (userService.user.basicDetails?.preferredAgeRange ?? "")
                .split("-")
                .first);
        currentUpperValue = double.parse(
            (userService.user.basicDetails?.preferredAgeRange ?? "")
                .split("-")
                .last);
      }

      if (userService.user.basicDetails?.preferredLocationRadius != null) {
        radius =
            (userService.user.basicDetails?.preferredLocationRadius ?? 1000)
                .toDouble();
      }

      if (userService.user.basicDetails?.preferredLocationRadius != null) {
        radius =
            (userService.user.basicDetails?.preferredLocationRadius ?? 1000)
                .toDouble();
      }

      stopLoader();
    }
    notifyListeners();
  }

  GoogleMapController? mopController;
  double radius = 100.0;

  changeRadius(double value) {
    radius = value;
    notifyListeners();
  }

  onMapControllerChange(GoogleMapController controller) {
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

  submitRange() async {
    updateUserObject(
      goNext: goToVisible,
      preferredAgeRange:
          "${currentLowerValue.toInt()}-${currentUpperValue.toInt()}",
      preferredLocationRadius: radius,
      longitude: position?.longitude ?? 0.0,
      latitude: position?.latitude ?? 0.0,
    );
  }

  goToVisible() async {
    await NotificationService.initialize();
    navigationService.navigateToWidget(const YourProfileVisibleScreen());
  }

  goToExplore() {
    navigationService
        .navigateToAndRemoveUntilWidget(const BottomNavigationScreen());
  }

  goToProfile() {
    navigationService
        .navigateToAndRemoveUntilWidget(const BottomNavigationScreen());
    navigationService.navigateToWidget(const ProfileHomeScreen());
  }

  Future<DateTime?> pickDateTime(
    DateTime initialDate, {
    required bool pickDate,
    required BuildContext context,
    DateTime? firstDate,
  }) async {
    if (pickDate) {
      final date = await showDatePicker(
          context: context,
          initialDate: DateTime.now(),
          firstDate: DateTime(1900),
          lastDate: DateTime.now(),
          builder: (_, child) {
            return Theme(
              data: ThemeData(
                primaryColor: Colors.white,
                colorScheme: ColorScheme.dark(
                  primary: primaryColor,
                  onPrimary: Colors.white, // Example color
                  surface: Colors.white, // Example color
                  onSurface: Colors.black, // Example color
                ),
              ),
              child: child!,
            );
          });
      if (date == null) return null;

      final time =
          Duration(hours: initialDate.hour, minutes: initialDate.minute);

      return date.add(time);
    } else {
      final timeOfDay = await showTimePicker(
          context: context, initialTime: TimeOfDay.fromDateTime(initialDate));
      if (timeOfDay == null) return null;
      final date =
          DateTime(initialDate.year, initialDate.month, initialDate.day);
      final time = Duration(hours: timeOfDay.hour, minutes: timeOfDay.minute);
      return date.add(time);
    }
  }

  Future pickToDateTime(
      {required bool picDate, required BuildContext context}) async {
    final date = await pickDateTime(
      dateOfBirth.subtract(const Duration(days: (18 * 365))),
      pickDate: picDate, context: context,
      // firstDate: dateOfBirth.subtract(const Duration(days: (18 * 365)))
    );
    if (date == null) return null;
    dob = date;
    dateOfBirth = date;
    dateOfBirthController =
        TextEditingController(text: Utils.toDate(dateOfBirth));
    FocusManager.instance.primaryFocus?.unfocus();
    formKey.currentState!.validate();
    notifyListeners();
  }
}

enum ChatState {
  none,
  record,
  stop_record,
  play_record,
  send_audio_record,
  pause_record
}
