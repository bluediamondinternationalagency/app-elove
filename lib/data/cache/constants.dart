//Calling the .env api url
import 'package:flutter_dotenv/flutter_dotenv.dart';

import '../../locator.dart';
import '../services/local/cache.service.dart';

// NavigationService navigationService = locator<NavigationService>();
// UserService userService = locator<UserService>();
AppCache cache = locator<AppCache>();
// Repository repository = locator<Repository>();

String get baseUrl => dotenv.env['BASE_URL']!;
String get productionBaseUrl => dotenv.env['PRODUCTION_BASE_URL']!;
String get inviteURL => dotenv.env['INVITE_URL']!;
String get publicKey => dotenv.env['FLW_PUBLIC_KEY']!;
String get secretKey => dotenv.env['FLW_SECRET_KEY']!;