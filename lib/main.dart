import 'dart:async';
import 'package:app_links/app_links.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fantasy_app/Utils/app_utils.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/bloc_files/language_bloc/language_cubit.dart';
import 'package:fantasy_app/firebase_options.dart';
import 'package:package_info_plus/package_info_plus.dart';
import 'Views/Notification/notification_service.dart';
import 'bloc_files/dashboard/dashboard_cubit.dart';


String? userName;
String? fullName;
String? userId;
String? profileImage;
Position? position;
int initialTab=0;
int sportTab=0;
String? totalLegendCoins;
String? deviceToken;
bool isUserLogin=false;
bool isUserLicenseVerify=false;
bool aadharVerifyStatus=false;
bool panVerifyStatus=false;
String? aadharStatus;
Map<String,dynamic> webViewData={};
SportModel sportModel=SportModel();
BannerModel bannerModel=BannerModel();
final AppLinks appLinks = AppLinks();
final referalCode = TextEditingController();
String? betaVersion;
String? betaTransaction;
String? userTeamName;
bool? autoUpdate;
String savedLanguageCode='en';
dynamic unReadNotification=0;
dynamic unReadChallenge=0;
dynamic minApplicableBonus='0';
dynamic userWalletBonus='0';
bool screenShotPermission=true;
dynamic profileCompletePercentage='0';
final GlobalKey<NavigatorState> navigatorKey = GlobalKey<NavigatorState>();
PackageInfo? packageInfo ;
// @pragma('vm:entry-point')
// Future<void> _firebaseBackgroundHandler(RemoteMessage message) async {
//   await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
// }
// final NotificationService notificationService = NotificationService();
Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(statusBarColor: transparent));
  //await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  // await FirebaseAppCheck.instance.activate(
  //     appleProvider: kDebugMode
  //         ? AppleProvider.debug
  //         : AppleProvider.appAttestWithDeviceCheckFallback,
  //     androidProvider:
  //     kDebugMode ? AndroidProvider.debug : AndroidProvider.playIntegrity);
  // FirebaseAuth.instance.setLanguageCode('en');
  // FirebaseMessaging.onBackgroundMessage(_firebaseBackgroundHandler);
  // FlutterError.onError =(errorDetails) {
  //   FirebaseCrashlytics.instance.recordFlutterFatalError(errorDetails);
  // };

  // PlatformDispatcher.instance.onError=(error,stack){
  //   FirebaseCrashlytics.instance.recordError(error, stack);
  //   return true;
  // };
   if(await AppPreference.getString(StringConstant.profileCompletePercentage) == null){
     profileCompletePercentage='0';
   }else{
     profileCompletePercentage=await AppPreference.getString(StringConstant.profileCompletePercentage);
   }
  userName=await AppPreference.getString(StringConstant.userName);
  fullName=await AppPreference.getString(StringConstant.fullName);
  userId=await AppPreference.getString(StringConstant.userId);
  profileImage=await AppPreference.getString(StringConstant.profilePhoto);
  isUserLicenseVerify=await AppPreference.getBool(StringConstant.isLicenseVerify)??false;
  savedLanguageCode =await AppPreference.getString(StringConstant.savedLanguageCode) ??"en";
  await dotenv.load(fileName: ".env");
   packageInfo = await PackageInfo.fromPlatform();
  runApp( BlocProvider(
  create: (context) => LanguageCubit(savedLanguageCode),
  child: MyApp(initialLanguageCode: savedLanguageCode),
));
}

class MyApp extends StatefulWidget {
  final String? initialLanguageCode;
  const MyApp({super.key, this.initialLanguageCode});

  @override
  State<MyApp> createState() => _MyAppState();
}
class _MyAppState extends State<MyApp> {
  //final NotificationService notificationService = NotificationService();

  @override
  void initState() {
   // notificationService.requestNotificationPermission();
    context.read<LanguageCubit>().changeLanguage(widget.initialLanguageCode.toString(),context);
    super.initState();
  }

  @override
  void dispose() {
    // Remove observer when the widget is disposed
    super.dispose();
  }
  final LiveScoreRepo liveScoreRepo =LiveScoreRepo();
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
    BlocProvider(
      create: (context) => LanguageCubit(widget.initialLanguageCode.toString()),
    ),
    BlocProvider(
      create:(context) => DashboardCubit(liveScoreRepo),
    ),
      ],
      child: BlocBuilder<LanguageCubit, Locale>(
        builder: (context, locale) {
          return MaterialApp(
           navigatorKey: navigatorKey,
            debugShowCheckedModeBanner: false,
            title: 'FANTASY APP',
            locale: locale,
            supportedLocales: const [Locale('en'), Locale('hi')],
            localizationsDelegates: const [
              GlobalMaterialLocalizations.delegate,
              GlobalCupertinoLocalizations.delegate,
              GlobalWidgetsLocalizations.delegate,
            ],
            theme: ThemeData(
              inputDecorationTheme: const InputDecorationTheme(),
              textSelectionTheme: const TextSelectionThemeData(
                cursorColor: splashBgColor,
                selectionColor: sectionColor,
                selectionHandleColor: splashBgColor,
              ),
              checkboxTheme: CheckboxThemeData(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(3),
                ),
                checkColor: WidgetStateProperty.all(white),
                fillColor: WidgetStateProperty.all(fillColor),
                side: const BorderSide(color: textFieldBorderColor),
              ),
              elevatedButtonTheme: ElevatedButtonThemeData(
                style: ButtonStyle(
                  shape: WidgetStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                  backgroundColor: WidgetStateProperty.all(splashBgColor),
                  foregroundColor: WidgetStateProperty.all(white),
                  textStyle: WidgetStateProperty.all(const TextStyle(
                    color: white,
                    fontWeight: FontWeight.w500,
                  )),
                ),
              ),
            ),
          //  navigatorObservers: <NavigatorObserver>[AnalyticsService().getAnalyticsObserver()],
            initialRoute: AppRoute.initialPage,
            onGenerateRoute: AppRoute.generateRoute,
          );
        },
      ),
    );
  }
}

