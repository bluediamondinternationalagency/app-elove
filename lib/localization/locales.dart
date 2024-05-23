import 'package:flutter_localization/flutter_localization.dart';

const List<MapLocale> LOCALES =[
  MapLocale("en", LocaleData.EN),
];

mixin LocaleData {
  static const String title = 'title';
  static const String emptyField = 'emptyField';
  static const String appName = 'appName';
  static const String welcome = 'welcome';
  static const String continues = 'continues';
  static const String soYouAreReady = 'soYouAreReady';
  static const String createAnAccount = 'createAnAccount';
  static const String iHaveAccount = 'iHaveAccount';
  static const String byCreating = 'byCreating';
  static const String honestQuestion = 'honestQuestion';
  static const String tapCheckMark = 'tapCheckMark';
  static const String whatsYourName = 'whatsYourName';
  static const String firstName = 'firstName';
  static const String lastName = 'lastName';
  static const String iAm = 'iAm';
  static const String enterPhoneNumber = 'enterPhoneNumber';
  static const String phoneNumber = 'phoneNumber';
  static const String weWillSend = 'weWillSend';
  static const String learnWhatHappens = 'learnWhatHappens';
  static const String male = 'male';
  static const String weHaveSentCode = 'weHaveSentCode';
  static const String pleaseCheckMessages = 'pleaseCheckMessages';
  static const String female = 'female';
  static const String codeSentTo = 'codeSentTo';
  static const String enterCode = 'enterCode';
  static const String resendCode = 'resendCode';
  static const String verificationSuccessful = 'verificationSuccessful';
  static const String enterVerificationCode = 'enterVerificationCode';
  static const String phoneVerified = 'phoneVerified';
  static const String whatsYourEmail = 'whatsYourEmail';
  static const String whatsYourEmailReason = 'whatsYourEmailReason';
  static const String enterEmail = 'enterEmail';
  static const String createLoginPin = 'createLoginPin';
  static const String enterFourDigitPin = 'enterFourDigitPin';
  static const String showOrHide = 'showOrHide';
  static const String confirmPin = 'confirmPin';
  static const String enterPinAgain = 'enterPinAgain';
  static const String accountCreatedSuccessfully = 'accountCreatedSuccessfully';
  static const String loginToContinue = 'loginToContinue';
  static const String newUser = 'newUser';
  static const String createAccount = 'createAccount';
  static const String login = 'login';
  static const String enterPinToContinue = 'enterPinToContinue';
  static const String forgotPin = 'forgotPin';
  static const String forgotPassword = 'forgotPassword';
  static const String switchAccount = 'switchAccount';
  static const String not = 'notUser';
  static const String welcomeUser = 'welcomeUser';
  static const String emptyPhoneNumber = 'emptyPhoneNumber';
  static const String invalidPhoneNumber = 'invalidPhoneNumber';
  static const String password8 = 'password8';
  static const String passwordNumber = 'passwordNumber';
  static const String passwordCapital = 'passwordCapital';
  static const String passwordSmall = 'passwordSmall';
  static const String passwordSign = 'passwordSign';
  static const String resetLoginPassword = 'resetLoginPassword';
  static const String setLoginPassword = 'setLoginPassword';
  static const String phoneNumberExists = 'phoneNumberExists';
  static const String enterPassword = 'enterPassword';
  static const String confirmPassword = 'confirmPassword';
  static const String materialPoints = 'materialPoints';
  static const String assets = 'assets';
  static const String filter = 'filter';
  static const String logOut = 'logOut';
  static const String confirmLogOut = 'confirmLogOut';
  static const String recoverWith = 'recoverWith';
  static const String emailAddress = 'emailAddress';
  static const String enterCodeToReset = 'enterCodeToReset';
  static const String loading = 'loading';
  static const String confirmPasswordSamePassword = 'confirmPasswordSamePassword';


  static const Map<String, dynamic> EN = {
    emptyPhoneNumber: "Phone Number cannot be empty",
    materialPoints: "Material Points",
    loading: "Loading..",
    emailAddress: "Email Address",
    enterCodeToReset: "Enter the code to reset your password",
    recoverWith: "I want to recover my password with...",
    forgotPassword: "Forgot Password",
    logOut: "Log out",
    confirmLogOut: "Confirm Log out",
    assets: "Assets",
    filter: "Filter",
    password8: "8 characters minimum",
    enterPassword: "Enter Password",
    confirmPassword: "Confirm Password",
    phoneNumberExists: "Please use another number as this number exists already",
    resetLoginPassword: "Reset login password",
    setLoginPassword: "Create login password",
    passwordNumber: "A number",
    passwordCapital: "CAPITAL letter",
    passwordSmall: "small letter",
    confirmPasswordSamePassword: "Confirm password Must be equal to password",
    passwordSign: "Password must contain signs (\$-@!*)",
    invalidPhoneNumber: "Invalid Phone Number",
    not: 'Not %a?  ',
    welcomeUser: 'Welcome',
    switchAccount: 'Switch account',
    forgotPin: 'Forgot PIN',
    enterPinToContinue: 'Enter PIN to continue',
    login: 'Login',
    createAccount: 'Create Account',
    newUser: 'New user? ',
    loginToContinue: 'Login to continue',
    title: 'Localization',
    accountCreatedSuccessfully: 'Your account has been created successfully',
    enterPinAgain: 'Enter you PIN again to confirm',
    confirmPin: 'Confirm PIN',
    showOrHide: 'Show/Hide',
    createLoginPin: 'Create login PIN',
    enterFourDigitPin: 'Enter a four digit PIN you will remember',
    enterEmail: 'Enter email',
    whatsYourEmail: 'What’s your email?',
    whatsYourEmailReason: 'Verify your email so you don’t lose access to your account.',
    phoneVerified: 'Phone number verification complete',
    emptyField: "Field cannot be empty",
    appName: 'R4M',
    resendCode: 'Resend Code',
    verificationSuccessful: 'verification successful',
    enterVerificationCode: 'Enter verification code',
    codeSentTo: 'Code sent to ',
    enterCode: 'Enter the code',
    pleaseCheckMessages: 'Please check your messages.',
    weHaveSentCode: 'We’ve sent you a verification code!',
    weWillSend: 'We will send a text with a verification code. ',
    learnWhatHappens: 'Learn what happens when your number changes',
    iAm: 'I am ...',
    enterPhoneNumber: 'Enter your number',
    phoneNumber: 'Phone Number',
    male: 'MALE',
    female: 'FEMALE',
    whatsYourName: 'What is your name?',
    welcome: 'Welcome!',
    firstName: 'First Name',
    lastName: 'Last Name',
    continues: 'Continue',
    soYouAreReady: 'so you are ready for marriage?',
    createAnAccount: 'Create an account',
    iHaveAccount: 'I already have an account',
    tapCheckMark: 'Promise yourself by tapping on the checkmark',
    honestQuestion: 'True relationship requires honesty. Do you promise to be an honest person?',
    byCreating: 'By tapping “Create an account” or “I already have anaccout”, you agree to our Terms. Learn how we process your data in our Privact Policy and Cookies Policy',




  };

}