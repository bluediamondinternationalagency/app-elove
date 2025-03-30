import 'dart:convert';

import 'package:dartz/dartz.dart';
import 'package:dio/dio.dart';

import '../../../utils/app_logger.dart';
import '../../../utils/remove-null-values.dart';
import '../../model/create-answer-response.dart';
import '../../model/create-post-response.dart';
import '../../model/default.model.dart';
import '../../model/get-answer-response.dart';
import '../../model/get-chellenges-responses.dart';
import '../../model/get-feed-response.dart';
import '../../model/get-leasderboard-response.dart';
import '../../model/get-vote-response.dart';
import '../../model/material-point-response.dart';
import 'base.api.service.dart';

class FeedServices {

  Future<Either<ResModel, List<GetChallengesResponse>>> getAllDailyChallenges() async {
    try {
      Response response = await connect().get("challenges/daily");
      return Right(getChallengesListFromJson(jsonEncode(jsonDecode(response.data))));
    } on DioError catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<GetLeaderBoardResponse>>> getLeaderBoardData() async {
    try {
      Response response = await connect().get("challenges/leaderboard/active");
      return Right(getGetLeaderBoardListFromJson(jsonEncode(jsonDecode(response.data))));
    } on DioError catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<Leaderboard>>> getLeaderVotesData({required String id, int? page, int? limit}) async {
    try {
      Map<String, dynamic> query = {
        "page": page,
        "limit": limit??100000000
      };
      Response response = await connect().get("leaderboard/$id", queryParameters: removeNullValues(query));
      return Right(GetLeaderVoteResponse.fromJson(jsonDecode(response.data)).leaderboard??[]);
    } on DioError catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      LoggerForApp.debug(e.toString());
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, GetFeedResponse>> getAllFeeds({int? page, int? limit}) async {
    try {
      Map<String, dynamic> query = {
        "page": page,
        "limit": limit??10000000
      };
      Response response = await connect().get("feeds", queryParameters: removeNullValues(query));
      return Right(GetFeedResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, ResModel>> claimChallenge({required String id}) async {
    try {
      Response response = await connect().post("challenges/daily/claim/$id");
      return Right(ResModel.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, List<MaterialPointResponse>>> getMaterialPoints() async {
    try {
      Response response = await connect().get("material-points/categories");
      return Right(getMaterialPointResponseListFromJson(jsonEncode(jsonDecode(response.data))));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, CreateAnswerResponse>> createAnswerToFeed({required String id, required String content}) async {
    try {
      Map<String, dynamic> data = {
        "questionId": id,
        "content": content
      };
      Response response = await connect().post("feeds/answers", data: data);
      return Right(CreateAnswerResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, CreatePostResponse>> createFeedPost({required String content}) async {
    try {
      Map<String, dynamic> data = {
        "content": content
      };
      Response response = await connect().post("feeds/questions", data: data);
      return Right(CreatePostResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }

  Future<Either<ResModel, GetAnswerResponse>> getAnswersForFeed(String id, {int? page, int? limit}) async {
    try {
      Map<String, dynamic> query = {
        "page": page,
        "limit": limit??10000000
      };
      Response response = await connect().get("feeds/answers/question/$id", queryParameters: removeNullValues(query));
      return Right(GetAnswerResponse.fromJson(jsonDecode(response.data)));
    } on DioError catch (e) {
      return Left(resModelFromJson(e.response?.data));
    } catch (e) {
      return Left(ResModel(message: e.toString()));
    }
  }


}