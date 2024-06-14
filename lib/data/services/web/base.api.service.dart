import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:get_storage/get_storage.dart';

import '../../cache/config.dart';
import '../../cache/database-keys.dart';


connect({bool? useFormData}) {
  BaseOptions options = BaseOptions(
      baseUrl: Config.BASEURL,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      responseType: ResponseType.plain);
  Dio dio = Dio(options);
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        debugPrint(options.uri.path);
        debugPrint(Config.BASEURL);
        debugPrint(options.data.toString());
        final box = GetStorage();
        String? value = box.read(DbTable.TOKEN_TABLE_NAME);
        debugPrint("ACCESS TOKEN::: $value");
        if (value != null && value.isNotEmpty) {
          options.headers['Authorization'] = "Bearer $value";
          if(useFormData == true){
            options.headers['Accept'] = "multipart/form-data";
            options.headers['Content-Type'] = "multipart/form-data";
          }
        }
        return handler.next(options);
      },
      onResponse: (response, handler) async {
        debugPrint("SERVER RESPONSE::: ${response.data}");
        return handler.next(response);
      },
      onError: (DioError e, handler) async {

        if(e.response == null){
          // showCustomToast("Connect Internet to proceed");
          return handler.next(e);
        }else if(!isJson(e.response?.data)){
          // showCustomToast("Error processing the request");
          return handler.next(e);
        }else {
          debugPrint(e.response?.statusCode.toString());
          debugPrint(e.response?.data);
          debugPrint(e.response?.statusMessage);

          return handler.next(e);
        }
      },
    ),
  );

  return dio;
}


privateConnect({bool? useFormData}) {
  BaseOptions options = BaseOptions(
      baseUrl: Config.BASEURL,
      connectTimeout: const Duration(seconds: 60),
      receiveTimeout: const Duration(seconds: 60),
      responseType: ResponseType.plain);
  Dio dio = Dio(options);
  dio.interceptors.add(
    InterceptorsWrapper(
      onRequest: (options, handler) async {
        // debugPrint(options.uri.path);
        // debugPrint(Config.BASEURL);
        // debugPrint(options.data.toString());
        final box = GetStorage();
        String? value = box.read(DbTable.TOKEN_TABLE_NAME);
        // debugPrint("ACCESS TOKEN::: $value");
        if (value != null && value.isNotEmpty) {
          options.headers['Authorization'] = "Bearer $value";
          if(useFormData == true){
            options.headers['Accept'] = "multipart/form-data";
            options.headers['Content-Type'] = "multipart/form-data";
          }
        }
        return handler.next(options);
      },
      onResponse: (response, handler) async {
        // debugPrint("SERVER RESPONSE::: ${response.data}");
        return handler.next(response);
      },
      onError: (DioError e, handler) async {

        if(e.response == null){
          // showCustomToast("Connect Internet to proceed");
          return handler.next(e);
        }else if(!isJson(e.response?.data)){
          // showCustomToast("Error processing the request");
          return handler.next(e);
        }else {
          // debugPrint(e.response?.statusCode.toString());
          // debugPrint(e.response?.data);
          // debugPrint(e.response?.statusMessage);

          return handler.next(e);
        }
      },
    ),
  );

  return dio;
}

bool isJson(String str) {
  try {
    json.decode(str);
    return true;
  } catch (e) {
    return false;
  }
}