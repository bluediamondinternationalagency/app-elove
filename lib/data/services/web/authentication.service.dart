import 'dart:convert';
import 'dart:io';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:pretty_dio_logger/pretty_dio_logger.dart';
import 'package:e_love_lounge/data/model/user.model.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

import '../../../utils/app_logger.dart';
import '../../model/check.number.model.dart';
import '../../model/country-res.dart';
import '../../model/country-state-response.dart';
import '../../model/default.model.dart';
import '../../model/image-upload-response.dart';
import '../../model/login.model.dart';
import 'base.api.service.dart';

class AuthenticationService {

  Map<String, dynamic> removeNullValues(Map<String, dynamic> json) {
    // Create a new map to hold the cleaned JSON object
    final Map<String, dynamic> cleanedJson = {};

    // Iterate over each key-value pair in the original JSON object
    json.forEach((key, value) {
      if (value != null) {
        if (value is Map<String, dynamic>) {
          // If the value is a nested JSON object, recursively clean it
          cleanedJson[key] = removeNullValues(value);
        } else if (value is List) {
          // If the value is a list, clean each item in the list
          cleanedJson[key] = value.map((item) {
            if (item is Map<String, dynamic>) {
              return removeNullValues(item);
            }
            return item;
          }).toList();
        } else {
          // If the value is not null, add it to the cleaned JSON object
          cleanedJson[key] = value;
        }
      }
    });

    return cleanedJson;
  }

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

  Future<Either<ResModel, LoginResponse>> pinLogin({
    required String phoneNumber,
    required String pin
  }) async {
    try {
      Response response = await connect().post("auth/login/pin", data: {
        "phoneNumber": phoneNumber,
        "pin": pin,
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
        "phoneNumber": "+234$phoneNumber",
        "otp": otp,
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> sendToken({
    required String fcmToken
  }) async {
    try {
      Response response = await connect().post("notifications/subscribe?fcmToken=$fcmToken");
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
      debugPrint(response.statusCode.toString());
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

  Future<Either<ResModel, StateLgaResponse>> getCountries() async {
    try {
      Dio dio = Dio();
      dio.interceptors.add(PrettyDioLogger());
      Response response = await dio.get("https://vapi.verifyme.ng/v1/countries");
      return Right(StateLgaResponse.fromJson(jsonDecode(jsonEncode(response.data))));
    } on DioError catch (e) {
      debugPrint(e.response.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      debugPrint(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, StateLgaResponse>> getStates({
    required String countryCode
  }) async {
    try {
      Dio dio = Dio();
      dio.interceptors.add(PrettyDioLogger());
      Response response = await dio.get("https://vapi.verifyme.ng/v1/countries/$countryCode/states");
      return Right(StateLgaResponse.fromJson(jsonDecode(jsonEncode(response.data))));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, StateLgaResponse>> getLGAs({
    required String stateCode
  }) async {
    try {
      Dio dio = Dio();
      dio.interceptors.add(PrettyDioLogger());
      Response response = await dio.get("https://vapi.verifyme.ng/v1/states/$stateCode/lgas");
      return Right(StateLgaResponse.fromJson(jsonDecode(jsonEncode(response.data))));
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
    try {
      var data = {
        "name": name,
        "dob": dob,
        "profession": profession,
        "state": state,
        "longitude": longitude,
        "latitude":latitude,
        "preferredAgeRange": preferredAgeRange,
        "preferredLocationRadius": preferredLocationRadius,
        "profileImage": profileImage,
        "profileAudio": profileAudio,
        "prospect": prospect,
        "religion": religion,
        "takeOnReligion": takeOnReligion,
        "uploads": uploads
      };

      var nonNullBody = removeNullValues(data);

      Response response = await connect().patch("users/basic", data: nonNullBody);
      return Right(User.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, User>> updateAdvanceProfile({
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
  }) async {
    try {
      var data = {
        "personalCharacteristics": traits,
        "height": height,
        "weight": weight,
        "hairColor": hairColor,
        "eyeColor": eyeColor,
        "bodyType": bodyType,
        "genotype": genotype,
        "bloodGroup": bloodGroup,
        "skinTone": skinTone,
        "countryOfOrigin": countryOfOrigin,
        "stateOfOrigin": stateOfOrigin,
        "localGovArea": localGovArea,
        "languagesSpoken": languagesSpoken,
        "maritalStatus": maritalStatus,
        "numChildren": numChildren
      };

      var nonNullBody = removeNullValues(data);

      Response response = await connect().patch("users/advanced", data: nonNullBody);
      return Right(User.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<CountryStateData?> getCountriesAndState() async {
    try {
      Dio dio = Dio();
      var response = await dio.get("https://countriesnow.space/api/v0.1/countries/states",
          options: Options(followRedirects: true, headers: {
            "Accept": "application/json",
          }));
      CountryStateData responseData = CountryStateData.fromJson(response.data);
      return responseData;
    } on DioError catch (err) {

      var res = resModelFromJson(err.response?.data);
      // if(res.errors != null){
      //   showCustomToast(formatErrors(res.errors));
      // }
      debugPrint(err.toString());
      return null;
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

  Future<Either<ResModel, SingleUploadResponse>> uploadImage({required String image, bool isAudio = false}) async {
    try {
      LoggerForApp.debug(image);

      // if (!File(image).existsSync()) {
      //   throw Exception("File not found at paths: $image");
      // }

      var formData = FormData();

      if(isAudio){
        // Normalize the file path

        // formData = FormData.fromMap({
        //   "audio": await MultipartFile.fromFile(
        //     image,
        //     contentType: MediaType('audio', 'm4a'),
        //   ),
        // });
        formData.files.add(MapEntry("audio", await MultipartFile.fromFile(image, contentType: MediaType('audio', 'm4a'))));

      }else{
        formData.files.addAll([
          // isAudio? MapEntry("audio", await MultipartFile.fromFile(image, contentType: MediaType('audio', 'wav'))):
          MapEntry("image", await MultipartFile.fromFile(image, contentType: MediaType('image', 'jpeg'))),
        ]);
      }

      Response response = await connect(useFormData: true).post(isAudio? "upload/audio":"upload/image", data: formData);
      return Right(SingleUploadResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      LoggerForApp.debug(e);
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e);
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, MultipleUploadResponse>> uploadImages({required List<String> images}) async {
    try {
      FormData formData = FormData();

      for (var e in images) {
        String? type = lookupMimeType(e);
        String fileType = type??"";
        String useType = fileType.contains("image")?"image":"video";
        String useFinal = fileType.contains("image")?"jpeg":"mp4";

        formData.files.addAll([
          MapEntry("images", await MultipartFile.fromFile(e, contentType: MediaType(useType, useFinal))),
        ]);
      }
      Response response = await connect().post("upload/images", data: formData);
      return Right(MultipleUploadResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, MultipleUploadResponse>> uploadVideos({required List<String> images}) async {
    try {
      FormData formData = FormData();

      for (var e in images) {
        String? type = lookupMimeType(e);
        String fileType = type??"";
        String useType = fileType.contains("image")?"image":"video";
        String useFinal = fileType.contains("image")?"jpeg":"mp4";

        formData.files.addAll([
          MapEntry("videos", await MultipartFile.fromFile(e, contentType: MediaType(useType, useFinal))),
        ]);
      }
      Response response = await connect().post("upload/videos", data: formData);
      return Right(MultipleUploadResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }



}