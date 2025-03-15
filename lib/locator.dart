import 'package:get_it/get_it.dart';
import 'package:e_love_lounge/screens/home/chat/chat.vm.dart';

import 'data/repository/repository.service.dart';
import 'data/services/local/cache.service.dart';
import 'data/services/local/locale.service.dart';
import 'data/services/local/location.service.dart';
import 'data/services/local/navigation.service.dart';
import 'data/services/local/notification.service.dart';
import 'data/services/local/storage.service.dart';
import 'data/services/local/theme.service.dart';
import 'data/services/local/user.service.dart';
import 'data/services/web/authentication.service.dart';
import 'data/services/web/chat.service.dart';
import 'data/services/web/explore.service.dart';
import 'data/services/web/feed.service.dart';
import 'data/services/web/store.service.dart';
import 'screens/auth/auth_selector/auth.selector.vm.dart';
import 'screens/auth/forget-password/forgot.password.vm.dart';
import 'screens/auth/login/login.vm.dart';
import 'screens/auth/sign_up/signup.vm.dart';
import 'screens/base.vm.dart';
import 'screens/home/assets/add.assets.vm.dart';
import 'screens/home/bottom.nav.vm.dart';
import 'screens/home/chat/chat-home-vm.dart';
import 'screens/home/explore/explore.vm.dart';
import 'screens/home/explore/filter/filter.vm.dart';
import 'screens/home/feeds/activity/activity.vm.dart';
import 'screens/home/feeds/activity/contest/contest.vm.dart';
import 'screens/home/feeds/activity/create-feed/create-feed.vm.dart';
import 'screens/home/feeds/activity/feed-details/feed-details.vm.dart';
import 'screens/home/feeds/feed-home.vm.dart';
import 'screens/home/feeds/leader-board/leader-board.vm.dart';
import 'screens/home/feeds/material-point/material-point.vm.dart';
import 'screens/home/match/match.vm.dart';
import 'screens/home/notification/notification.vm.dart';
import 'screens/home/profile/advance-profile/advance.profile.home.vm.dart';
import 'screens/home/profile/edits/profile.edit.vm.dart';
import 'screens/home/profile/profile.home.vm.dart';
import 'screens/home/profile/setting/setting.vm.dart';

GetIt locator = GetIt.I;

setupLocator() {
  registerViewModel();
  setUpServices();
}

setUpServices(){
  locator.registerLazySingleton<NavigationService>(() => NavigationService());
  locator.registerLazySingleton<StorageService>(() => StorageService());
  locator.registerLazySingleton<Repository>(() => Repository());
  locator.registerLazySingleton<AppCache>(() => AppCache());
  locator.registerLazySingleton<UserService>(() => UserService());
  locator.registerLazySingleton<ThemeModel>(() => ThemeModel());
  locator.registerLazySingleton<LocaleService>(() => LocaleService());
  locator.registerLazySingleton<ExploreService>(() => ExploreService());
  locator.registerLazySingleton<LocationViewModel>(() => LocationViewModel());
  locator.registerLazySingleton<AuthenticationService>(() => AuthenticationService());
  locator.registerLazySingleton<NotificationService>(() => NotificationService());
  locator.registerLazySingleton<StoreService>(() => StoreService());
  locator.registerLazySingleton<ChatServices>(() => ChatServices());
  locator.registerLazySingleton<FeedServices>(() => FeedServices());
}

registerViewModel(){
  /* TODO Setup viewModels*/
  locator.registerFactory<BaseViewModel>(() => BaseViewModel());
  locator.registerFactory<AuthSelectorViewModel>(() => AuthSelectorViewModel());
  locator.registerFactory<SignUpViewModel>(() => SignUpViewModel());
  locator.registerFactory<LoginViewModel>(() => LoginViewModel());
  locator.registerFactory<BottomNavigationViewModel>(() => BottomNavigationViewModel());
  locator.registerFactory<ExploreHomeViewModel>(() => ExploreHomeViewModel());
  locator.registerFactory<ForgotPasswordViewModel>(() => ForgotPasswordViewModel());
  locator.registerFactory<ProfileEditViewModel>(() => ProfileEditViewModel());
  locator.registerFactory<ProfileHomeViewModel>(() => ProfileHomeViewModel());
  locator.registerFactory<SettingsViewModel>(() => SettingsViewModel());
  locator.registerFactory<AddAssetViewModel>(() => AddAssetViewModel());
  locator.registerFactory<NotificationViewModel>(() => NotificationViewModel());
  locator.registerFactory<MatchHomeViewModel>(() => MatchHomeViewModel());
  locator.registerFactory<ChatViewModel>(() => ChatViewModel());
  locator.registerFactory<ChatHomeViewModel>(() => ChatHomeViewModel());
  locator.registerFactory<AdvanceProfileViewModel>(() => AdvanceProfileViewModel());
  locator.registerFactory<FeedHomeViewModel>(() => FeedHomeViewModel());
  locator.registerFactory<ActivityViewModel>(() => ActivityViewModel());
  locator.registerFactory<FeedDetailViewModel>(() => FeedDetailViewModel());
  locator.registerFactory<CreateFeedViewModel>(() => CreateFeedViewModel());
  locator.registerFactory<LeaderBoardViewModel>(() => LeaderBoardViewModel());
  locator.registerFactory<MaterialPointViewModel>(() => MaterialPointViewModel());
  locator.registerFactory<FilterViewModel>(() => FilterViewModel());
  locator.registerFactory<ContestViewModel>(() => ContestViewModel());
}