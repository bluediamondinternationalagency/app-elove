import 'package:dartz/dartz.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/data/services/local/navigation.service.dart';
import 'package:r4m/utils/dartz.x.dart';

import '../../locator.dart';
import '../model/check.number.model.dart';
import '../model/default.model.dart';
import '../model/login.model.dart';
import '../model/user.model.dart';
import '../model/verify.otp.response.dart';
import '../services/local/storage.service.dart';
import '../services/local/user.service.dart';
import '../services/web/authentication.service.dart';

StorageService _storageService = locator<StorageService>();
UserService _userService = locator<UserService>();
AuthenticationService _auth = locator<AuthenticationService>();
NavigationService navigationService = locator<NavigationService>();

class Repository {

  Future<Either<ResModel, ResModel>> signUp({
    required String phoneNumber,
    required String email,
    required String firstName,
    required String lastName,
    required String gender,
    required String pin,
    required String otpToken
  }) async {
    return _auth.signUp(
      phoneNumber: phoneNumber,
      email: email,
      firstName: firstName,
      lastName: lastName,
      gender: gender,
      pin: pin,
      otpToken: otpToken
    );
  }

  Future<Either<ResModel, LoginResponse>> login({
    required String phoneNumber,
    required String pin
  }) async {
    var res = await _auth.login(phoneNumber: phoneNumber, pin: pin);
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

  Future<Either<ResModel, ResModel>> requestOtp({
    required String email,
  }) async {
    return _auth.requestOtp(email: email);
  }

  Future<Either<ResModel, User>> getUser() async {
    var res = await _auth.getUser();
    if(res.isRight()){
      _userService.storeUser(res.asRight());
    }
    return res;
  }

  Future<Either<ResModel, NumberExistsResponse>> checkPhoneNumber({
    required String phoneNumber
  }) async {
    return _auth.checkPhoneNumber(phoneNumber: phoneNumber);
  }

  Future<Either<ResModel, NumberExistsResponse>> checkEmail({required String email}) async {
    return _auth.checkEmail(email: email);
  }


}