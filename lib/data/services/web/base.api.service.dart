import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:get_storage/get_storage.dart';
import 'package:r4m/data/services/local/user.service.dart';
import 'package:r4m/data/services/local/user.service.dart';

import '../../../locator.dart';
import '../../cache/config.dart';
import '../../cache/database-keys.dart';
import '../local/storage.service.dart';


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
        print(options.uri.path);
        print(Config.BASEURL);
        print(options.data.toString());
        final box = GetStorage();
        String? value = box.read(DbTable.TOKEN_TABLE_NAME);
        print("ACCESS TOKEN::: $value");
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
        print("SERVER RESPONSE::: ${response.data}");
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
          print(e.response?.statusCode);
          print(e.response?.data);
          print(e.response?.statusMessage);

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