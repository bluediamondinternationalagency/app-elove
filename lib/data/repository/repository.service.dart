import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../locator.dart';
import '../cache/database-keys.dart';
import '../model/check.number.model.dart';
import '../model/country-state-response.dart';
import '../model/default.model.dart';
import '../model/image-upload-response.dart';
import '../model/login.model.dart';
import '../model/recommendation-response.dart';
import '../model/user.model.dart';
import '../model/verify.otp.response.dart';
import '../services/local/storage.service.dart';
import '../services/local/user.service.dart';
import '../services/web/authentication.service.dart';
import '../services/web/explore.service.dart';

StorageService _storageService = locator<StorageService>();
UserService _userService = locator<UserService>();
AuthenticationService _auth = locator<AuthenticationService>();
ExploreService _exploreService = locator<ExploreService>();
NavigationService navigationService = locator<NavigationService>();

class Repository {

  Future<Either<ResModel, ResModel>> signUp({
    required String phoneNumber,
    required String email,
    required String firstName,
    required String lastName,
    required String gender,
    required String password,
  }) async {
    return _auth.signUp(
      phoneNumber: phoneNumber,
      email: email,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      password: password,
    );
  }

  Future<Either<ResModel, LoginResponse>> login({
    required String email,
    required String pin
  }) async {
    var res = await _auth.login(email: email, pin: pin);
    if(res.isRight()){
      _userService.storeToken(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, ResModel>> verifyOtp({
    required String phoneNumber,
    required String otp
  }) async {
    return _auth.verifyOtp(phoneNumber: phoneNumber, otp: otp);
  }

  Future<Either<ResModel, ResModel>> verifyEmailOtp({
    required String email,
    required String otp
  }) async {
    return _auth.verifyEmailOtp(email: email, otp: otp);
  }

  Future<Either<ResModel, ResModel>> verifyForgetPin({
    required String phoneNumber,
    required String otp
  }) async {
    return _auth.verifyForgetPin(phoneNumber: phoneNumber, otp: otp);
  }

  Future<Either<ResModel, RecommendationResponse>> getRecommendation({int? page, int? limit}) async {
    return _exploreService.getRecommendation(page: page, limit: limit);
  }

  Future<Either<ResModel, ResModel>> forgetPin({
    required String phoneNumber,
    required bool sendToEmail
  }) async {
    return _auth.forgetPin(phoneNumber: phoneNumber, sendToEmail: sendToEmail);
  }

  Future<Either<ResModel, ResModel>> requestOtpPhone({
    required String phoneNumber,
  }) async {
    return _auth.requestOtpPhone(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, ResModel>> forgotPasswordEmail({
    required String email,
  }) async {
    return _auth.forgotPasswordEmail(email: email);
  }

  Future<Either<ResModel, ResModel>> resetForgotPassword({
    required String emailOrPhone,
    required String password,
    required bool isEmail,
  }) async {
    return _auth.resetForgotPassword(emailOrPhone: emailOrPhone, password: password, isEmail: isEmail);
  }

  Future<Either<ResModel, ResModel>> verifyForgotPassword({
    required String emailOrPhone,
    required String otp,
    required bool isEmail,
  }) async {
    return _auth.verifyForgotPassword(
      emailOrPhone: emailOrPhone,
      otp: otp,
      isEmail: isEmail
    );
  }

  Future<Either<ResModel, ResModel>> forgotPasswordPhone({
    required String phoneNumber,
  }) async {
    return _auth.forgotPasswordPhone(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, ResModel>> requestOtp({
    required String email,
  }) async {
    return _auth.requestOtp(email: email);
  }

  Future<Either<ResModel, User>> getUser() async {
    var res = await _auth.getUser();
    if(res.isRight()){
      await _userService.storeUser(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, User>> updateUserObject({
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
  }) async {
    return _auth.updateUserObject(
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
  }

  Future<Either<ResModel, NumberExistsResponse>> checkPhoneNumber({
    required String phoneNumber
  }) async {
    return _auth.checkPhoneNumber(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, MultipleUploadResponse>> uploadImages({required List<String> images}) async {
    return _auth.uploadImages(images: images);
  }

  Future<Either<ResModel, SingleUploadResponse>> uploadImage({required String image}) async {
    return _auth.uploadImage(image: image);
  }

  Future<Either<ResModel, NumberExistsResponse>> checkEmail({required String email}) async {
    return _auth.checkEmail(email: email);
  }
  Future<Either<ResModel, ResModel>> sendGesture({String? message, required String recipientId, required String type}) async {
    return _exploreService.sendGesture(recipientId: recipientId, type: type, message: message);
  }

  Future<CountryStateData?> getCountriesAndState() async {
    var res = await  _auth.getCountriesAndState();
    if(res?.data != null){
      await storeCountriesAndState(res);
    }
    return res;
  }

  storeCountriesAndState(CountryStateData? response) async {
    print("Store countries");
    await storageService.storeItem(
        key: DbTable.COUNTRY_STATE_TABLE_NAME, value: jsonEncode(response));
  }

  Future<CountryStateData?> getLocalCountriesAndState() async {
    String? data = await storageService.readItem(key: DbTable.COUNTRY_STATE_TABLE_NAME);
    print(data);
    if(data!=null){
      CountryStateData dataResponse = CountryStateData.fromJson(jsonDecode(data));
      return dataResponse;
    }else{
      return null;
    }
  }


}