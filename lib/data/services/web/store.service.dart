import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:e_love_lounge/data/model/user.model.dart';
import 'package:mime/mime.dart';
import 'package:http_parser/http_parser.dart';

import '../../model/check.number.model.dart';
import '../../model/country-state-response.dart';
import '../../model/default.model.dart';
import '../../model/image-upload-response.dart';
import '../../model/login.model.dart';
import '../../model/notification-response.dart';
import '../../model/rose-offer-response.dart';
import 'base.api.service.dart';

class StoreService {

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

  Future<Either<ResModel, RosePackResponse>> getRoseOffers() async {
    try {
      Response response = await connect().get("store/available/rose-packs");
      return Right(RosePackResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<NotificationResponse>>> getNotification() async {
    try {
      Response response = await privateConnect().get("notifications");
      return Right(getNotificationDataListFromJson(response.data));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, GetClaimableGesture>> getClaimableOffers() async {
    try {
      Response response = await connect().get("gestures/claimable");
      return Right(GetClaimableGesture.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ClaimedGestureResponse>> claimOffers() async {
    try {
      Response response = await connect().patch("gestures/replenish");
      return Right(ClaimedGestureResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> buyRose(String transactionID, int amount) async {
    try {
      Response response = await connect().post("store/purchase/rose-pack", data: {
        "pack": amount,
        "transactionId": int.tryParse(transactionID)??0
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }


}