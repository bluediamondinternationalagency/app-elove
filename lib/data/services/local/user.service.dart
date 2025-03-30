import 'dart:convert';

import 'package:get_storage/get_storage.dart';
import 'package:e_love_lounge/data/repository/repository.service.dart';
import 'package:e_love_lounge/screens/auth/login/login.ui.dart';
import 'package:e_love_lounge/utils/dartz.x.dart';

import '../../../locator.dart';
import '../../../utils/app_logger.dart';
import '../../cache/database-keys.dart';
import '../../model/login.model.dart';
import '../../model/user.model.dart';
import 'navigation.service.dart';
import 'storage.service.dart';

StorageService storageService = locator<StorageService>();
UserService userService = locator<UserService>();
Repository _repository = locator<Repository>();

class UserService {
  User user = User();
  bool isUserLoggedIn = false;
  bool isUserServiceProvider = false;

  storeToken(LoginResponse? response) async {
    final box = GetStorage();
    box.write(DbTable.TOKEN_TABLE_NAME, response?.accessToken);
    box.write(DbTable.REFRESH_TOKEN_TABLE_NAME, response?.refreshToken);
    if(response?.user != null){
      await storeUser(response?.user);
    }
    isUserLoggedIn = true;
  }

  initializer() async {
    final box = GetStorage();
    String? userToken = box.read(DbTable.TOKEN_TABLE_NAME);
    if(userToken==null){
      user = User();
      isUserLoggedIn = false;
    }else{
      isUserLoggedIn = true;
      await getStoreUser();
    }
    LoggerForApp.debug("ACCESS TOKEN (AUTH)::: $userToken");
    LoggerForApp.debug("Is User Logged In:::: $isUserLoggedIn");
  }

  storeUser(User? response) async {
    LoggerForApp.debug("Store User");
    await storageService.storeItem(key: DbTable.USER_TABLE_NAME, value: jsonEncode(response));
    user = response??User();
  }

  logout() async {
    final box = GetStorage();
    box.erase();
    await storageService.deleteAllItems();
    isUserLoggedIn = false;
    user = User();
    locator<NavigationService>().navigateToAndRemoveUntilWidget(const LoginScreen());
  }


  Future<User?> getStoreUser()  async {
    String? data = await storageService.readItem(key: DbTable.USER_TABLE_NAME);
    if(data==null){
      var response = await _repository.getUser();
      if(response.isRight()){
        user = response.asRight();
        return user;
      }else{
        user = User();
        await logout();
        return null;
      }
    }else{
      User userResponse = User.fromJson(jsonDecode(data));
      user = userResponse;
      _repository.getUser();
      return user;
    }
  }

}