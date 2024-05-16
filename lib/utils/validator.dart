import 'package:r4m/utils/string-extensions.dart';

import '../localization/locales.dart';

const emailRegex = r'^(([^<>()[\]\\.,;:\s@\"]+(\.[^<>()[\]\\.,;:\s@\"]+)*)|(\".+\"))@((\[[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\.[0-9]{1,3}\])|(([a-zA-Z\-0-9]+\.)+[a-zA-Z]{2,}))$';
RegExp regEx = RegExp(r"(?=.*[a-z])(?=.*[0-9])\w+");

String? Function(String?)? emailValidator = (String? val) {
  String validate = val!.replaceAll(RegExp(r"\s+"), "");
  if (validate.isEmpty ||
      !RegExp(emailRegex).hasMatch(validate)) {
    return 'Enter valid email';
  }
  return null; // Return null for valid input
};

String? Function(String?)? passwordValidator = (String? val) {
  String value = val??"";
  RegExp regex = RegExp(r'[A-Z]');
  RegExp smallRegex = RegExp(r"[a-z]");
  RegExp numberRegex = RegExp(r'\d');
  RegExp signRegex = RegExp(r'[!@#$%^&*(),\-_.?":;{}|<>]');
  if (value.length < 7) {
    return "password must be more than seven (7) 😭";
  } else if (!regex.hasMatch(value)){
    return "password must contain CAPITAL letter 😭";
  } else if (!smallRegex.hasMatch(value)){
    return "password must contain small letter 😭";
  } else if (!numberRegex.hasMatch(value)){
    return "password must contain Numbers (0-9) 😭";
  } else if (!signRegex.hasMatch(value)){
    return "password must contain signs (\$-@!*) 😭";
  }
  return null;
};

String? Function(String?)? emptyValidator = (String? val) {
  String value = val??"";
  if(value.trim().isEmpty){
    return LocaleData.emptyField.convertString();
  }
};