import 'package:r4m/screens/auth/sign_up/signup.ui.dart';

import '../../base.vm.dart';
import '../login/login.ui.dart';

class AuthSelectorViewModel extends BaseViewModel {

  navigateToSignUp(){
    navigationService.navigateToWidget(const HonestView());
  }

  navigateToLogin(){
    navigationService.navigateToWidget(const LoginScreen());
  }

}