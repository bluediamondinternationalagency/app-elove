import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:r4m/data/model/user.model.dart';

import '../../model/check.number.model.dart';
import '../../model/default.model.dart';
import '../../model/login.model.dart';
import '../../model/verify.otp.response.dart';
import 'base.api.service.dart';

class AuthenticationService {

  Future<Either<ResModel, ResModel>> signUp({
    required String phoneNumber,
    required String email,
    required String firstName,
    required String lastName,
    required String gender,
    required String password,
  }) async {
    try {
      Response response = await connect().post("auth/signup/password", data: {
        "phoneNumber": phoneNumber,
        "email": email,
        "name": "$firstName $lastName",
        "gender": gender.toUpperCase(),
        "password": password,
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, LoginResponse>> login({
    required String email,
    required String pin
  }) async {
    try {
      Response response = await connect().post("auth/login/password", data: {
        "email": email,
        "password": pin,
      });
      return Right(LoginResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> verifyOtp({
    required String phoneNumber,
    required String otp
  }) async {
    try {
      Response response = await connect().post("auth/verify-otp", data: {
        "phoneNumber": phoneNumber,
        "otp": otp,
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> verifyEmailOtp({
    required String email,
    required String otp
  }) async {
    try {
      Response response = await connect().post("auth/verify-otp", data: {
        "email": email,
        "otp": otp,
      });
      print(response.statusCode);
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> verifyForgetPin({
    required String phoneNumber,
    required String otp
  }) async {
    try {
      Response response = await connect().post("auth/forgot/pin/verify", data: {
        "phoneNumber": phoneNumber,
        "otp": otp,
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> forgetPin({
    required String phoneNumber,
    required bool sendToEmail
  }) async {
    try {
      Response response = await connect().post("auth/forgot/pin", data: {
        "phoneNumber": phoneNumber,
        "sendToEmail": sendToEmail
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> resetPin({
    required String phoneNumber,
    required bool pin
  }) async {
    try {
      Response response = await connect().patch("auth/reset/pin", data: {
        "phoneNumber": phoneNumber,
        "pin": pin
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> requestOtp({
    required String email,
  }) async {
    try {
      Response response = await connect().post("auth/request-otp?email=$email");
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> forgotPasswordEmail({
    required String email,
  }) async {
    try {
      Response response = await connect().post("auth/forgot/password",
        data: {
          "email": email
        }
      );
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> forgotPasswordPhone({
    required String phoneNumber,
  }) async {
    try {
      Response response = await connect().post("auth/forgot/password",
        data: {
          "phoneNumber": phoneNumber
        }
      );
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> verifyForgotPassword({
    required String emailOrPhone,
    required String otp,
    required bool isEmail,
  }) async {
    try {
      Response response = await connect().post("auth/forgot/password/verify",
        data: isEmail? {
          "email": emailOrPhone,
          "otp": otp
        }: {
          "phoneNumber": emailOrPhone,
          "otp": otp
        }
      );
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> resetForgotPassword({
    required String emailOrPhone,
    required String password,
    required bool isEmail,
  }) async {
    try {
      Response response = await connect().patch("auth/reset/password",
        data: isEmail? {
          "email": emailOrPhone,
          "password": password
        }: {
          "phoneNumber": emailOrPhone,
          "password": password
        }
      );
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> requestOtpPhone({
    required String phoneNumber,
  }) async {
    try {
      Response response = await connect().post("auth/request-otp?phoneNumber=$phoneNumber");
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, User>> getUser() async {
    try {
      Response response = await connect().get("auth/profile");
      return Right(User.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, NumberExistsResponse>> checkPhoneNumber({required String phoneNumber}) async {
    try {
      Response response = await connect().get("auth/exists?phoneNumber=$phoneNumber");
      return Right(NumberExistsResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, NumberExistsResponse>> checkEmail({required String email}) async {
    try {
      Response response = await connect().get("auth/exists?email=$email");
      return Right(NumberExistsResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }



}