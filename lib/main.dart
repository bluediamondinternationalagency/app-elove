import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_storage/get_storage.dart';
import 'package:oktoast/oktoast.dart';
import 'package:provider/provider.dart';
import 'package:e_love_lounge/styles/app_style.dart';

import 'data/cache/config.dart';
import 'data/services/local/locale.service.dart';
import 'data/services/local/navigation.service.dart';
import 'data/services/local/notification.service.dart';
import 'data/services/local/theme.service.dart';
import 'data/services/local/user.service.dart';
import 'data/services/web/chat.service.dart';
import 'firebase_options.dart';
import 'locator.dart';
import 'screens/auth/on_boarding/splash.screen.ui.dart';
import 'utils/app_logger.dart';


Future<void> main () async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  await dotenv.load(fileName: ".env");
  await GetStorage.init();


  await setupLocator();

  SystemChrome.setPreferredOrientations(
    [
      DeviceOrientation.portraitUp,
      DeviceOrientation.portraitDown,
    ],
  );

  SystemChrome.setSystemUIOverlayStyle(const SystemUiOverlayStyle(
    statusBarColor: Colors.transparent,
    statusBarIconBrightness: Brightness.light,
  ));

  //setup different deployment environment
  Config.appFlavor = Flavor.DEVELOPMENT;

  // Initialize and check login Status
  await locator<UserService>().initializer();
  await locator<LocaleService>().init();
  locator<ChatServices>().initSocket();
  NotificationService.initialize();


  runApp(const MyApp());
      (dynamic error, dynamic stack) {
    if (kDebugMode) {
      LoggerForApp.debug(error.toString());
      LoggerForApp.debug(stack.toString());
    }
  };
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
        create: (_) => ThemeModel(),
        child: Consumer<ThemeModel>(
            builder: (context, themeProvider, child) {
              return OKToast(
                  child: ScreenUtilInit(
                    //setup to fit into bigger screens
                    designSize: const Size(390, 844),
                    minTextAdapt: true,
                    splitScreenMode: true,
                    builder: (BuildContext context, Widget? child) {
                      return MaterialApp(
                        debugShowCheckedModeBanner: false,
                        navigatorKey: locator<NavigationService>().navigatorKey,
                        scaffoldMessengerKey: locator<NavigationService>().snackBarKey,
                        title: "eLove",
                        theme: Styles.themeData(themeProvider.isDark),
                        // onGenerateRoute: Routers.generateRoute,
                        supportedLocales: locator<LocaleService>().localization.supportedLocales,
                        localizationsDelegates: locator<LocaleService>().localization.localizationsDelegates,
                        home: const SplashScreen(),
                      );
                    },
                  ));
            }
        )
    );
  }
}
