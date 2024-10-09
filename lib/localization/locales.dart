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
  static const String materialTokens = 'materialTokens';
  static const String assets = 'assets';
  static const String filter = 'filter';
  static const String logOut = 'logOut';
  static const String confirmLogOut = 'confirmLogOut';
  static const String recoverWith = 'recoverWith';
  static const String emailAddress = 'emailAddress';
  static const String enterCodeToReset = 'enterCodeToReset';
  static const String loading = 'loading';
  static const String uploadBestPic = 'uploadBestPic';
  static const String addAtLeastThree = 'addAtLeastThree';
  static const String noOneCanSeeYou = 'noOneCanSeeYou';
  static const String inOrderToSend = 'inOrderToSend';
  static const String completeMyProfile = 'completeMyProfile';
  static const String remindMeLater = 'remindMeLater';
  static const String addPhoto = 'addPhoto';
  static const String uploadGenuinePics = 'uploadGenuinePics';
  static const String okay = 'okay';
  static const String cancel = 'cancel';
  static const String photoGallery = 'photoGallery';
  static const String videoGallery = 'videoGallery';
  static const String takeAVideo = 'takeAVideo';
  static const String takeAPhoto = 'takeAPhoto';
  static const String uploadYourProfileImage = 'uploadYourProfileImage';
  static const String selectAPhoto = 'selectAPhoto';
  static const String whenIsYourBirthday = 'whenIsYourBirthday';
  static const String whatAreYouLookingFor = 'whatAreYouLookingFor';
  static const String marriage = 'marriage';
  static const String justADate = 'justADate';
  static const String notSureYet = 'notSureYet';
  static const String committedRelationShip = 'committedRelationShip';
  static const String whatsYourTakeReligion = 'whatsYourTakeReligion';
  static const String itsVeryImportant = 'itsVeryImportant';
  static const String iDontReallyMind = 'iDontReallyMind';
  static const String christian = 'christian';
  static const String catholic = 'catholic';
  static const String muslim = 'muslim';
  static const String others = 'others';
  static const String iRatherNotSay = 'iRatherNotSay';
  static const String atheist = 'atheist';
  static const String whereAreYouLocated = 'whereAreYouLocated';
  static const String whatsYouReligiousBelief = 'whatsYouReligiousBelief';
  static const String selectYourState = 'selectYourState';
  static const String whatDoYouDoForWork = 'whatDoYouDoForWork';
  static const String jobTitle = 'jobTitle';
  static const String whoWouldYouLikeToSee = 'whoWouldYouLikeToSee';
  static const String age = 'age';
  static const String to = 'to';
  static const String maximumDistance = 'maximumDistance';
  static const String anyWhere = 'anyWhere';
  static const String allowUsSendYouNotification = 'allowUsSendYouNotification';
  static const String yourProfileIsNowVisible = 'yourProfileIsNowVisible';
  static const String addMoreInfoToIncrease = 'addMoreInfoToIncrease';
  static const String basicProfile = 'basicProfile';
  static const String addBasicInfo = 'addBasicInfo';
  static const String goToProfile = 'goToProfile';
  static const String illFinishLater = 'illFinishLater';
  static const String returnToExplore = 'returnToExplore';
  static const String profile = 'profile';
  static const String confirmPasswordSamePassword = 'confirmPasswordSamePassword';
  static const String goPremium = 'goPremium';
  static const String skip = 'skip';
  static const String seeTheBenefit = 'seeTheBenefit';
  static const String advanceProfile = 'advanceProfile';
  static const String standOutFromTheCrowd = 'standOutFromTheCrowd';
  static const String editProfile = 'editProfile';
  static const String increaseCharmingAppeal = 'increaseCharmingAppeal';
  static const String addNewMaterialPoint = 'addNewMaterialPoint';
  static const String viewAll = 'viewAll';
  static const String account = 'account';
  static const String yourAccountIsVerified = 'yourAccountIsVerified';
  static const String phoneAndEmailVerify = 'phoneAndEmailVerify';
  static const String settings = 'settings';
  static const String setting = 'setting';
  static const String privacyAndNotification = 'privacyAndNotification';
  static const String editProfileInfo = 'editProfileInfo';
  static const String photoBioInfo = 'photoBioInfo';
  static const String helpAndSupport = 'helpAndSupport';
  static const String faqHelpDesk = 'faqHelpDesk';
  static const String logout = 'logout';
  static const String signOutOfAccount = 'signOutOfAccount';
  static const String sendRoseWithMessage = 'sendRoseWithMessage';
  static const String youreOutOvInteraction = 'youreOutOvInteraction';
  static const String specialAssets = 'specialAssets';
  static const String theRose = 'theRose';
  static const String collectible = 'collectible';
  static const String claimCollectible = 'claimCollectible';
  static const String freeHeartAndWave = 'freeHeartAndWave';
  static const String selectPaymentMethod = 'selectPaymentMethod';
  static const String payWith = 'payWith';
  // static const String account = 'account';


  static const Map<String, dynamic> EN = {
    account: "Account",
    payWith: "Pay With ",
    selectPaymentMethod: "Select a payment method",
    collectible: "Collectibles",
    claimCollectible: "Claim Collectibles",
    freeHeartAndWave: "Free hearts and waves are replenished daily,\nbut you must log in to collect them.",
    specialAssets: "Special Assets",
    theRose: "The red rose is a special symbol; it tells\nthe recipient that they are special.",
    sendRoseWithMessage: "Send rose with a romantic message",
    youreOutOvInteraction: "Oops! You're running low on flowers. Get more to continue connecting.",
    yourAccountIsVerified: "Your account is verified",
    phoneAndEmailVerify: "Phone number and email verification",
    settings: "Settings",
    materialTokens: "Material Tokens",
    setting: "Setting",
    privacyAndNotification: "Privacy and Notification",
    editProfileInfo: "Edit Profile Info",
    photoBioInfo: "Profile bio info",
    helpAndSupport: "Help & support",
    faqHelpDesk: "FAQ, Help desk",
    logout: "Log Out",
    signOutOfAccount: "Log out of your account",
    // account: "Account",
    advanceProfile: "Advance Profile",
    viewAll: "View all",
    addNewMaterialPoint: "Add new material token",
    increaseCharmingAppeal: "Enhance your appeal by highlighting your best qualities. Profiles with more details have a 200% higher chance of matching.",
    standOutFromTheCrowd: "Stand out from the crowd by adding more information",
    goPremium: "Go premium",
    seeTheBenefit: "Explore the benefits of a premium account.",
    skip: "Skip",
    editProfile: "Edit Profile",
    emptyPhoneNumber: "Phone Number cannot be empty",
    basicProfile: "Basic Profile",
    profile: "Profile",
    illFinishLater: "I’ll finish later, ",
    returnToExplore: "return to explore",
    addBasicInfo: "Add basic profile information to increase your chances of finding a match.",
    goToProfile: "Go to Profile",
    addMoreInfoToIncrease: "Add more information to increase your chances of finding a match.",
    yourProfileIsNowVisible: "Your profile is now visible to others.",
    materialPoints: "Material Points",
    age: "Age",
    allowUsSendYouNotification: "Allow us to send you notification",
    to: "to",
    maximumDistance: "Maximum distance",
    anyWhere: "Anywhere",
    whoWouldYouLikeToSee: "Who would you like to see?",
    christian: "Christian",
    selectYourState: "Select your state",
    jobTitle: "Job Title",
    whatDoYouDoForWork: "What is your occupation?",
    whereAreYouLocated: "Which city or area are you based in?",
    atheist: "Atheist",
    iRatherNotSay: "I’d rather not say",
    catholic: "Catholic",
    others: "Others",
    muslim: "Muslim",
    whatsYouReligiousBelief: "What are your religious beliefs?",
    iDontReallyMind: "I don’t really mind",
    itsVeryImportant: "It is very important to me",
    whatsYourTakeReligion: "What is your view on dating someone with the same religious faith?",
    marriage: "Marriage",
    notSureYet: "Not sure yet",
    justADate: "Just a date",
    committedRelationShip: "A committed relationship",
    whenIsYourBirthday: "When is your date of birth?",
    whatAreYouLookingFor: "What are you looking for?",
    uploadYourProfileImage: "Upload your profile image",
    selectAPhoto: "Select a photo to use are your profile image or avatar.",
    okay: "Okay!",
    cancel: "Cancel",
    photoGallery: "Photo gallery",
    videoGallery: "Video gallery",
    takeAPhoto: "Take a photo",
    takeAVideo: "Take a Video",
    addPhoto: "Add Media",
    uploadGenuinePics: "Upload genuine photos of yourself. They should not display nudity and must not include avatars, landscapes, babies, or animal pictures.",
    remindMeLater: "Remind me later",
    completeMyProfile: "Complete my profile",
    inOrderToSend: "In order to send and receive gestures, your profile needs to be at least 50% complete. This helps people know who they are connecting with.",
    noOneCanSeeYou: "No one can see you",
    uploadBestPic: "Upload your best photos",
    addAtLeastThree: "Start with Adding 3 pictures so you can get noticed fast.",
    loading: "Loading..",
    emailAddress: "Email Address",
    enterCodeToReset: "Enter the code to reset your password",
    recoverWith: "I want to recover my password with...",
    forgotPassword: "Forgot Password",
    logOut: "Log out",
    confirmLogOut: "Confirm Log out",
    assets: "Assets",
    filter: "Filter",
    password8: "Minimum of 8 characters.",
    enterPassword: "Enter Password",
    confirmPassword: "Confirm Password",
    phoneNumberExists: "Please use another number as this number exists already",
    resetLoginPassword: "Reset login password",
    setLoginPassword: "Create a login password.",
    passwordNumber: "A number",
    passwordCapital: "CAPITAL letter",
    passwordSmall: "small letter",
    confirmPasswordSamePassword: "The confirm password field must match the password.",
    passwordSign: "Password must include special characters such as &, @, #, or *.",
    invalidPhoneNumber: "Invalid Phone Number",
    not: 'Not %a?  ',
    welcomeUser: 'Welcome',
    switchAccount: 'Switch account',
    forgotPin: 'Forgot PIN',
    enterPinToContinue: 'Enter PIN to continue',
    login: 'Login',
    createAccount: 'Create Account',
    newUser: 'New user? ',
    loginToContinue: "Log in to continue.",
    title: 'Localization',
    accountCreatedSuccessfully: "Your account has been created successfully.",
    enterPinAgain: 'Enter you PIN again to confirm',
    confirmPin: 'Confirm PIN',
    showOrHide: 'Show/Hide',
    createLoginPin: 'Create login PIN',
    enterFourDigitPin: 'Enter a four digit PIN you will remember',
    enterEmail: 'Enter email',
    whatsYourEmail: 'What’s your email?',
    whatsYourEmailReason: 'Verify your email to ensure you don\'t lose access to your account.',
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
    soYouAreReady: 'Are you ready for marriage?',
    createAnAccount: 'Create an account',
    iHaveAccount: 'I already have an account',
    tapCheckMark: 'Promise yourself by tapping on the checkmark',
    honestQuestion: 'Honesty is the foundation of a strong relationship. Will you commit to being honest and open?',
    byCreating: "By tapping 'Create an Account' or 'I Already Have an Account,' you agree to our Terms and Conditions. Learn how we process your data in our Privacy Policy and Cookies Policy.",




  };

}