// import 'dart:convert';
// import 'dart:io';
// import 'package:flutter_local_notifications/flutter_local_notifications.dart';
// import 'package:fantasy_app/Constant/string_constant.dart';
// import 'package:fantasy_app/Custom/height_box.dart';
// import 'package:fantasy_app/Database/app_preference.dart';
// import 'package:fantasy_app/Model/challenge_joined_user_model.dart';
// import 'package:fantasy_app/Model/contest_model.dart';
// import 'package:fantasy_app/Model/contest_transaction_model.dart';
// import 'package:fantasy_app/Model/get_ticket_user_model.dart';
// import 'package:fantasy_app/Model/reward_shop_model.dart';
// import 'package:fantasy_app/Model/transaction_model.dart';
// import 'package:fantasy_app/Model/upcoming_match_model.dart';
// import 'package:fantasy_app/Model/user_details_model.dart';
// import 'package:fantasy_app/Utils/app_route.dart';
// import 'package:fantasy_app/all_repo/dashboard_repo.dart';
// import 'package:fantasy_app/main.dart';
//
// class NotificationService {
//   FirebaseMessaging messaging = FirebaseMessaging.instance;
//   final FlutterLocalNotificationsPlugin _flutterLocalNotificationsPlugin =
//   FlutterLocalNotificationsPlugin();
//   void requestNotificationPermission() async {
//     NotificationSettings settings = await messaging.requestPermission(
//       alert: true, announcement: true,
//       badge: true, carPlay: true,
//       criticalAlert: true, provisional: true, sound: true,
//     );
//     if (settings.authorizationStatus == AuthorizationStatus.authorized) {
//       // if (kDebugMode) {print('user granted permission');}
//     } else if (settings.authorizationStatus ==
//         AuthorizationStatus.provisional) {
//    //   if (kDebugMode) {print('user granted provisional permission');}
//     } else {
//     //  if (kDebugMode) {print('user denied permission');}
//     }
//   }
//
// //Fetch FCM Token
//   Future<String> getDeviceToken() async {
//     try{
//       NotificationSettings settings = await messaging.requestPermission(
//         alert: true, badge: true, sound: true,
//       );
//       final token = await messaging.getToken();
//
//    // if (kDebugMode) {
//    //
//    //   print("token=> $token");
//    // }
//       return token!;
//     }catch(e){return '';}
//   }
//   //function to initialise flutter local notification plugin to show notifications for android when app is active
//   void initLocalNotifications( BuildContext context,
//        RemoteMessage message) async {
//     var androidInitializationSettings =
//     const AndroidInitializationSettings('@mipmap/icon_legend');
//     var iosInitializationSettings = const DarwinInitializationSettings();
//     var initializationSetting = InitializationSettings(
//         android: androidInitializationSettings, iOS: iosInitializationSettings);
//     await _flutterLocalNotificationsPlugin.initialize(initializationSetting,
//         onDidReceiveNotificationResponse: (payload) {
//           // handle interaction when app is active for android
//           handleMessage(context, message);
//         });
//   }
//   Future<void> firebaseInit(BuildContext context) async {
//
//     FirebaseMessaging.onMessage.listen((message)  {
//       RemoteNotification? notification = message.notification;
//       if (notification != null) {
//         if(userId != null && (userId?.isNotEmpty??false)){
//           LiveScoreRepo dashboardRepo=LiveScoreRepo();
//           dashboardRepo.getNotificationCount();
//         }
//      //   if (kDebugMode) {
//           // log('Data notification: ${message.data.toString()}');
//           // print("message notification ${message.data.toString()}");}
//         if (Platform.isIOS) {foregroundMessage();}
//         if (Platform.isAndroid) {
//           initLocalNotifications(context, message);showNotification(message);
//         }
//       }
//     });
//   }
//   //handle tap on notification when app is in background or terminated
//   Future<void> setupInteractMessage(BuildContext context ) async {
//     FirebaseMessaging.onMessageOpenedApp.listen((event) {
//       if (event.data.isNotEmpty) {
//         handleMessage(context, event);
//       }
//     });
//     FirebaseMessaging.instance.getInitialMessage().then((RemoteMessage? message) {
//       if (message != null && message.data.isNotEmpty) {
//         handleMessage(context, message);
//       }
//     });
//   }
//   // function to show visible notification when app is active
//   Future<void> showNotification(RemoteMessage message) async {
//     // Check if notification is not null
//     if (message.notification != null && message.notification!.android != null) {
//       AndroidNotificationChannel channel = AndroidNotificationChannel(
//         message.notification!.android!.channelId?.toString() ?? 'default_channel',
//         message.notification!.android!.channelId?.toString() ?? 'Default Channel',
//         importance: Importance.high, showBadge: true, playSound: true,
//       );
//       AndroidNotificationDetails androidNotificationDetails =
//       AndroidNotificationDetails(
//         channel.id.toString(), channel.name.toString(),
//         importance: Importance.high, priority: Priority.high, playSound: true,
//       );
//       const DarwinNotificationDetails darwinNotificationDetails =
//       DarwinNotificationDetails(sound: 'default',
//         presentAlert: true, presentBadge: true, presentSound: true,
//       );
//       NotificationDetails notificationDetails = NotificationDetails(
//         android: androidNotificationDetails, iOS: darwinNotificationDetails,
//       );
//       // Delay showing the notification slightly to avoid any timing issues
//       Future.delayed(Duration.zero, () {
//         _flutterLocalNotificationsPlugin.show(0,
//           message.notification!.title ?? 'No title',
//           message.notification!.body ?? 'No body', notificationDetails,
//         );
//       });
//     }
//   }
//   Future foregroundMessage() async {
//     await FirebaseMessaging.instance
//         .setForegroundNotificationPresentationOptions(
//       alert: true, badge: true, sound: true,
//     );
//   }
//   Future<void> handleMessage(BuildContext context,RemoteMessage message
//       ) async {
//     betaVersion = await AppPreference.getString(StringConstant.betaVersion);
//     final matchJson = message.data['match'];
//     final chatData = message.data['chat'];
//     UpcomingMatchData? matchData;
//     ContestData? contestData;
//     ChallengeJoinedUser?  challengeJoinedUser;
//     TicketUserData? getTicketUserModel;
//     CategoryData? offerDetails ;
//     TransactionData? transactionData;
//     AccountDetails? accountDetails;
//     DataTransactionDeposit? dataTransactionDeposit;
//     totalLegendCoins = await AppPreference.getString(StringConstant.totalLegendCoins);
//     // if (kDebugMode) {print("message.data['screen'] ${message.data['screen']}");}
//     // if (kDebugMode) {
//     //   print("otp get state  ");
//     // }
//     if(userId?.isNotEmpty??false){
//       if (message.data['screen'] == '1') {
//         if (matchJson != null) {
//           // Parse the JSON string to create an instance of UpcomingMatchData
//           matchData = UpcomingMatchData.fromJson(json.decode(matchJson));
//           callNextScreen(context, AppRoute.contestTabViewPage,
//               argument: { 'upcomingMatchModel': matchData, 'isOpenJoinContest': false, 'index': 0,});
//         }
//       } else if (message.data['screen'] == '2') {
//         final offerJson = message.data['offer'];
//         offerDetails = CategoryData.fromJson(json.decode(offerJson));
//         callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,argument: {'index':2});
//         callNextScreen(context, AppRoute.offDiscountDetailsPage,argument: {'offerDetails':offerDetails,'screenType':1,'from':'notification'});
//       } else if (message.data['screen'] == '3') {
//         final withdrawalJson = message.data['withdrawlData'];
//         final accountDetailsJson = message.data['accountDetails'];
//         transactionData = TransactionData.fromJson(json.decode(withdrawalJson));
//         accountDetails=AccountDetails.fromJson(json.decode(accountDetailsJson));
//         callNextScreenThen(context, AppRoute.withDrawAmountDetails,(then){
//           callNextScreen(context, AppRoute.myTransactionsPage);
//         }, argument: {"screenType":transactionData.statusType==2?'1':transactionData.statusType==3?'3':'2',"transactionData":transactionData,'accountDetails':accountDetails});
//       } else if (message.data['screen'] == '4') {
//         matchData=UpcomingMatchData.fromJson(json.decode(matchJson));
//         //callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,argument: {'index':0});
//         callNextScreen(context, AppRoute.contestTabViewPage,
//             argument: { 'upcomingMatchModel': matchData, 'isOpenJoinContest': false, 'index': 0,});
//       } else if (message.data['screen'] == '5') {
//         final winningJson = message.data['winningData'];
//         dataTransactionDeposit = DataTransactionDeposit.fromJson(json.decode(winningJson));
//         callNextScreenThen(context, AppRoute.entryPaid,(then){
//           callNextScreen(context, AppRoute.myTransactionsPage);
//         }, argument: {'screenType':'2','data':dataTransactionDeposit});
//       } else if (message.data['screen'] == '6') {
//         final matchJson = message.data['match'];
//         final contestJson = message.data['contest'];
//         matchData = UpcomingMatchData.fromJson(json.decode(matchJson));
//         contestData = ContestData.fromJson(json.decode(contestJson));
//         callNextScreenThen(context, AppRoute.contestDetailPage,(then){
//           // callNextScreen(context, AppRoute.contestTabViewPage,argument: { 'upcomingMatchModel': matchData, 'isOpenJoinContest': false, 'index': 0,});
//         }, argument: { 'upcomingMatchModel': matchData, 'contestModel': contestData, 'fromIndex': 0,});
//       }else if(message.data['screen'] == '7'){
//         challengeJoinedUser = ChallengeJoinedUser.fromJson(json.decode(chatData));
//         callNextScreenThen(context, AppRoute.challengeChat,(then){
//           callNextScreen(context, AppRoute.chatScreen);
//         }, argument: { 'challengeJoinedUser':challengeJoinedUser});
//       }else if(message.data['screen'] == '8'){
//         final ticketData = message.data['ticketData'];
//         getTicketUserModel = TicketUserData.fromJson(json.decode(ticketData));
//         callNextScreenThen(context, AppRoute.supportChatScreenPage,(then){
//          // callNextScreen(context, AppRoute.pastTicketViewPage);
//         }, argument: {"ticketId":getTicketUserModel.sId, "from": "listView",});
//       } else if(message.data['screen'] == '9'){
//         callNextScreen(context, AppRoute.myBalancePage);
//       }
//       else if(message.data['screen'] == '10'){
//         //otp verify screen
//       }else if(message.data['screen'] == '11'){
//         callNextScreen(context, AppRoute.pendingProfile);
//       } else {
//         callNextScreen(context, AppRoute.notificationViewPage);
//       }
//     }else{
//       callNextScreen(context, AppRoute.initialPage);
//     }
//
//   }
// }
