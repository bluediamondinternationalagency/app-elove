import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../model/default.model.dart';
import '../../model/recommendation-response.dart';
import 'base.api.service.dart';

class ExploreService {

  Future<Either<ResModel, RecommendationResponse>> getRecommendation({int? page, int? limit}) async {
    try {
      Response response = await connect().get("recommendations?limit=${limit??50}&page=${page??1}");
      return Right(RecommendationResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> sendGesture({String? message, required String recipientId, required String type}) async {
    try {
      Response response = await connect().post("gestures", data:{
        "recipientId": recipientId,
        "type": type,
        "message": message
      });
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

}