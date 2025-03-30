import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';
import 'package:e_love_lounge/utils/remove-null-values.dart';

import '../../../utils/app_logger.dart';
import '../../model/default.model.dart';
import '../../model/get-filter-response.dart';
import '../../model/match-response.dart';
import '../../model/recieved-match-request.dart';
import '../../model/recommendation-response.dart';
import '../../model/sent-match-response.dart';
import '../../model/un-match-response.dart';
import 'base.api.service.dart';

class ExploreService {

  Future<Either<ResModel, RecommendationResponse>> getRecommendation({int? page, int? limit}) async {
    try {
      Response response = await connect().get("recommendations?limit=${limit??50}&page=${page??1}");
      return Right(RecommendationResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      LoggerForApp.debug(e.response.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, GetFilterResponse>> getFilters() async {
    try {
      Response response = await connect().get("users/filter");
      return Right(GetFilterResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      LoggerForApp.debug(e.response.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> sendGesture({String? message, required String recipientId, required String type}) async {
    try {
      var data = type == "heart" || type == "wave"?{
        "recipientId": recipientId,
      }: {
        "recipientId": recipientId,
        "message": message
      };
      Response response = await connect().post("gestures/$type", data: data);
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> updateFilter(
      bool clear, {
    List<String>? traits,
    String? hairColor,
    String? eyeColor,
    String? bodyType,
    num? bigHeight,
    num? smallHeight,
    num? smallWeight,
    num? bigWeight,
    num? smallAge,
    num? bigAge,
    String? genotype,
    String? bloodGroup,
    String? skinTone,
    String? stateOfOrigin,
    String? maritalStatus,
    String? mustSpeak,
    num? numChildren,
  }) async {
    try {
      var data = clear ? {
        "ageRange": null,
        "heightRange": null,
        "weightRange":  null,
        "maritalStatus": null,
        "numChildren": null,
        "stateOfOrigin": null,
        "personalityTraits": null,
        "hairColor": null,
        "eyeColor": null,
        "genotype": null,
        "bodyType": null,
        "skinTone": null,
        "mustSpeak":  null
      }:
      {
        "ageRange": smallAge != null && bigAge != null? "$smallAge-$bigAge": null,
        "heightRange": smallHeight != null && bigHeight != null? "$smallHeight-$bigHeight": null,
        "weightRange": smallWeight != null && bigWeight != null? "$smallWeight-$bigWeight": null,
        "maritalStatus": maritalStatus,
        "numChildren": numChildren,
        "stateOfOrigin": stateOfOrigin,
        "personalityTraits": traits,
        "hairColor": hairColor,
        "eyeColor": eyeColor,
        "genotype": genotype,
        "bodyType": bodyType,
        "skinTone": skinTone,
        "mustSpeak": mustSpeak
      };
      Response response = await connect().patch("users/filter", data:clear ? data: removeNullValues(data));
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> rejectMatchRequest({required String recipientId}) async {
    try {
      Response response = await connect().patch("matches/requests/reject/$recipientId");
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, UnMatchResponse>> unMatch({required String matchId}) async {
    try {
      Response response = await connect().patch("matches/dissolve/$matchId");
      return Right(UnMatchResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<SentMatchResponse>>> sentMatchResponse() async {
    try {
      Response response = await connect().get("matches/requests/sent",);
      return Right(getSentMatchDataListFromJson(response.data));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<ReceivedMatchResponse>>> receivedMatchResponse() async {
    try {
      Response response = await connect().get("matches/requests/received",);
      return Right(getReceivedMatchDataListFromJson(response.data));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<MatchResponse>>> matchResponse() async {
    try {
      Response response = await connect().get("matches",);
      return Right(getMatchDataListFromJson(response.data));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

}