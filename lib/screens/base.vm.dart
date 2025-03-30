import 'dart:io';
import 'dart:typed_data';

import 'package:connectivity/connectivity.dart';
import 'package:cupertino_modal_sheet/cupertino_modal_sheet.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';
import 'package:native_image_cropper/native_image_cropper.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:e_love_lounge/data/cache/app-images.dart';
import 'package:mime/mime.dart';
import 'package:e_love_lounge/utils/string-extensions.dart';
import 'package:e_love_lounge/utils/widget_extensions.dart';

import '../data/cache/database-keys.dart';
import '../data/cache/view_state.dart';
import '../data/repository/repository.service.dart';
import '../data/services/local/cache.service.dart';
import '../data/services/local/locale.service.dart';
import '../data/services/local/navigation.service.dart';
import '../data/services/local/storage.service.dart';
import '../data/services/local/user.service.dart';
import '../data/services/web/chat.service.dart';
import '../localization/locales.dart';
import '../locator.dart';
import '../utils/app_logger.dart';
import '../widget/action-widget.dart';
import '../widget/cropper_for_immage.dart';

class BaseViewModel extends ChangeNotifier {
  ViewState _viewState = ViewState.Loading;
  NavigationService navigationService = locator<NavigationService>();
  LocaleService localeService = locator<LocaleService>();
  // NotificationService notificationService = locator<NotificationService>();
  // AuthenticationApiService auth = locator<AuthenticationApiService>();
  UserService userService = locator<UserService>();
  AppCache appCache = locator<AppCache>();
  ChatServices chatService = locator<ChatServices>();
  StorageService storageService = locator<StorageService>();
  Repository repository = locator<Repository>();
  // LocalAuthentication localAuth = LocalAuthentication();

  ViewState get viewState => _viewState;

  final formKey = GlobalKey<FormState>();
  final GlobalKey repaintKey = GlobalKey();

  Future<void> requestMicrophonePermission() async {
    var status = await Permission.microphone.status;
    LoggerForApp.debug("MicroPhone Permission Status $status");
    if (status == PermissionStatus.denied) {
      await Permission.microphone.request();
    }
  }

  Future<String?> pickCroppedImages(File imageFile, {double aspectRatio = 1/1, CropMode mode = CropMode.oval}) async {
    try {
      return await navigationService.navigateToWidget(DefaultPage(bytes: await convertFileToBytes(imageFile), aspectRatio: aspectRatio, mode: mode));
    } catch (e) {
      LoggerForApp.debug("Error cropping image: $e");
      return null;
    }
  }

  Future<Uint8List> convertFileToBytes(File file) async {
    try {
      Uint8List bytes = await file.readAsBytes();
      return bytes;
    } catch (e) {
      LoggerForApp.debug("Error reading file: $e");
      return Uint8List(0);
    }
  }

  bool isVideoFile(File file) {
    final mimeType = lookupMimeType(file.path);
    return mimeType != null && mimeType.startsWith('video');
  }

  changeLanguage(){
    localeService.saveLocale(localeService.language=="en"? "ha-NG": "en");
    notifyListeners();
  }

