import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

class ThemeModel extends ChangeNotifier {
  bool _isDark = false;
  bool get isDark => _isDark;

  ThemeModel() {
    _isDark = false;
    // _preferences = SharedPreference();
    getPreferences();
  }

  changeTheme()async{
    _isDark = _isDark == true? false: true;
    setIsDark(_isDark);
    notifyListeners();
  }

  getPreferences() async {
    // _isDark = await _preferences.getTheme();
    notifyListeners();
  }

  setIsDark(bool value) {
    _isDark = value;
    // _preferences.setTheme(value);
    // storageService.storeItem(key: "theme", value: value.toString());
    value==true?
    SystemChrome.setSystemUIOverlayStyle( const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
    )):
    SystemChrome.setSystemUIOverlayStyle( const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.dark,
    ));
    notifyListeners();
  }
}