  showBottomSheetChoice(Widget child, {VoidCallback? whenComplete})async{
    await showCupertinoModalSheet(
        context: navigationService.navigatorKey.currentState!.context,
        builder: (_){
          return DraggableScrollableSheet(
              initialChildSize: 0.5,
              snap: true,
              maxChildSize: 1,
              snapSizes: const [0.5, 0.6, 0.8, 1],
              builder:(_, scroll){
                return Container(
                  decoration: const BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.only(
                        topLeft: Radius.circular(30),
                        topRight: Radius.circular(30),
                      )
                  ),
                  child: SingleChildScrollView(
                    controller: scroll,
                    child: Padding(
                      padding: 16.sp.padA,
                      child: Column(
                        children: [
                          // const BottomSheetAppBar(),
                          child
                        ],
                      ),
                    ),
                  ),
                );
              }
          );
        }
    ).whenComplete(()=> whenComplete==null? null: whenComplete());
  }

  showLogout()async{
    popDialog(
        context: navigationService.navigatorKey.currentState!.context,
        onTap: userService.logout,
        title: "${LocaleData.logOut.convertString()} ${(userService.user.name??"").toTitleCase()}",
        subTitle: LocaleData.confirmLogOut.convertString()
    );
  }

  showSoftLogout()async{
    // popDialog(
    //     context: navigationService.navigatorKey.currentState!.context,
    //     onTap: ()=> navigationService.navigateToWidget(const LoginWithPinScreen()),
    //     title: "${LocaleData.logOut.getString(navigationService.navigatorKey.currentState!.context)} ${(userService.user.user?.firstName??"").toTitleCase()} ${(userService.user.user?.lastName??"").toTitleCase()}",
    //     subTitle: LocaleData.confirmLogOut.getString(navigationService.navigatorKey.currentState!.context)
    // );
  }


  getUser() async {
    startLoader();
    try{
      await repository.getUser();
    }catch(err){
      debugPrint(err.toString());
    }
    stopLoader();
    notifyListeners();
  }

  set viewState(ViewState newState) {
    _viewState = newState;
    _viewState == ViewState.Loading ? isLoading = true : isLoading = false;
    notifyListeners();
  }

  goBack() {
    navigationService.goBack();
  }

  logOuts(BuildContext context) {
    // popDialog(context: context, onTap: userService.logout, title: "Log out");
  }

  bool isLoading = false;

  void startLoader() {
    if (!isLoading) {
      isLoading = true;
      viewState = ViewState.Loading;
      notifyListeners();
    }
  }

  Map<String, dynamic> filterNullValues(Map<String, dynamic> data) {
    Map<String, dynamic> filteredData = {};

    data.forEach((key, value) {
      if (value != null) {
        filteredData[key] = value;
      }
    });

    return filteredData;
  }

  String formatNumber(num number, {int? decimalPlaces, bool? roundUp}) {
    if (decimalPlaces != null && decimalPlaces < 0) {
      throw ArgumentError("decimalPlaces cannot be negative");
    }

    if (decimalPlaces != null && decimalPlaces == 0) {
      return roundUp != null && roundUp ? number.ceil().toString() : number.floor().toString();
    }

    final formatter = NumberFormat.decimalPattern();

    if (decimalPlaces != null) {
      formatter.minimumFractionDigits = decimalPlaces;
      formatter.maximumFractionDigits = decimalPlaces;
    }

    return roundUp != null && roundUp
        ? formatter.format(number)
        : formatter.format(double.parse(number.toStringAsFixed(decimalPlaces ?? 0)));
  }

  String getFileTypeFromUrl(String url) {
    List<String> parts = url.split('/');
    String fileName = parts.last;
    List<String> fileNameParts = fileName.split('.');

    if (fileNameParts.length > 1) {
      String extension = fileNameParts.last;
      switch (extension.toLowerCase()) {
        case 'jpg':
        case 'jpeg':
        case 'png':
        case 'svg':
        case 'heic':
        case 'webp':
          return 'image.${extension.toLowerCase()}';
        case 'mp4':
        case 'avi':
        case 'mov':
          return 'video.${extension.toLowerCase()}';
        case 'pdf':
          return 'PDF.${extension.toLowerCase()}';
        case 'docx':
        case 'doc':
          return 'Document.${extension.toLowerCase()}';
        default:
          return 'Unknown';
      }
    } else {
      return 'Unknown';
    }
  }

  Future popDialog({
    required BuildContext context,
    VoidCallback? onTap,
    VoidCallback? otherOnTap,
    String? title,
    String? subTitle,
    String? cancelButtonText,
    String? doItButtonText,
    Widget? prefixIcon1,
    Widget? child,
    Widget? prefixIcon2,
  }) async {
    return await showCupertinoModalSheet(
        barrierDismissible: false,
        context: context,
        builder: (BuildContext context) =>
        ActionBottomSheet(
          onTap: onTap,
          title: title,
          subTitle: subTitle,
          cancelButtonText: cancelButtonText,
          doItButtonText: doItButtonText,
          prefixIcon1: prefixIcon1,
          prefixIcon2: prefixIcon2,
          otherOnTap: otherOnTap,
          child: child,
        )
    );
  }

  void stopLoader() {
    if (isLoading) {
      isLoading = false;
      viewState = ViewState.Idle;
      notifyListeners();
    }
  }


  checkFirstTime()async{
    String? data = await storageService.readItem(key: DbTable.FIRST_TIME_USER);
    if(data==null){
      LoggerForApp.debug("FIRST TIME");
      await storageService.storeItem(key: DbTable.FIRST_TIME_USER, value: "false");
      // await checkAuth();
    }else{
      LoggerForApp.debug("NOT FIRST TIME");
    }
  }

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

  Future<bool> isConnectedToNetwork() async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    return connectivityResult != ConnectivityResult.none;
  }

  String notificationImage(String val){
    switch(val){
      case "heart": return AppImages.justHeart;
      case "wave": return AppImages.justWave;
      case "rose": return AppImages.justRose;
      default: return "";
    }
  }

}