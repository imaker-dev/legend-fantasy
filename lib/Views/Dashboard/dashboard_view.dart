import 'dart:async';

import 'package:animated_bottom_navigation_bar/animated_bottom_navigation_bar.dart';
import 'package:app_links/app_links.dart';
import 'package:cached_network_image/cached_network_image.dart';
// import 'package:firebase_in_app_messaging/firebase_in_app_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:in_app_update/in_app_update.dart';
import 'package:lottie/lottie.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Dashboard/home_view.dart';
import 'package:fantasy_app/Views/Dashboard/drawer_screen.dart';
import 'package:fantasy_app/Views/Dashboard/middle_screen.dart';
import 'package:fantasy_app/Views/MyMatches/my_matches.dart';
import 'package:fantasy_app/Views/Dashboard/reward.dart';
import 'package:fantasy_app/Views/Wallet/add_cash_view.dart';
import 'package:fantasy_app/Views/Winners/winners_view.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/bloc_files/dashboard/dashboard_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class DashBoardView extends StatefulWidget {
  final int index;
  final bool? isFirstSignupBonus;
  final dynamic bonus;
  const DashBoardView(
      {super.key, required this.index, this.isFirstSignupBonus, this.bonus});
  static List<Widget> widgetOptions = <Widget>[
    const HomeView(),
    const MyMatches(),
    const Reward(),
    const WinnersView(),
  ];
  @override
  State<DashBoardView> createState() => DashBoardViewState();
}

class DashBoardViewState extends State<DashBoardView> {
  List<String> iconPaths = [
    ImagePathConstant.homeBottomBarImage,
    ImagePathConstant.myMatchBottomBarImage,
    ImagePathConstant.rewardBottomBarImage,
    ImagePathConstant.winnersBottomBarImage,
  ];
  int selectedIndex = 0;
  LiveScoreRepo dashboardRepo = LiveScoreRepo();
  // late StreamSubscription _linkSubscription;
  //final AppLinks _appLinks = AppLinks();
  @override
  void initState() {
    super.initState();
    initDeepLinkListener(context, appLinks);
    dashboardRepo.getNotificationCount();
    // notificationService.foregroundMessage();
    // notificationService.firebaseInit(context);
    // notificationService.setupInteractMessage(context);
    // inAppMessageNotification();
    checkForUpdate();
    // Use a post-frame callback to show the dialog after the first frame is built
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (widget.isFirstSignupBonus == true) {
        bonusDialog();
      }
    });
  }

  void bonusDialog() async {
    showDialog(
      // barrierDismissible: false,
      context: context,
      builder: (ctx) => AlertDialog(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
        backgroundColor: white,
        title: Text(
          "Congratulations!",
          style: TextThemeFile.black20Bold(context),
          textAlign: TextAlign.center,
        ),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text("You got sign up Bonus",
                style: TextThemeFile.black12Poppins(context)),
            sb(10),
            Text("₹${widget.bonus}",
                style:
                    TextThemeFile.guruTagLineFontColor16BoldPoppins(context)),
            sb(10),
            Lottie.asset('assets/reward.json', height: 150),
          ],
        ),
        actions: <Widget>[
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text("Okay"),
          ),
        ],
      ),
    );
  }

  void checkForUpdate() async {
    try {
      AppUpdateInfo info = await InAppUpdate.checkForUpdate();
      if (info.updateAvailability == UpdateAvailability.updateAvailable) {
        //  flexibleUpdateAvailable=false;
        // Start a flexible update
        if (autoUpdate == false) {
          InAppUpdate.startFlexibleUpdate().then((_) {
            // Complete the update after download is finished
            InAppUpdate.completeFlexibleUpdate();
          }).catchError((e) {
            // if (kDebugMode) {
            //   print("Flexible update failed: $e");
            // }
          });
        } else {
          InAppUpdate.performImmediateUpdate().catchError((e) {
            // if (kDebugMode) {
            //   print("Immediate update failed: $e");
            // }
            return AppUpdateResult.inAppUpdateFailed;
          });
        }
      }
    } catch (e) {
      // if (kDebugMode) {
      //   print("Update check failed: $e");
      // }
    }
  }
  // inAppMessageNotification() async {
  //   final fiam = FirebaseInAppMessaging.instance;
  //   await fiam.setMessagesSuppressed(false);
  //   await fiam.setAutomaticDataCollectionEnabled(true);
  // }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    Future.microtask(() async {
      // Fetch the latest aadharVerifyStatus and update state if changed
      final updatedStatus =
          context.read<DashboardCubit>().aadharVerifyStatus ?? false;
      if (updatedStatus != aadharVerifyStatus) {
        setState(() {
          aadharVerifyStatus = updatedStatus;
        });
      }
      aadharVerifyStatus =
          await AppPreference.getBool(StringConstant.aadharVerifyStatus) ??
              false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final scaffoldKey = GlobalKey<ScaffoldState>();
    return SafeArea(
      bottom: false,
      top: false,
      child: BlocProvider(
        create: (context) =>
            DashboardCubit(dashboardRepo)..updateIndex(widget.index),
        child: BlocListener<DashboardCubit, DashboardState>(
          listener: (context, state) {
            //update index of bottom-navigation
            if (state is DashboardInitial) {
              //initialize index with state
              selectedIndex = state.index;
              initialTab = sportTab;
            }
          },
          child: BlocBuilder<DashboardCubit, DashboardState>(
            builder: (context, state) {
              if (state is DashboardInitial) {
                selectedIndex = state.index;
                //get dashboard data

                // context.read<DashboardCubit>().getProfileImage();
              }
              final labels = [
                LocalizationService()
                    .getString('home', StringConstant.homeTitle),
                LocalizationService()
                    .getString('myMatch', StringConstant.myMatchTitle),
                LocalizationService()
                    .getString('reward', StringConstant.rewardTitle),
                LocalizationService()
                    .getString('winner', StringConstant.winnerTitle),
              ];
              return Scaffold(
                key: scaffoldKey,
                backgroundColor: transparent,
                extendBody: true,
                drawer: Drawer(
                  width: deviceWidth(context) * .75,
                  shape: const RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                  child: const DrawerScreen(),
                ),
                appBar: AppBar(
                  systemOverlayStyle: SystemUiOverlayStyle.light,
                  automaticallyImplyLeading: false,
                  flexibleSpace: Container(
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          end: Alignment.centerRight,
                          colors: [dashboardGradient1, dashboardGradient2],
                          stops: [0.2, 1.0]),
                    ),
                  ),
                  leadingWidth: 70,
                  leading: GestureDetector(
                    onTap: () {
                      if (scaffoldKey.currentState!.isDrawerOpen) {
                        scaffoldKey.currentState!.closeDrawer();
                      } else {
                        scaffoldKey.currentState!.openDrawer();
                      }
                    },
                    child: Padding(
                      padding: const EdgeInsets.all(8.0),
                      child: Container(
                        height: 16,
                        width: 16,
                        margin: const EdgeInsets.only(left: 10),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: borderColor,
                          border: Border.all(color: borderColor, width: 1),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(32),
                          child: CachedNetworkImage(
                            imageUrl:
                                profileImage ?? ImagePathConstant.networkImage2,
                            fit: BoxFit.cover,
                            errorWidget: (context, url, err) =>
                                Image.asset(ImagePathConstant.noProfileImage),
                          ),
                        ),
                      ),
                    ),
                    // (profileImage != "" && profileImage != null && profileImage != ' ')
                    //     ? CustomImage(profileImage ?? '', 15,const EdgeInsets.only(left: 14,right: 5), "network")
                    //     : const CustomImage(ImagePathConstant.dummyUserProfileImage,
                    //         15, EdgeInsets.only(left: 14,right: 5), "asset"),
                  ),
                  centerTitle: selectedIndex == 0,
                  title: Builder(
                    builder: (context) {
                      if (selectedIndex == -1) {
                        //live score tab
                        return Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            LocalizationService().getString(
                                'liveScore', StringConstant.liveScore),
                            style: TextThemeFile.white18BoldKunnari(context),
                          ),
                        );
                      } else if (selectedIndex == 0) {
                        return
                            // bannerModel.appIconLogo==""?
                            // SvgPicture.asset(
                            //   ImagePathConstant.appMainLogo,
                            //   height: getHeight(40, context),
                            // )

                            //   :
                            SvgPicture.asset(
                          ImagePathConstant.appMainLogo,
                          height: getHeight(40, context),
                        );
                      } else {
                        final labels = [
                          LocalizationService()
                              .getString('home', StringConstant.homeTitle),
                          LocalizationService().getString(
                              'myMatch', StringConstant.myMatchTitle),
                          LocalizationService()
                              .getString('reward', StringConstant.rewardTitle),
                          LocalizationService()
                              .getString('winner', StringConstant.winnerTitle),
                        ];
                        return Text(
                          labels[selectedIndex],
                          style: TextThemeFile.white18BoldKunnari(context),
                        );
                      }
                    },
                  ),
                  actions: [
                    Builder(
                      builder: (context) {
                        if (selectedIndex == 0 && selectedIndex != -1) {
                          return aadharVerifyStatus == true
                              ? Row(
                                  children: [
                                    Stack(
                                      children: [
                                        InkWell(
                                          overlayColor:
                                              WidgetStateColor.transparent,
                                          child: SvgPicture.asset(
                                              height: 22,
                                              width: 22,
                                              ImagePathConstant
                                                  .notificationIcon),
                                          onTap: () {
                                            callNextScreenThen(context,
                                                AppRoute.notificationViewPage,
                                                (then) {
                                              setState(() {});
                                            });
                                          },
                                        ),
                                        if (int.parse(
                                                unReadNotification.toString()) >
                                            0)
                                          Positioned(
                                              top: 0,
                                              right: 0,
                                              child: Container(
                                                padding:
                                                    const EdgeInsets.all(4.2),
                                                decoration: const BoxDecoration(
                                                    color: mainColor2,
                                                    shape: BoxShape.circle),
                                              ))
                                      ],
                                    ),
                                    Container(
                                      margin: const EdgeInsets.all(16),
                                      child: InkWell(
                                        overlayColor:
                                            WidgetStateColor.transparent,
                                        child: SvgPicture.asset(
                                            height: 22,
                                            width: 22,
                                            ImagePathConstant.walletIcon),
                                        onTap: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                                builder: (context) =>
                                                    AddCashView()),
                                          ).then((shouldUpdate) async {
                                            aadharVerifyStatus =
                                                await AppPreference.getBool(
                                                        StringConstant
                                                            .aadharVerifyStatus) ??
                                                    false;
                                          });
                                        },
                                      ),
                                    ),
                                  ],
                                )
                              : SizedBox(
                                  width: 44,
                                  height: 22,
                                  child: Container(),
                                );
                        } else if (selectedIndex == 2 && selectedIndex != -1) {
                          return Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  callNextScreen(
                                      context, AppRoute.myRewardsListPage);
                                  //callNextScreen(context, const MyRewardsList());
                                },
                                child: Container(
                                  padding: const EdgeInsets.only(right: 10),
                                  decoration: BoxDecoration(
                                    color: white.withOpacity(.1),
                                    borderRadius: BorderRadius.circular(50),
                                  ),
                                  margin: const EdgeInsets.only(right: 5),
                                  child: Row(
                                    children: [
                                      SvgPicture.asset(
                                          ImagePathConstant.goldStar),
                                      sbw(8),
                                      Text(totalLegendCoins.toString(),
                                          style:
                                              TextThemeFile.white16BoldPoppins(
                                                  context)),
                                    ],
                                  ),
                                ),
                              ),
                              sbw(5),
                              if (webViewData['rewardInfo'] != '') ...[
                                GestureDetector(
                                    onTap: () {
                                      callNextScreen(context, AppRoute.webView,
                                          argument: {'screenName': '10'});
                                    },
                                    child: SvgPicture.asset(
                                        ImagePathConstant.info))
                              ],
                              sbw(8)
                            ],
                          );
                        } else if (selectedIndex == 3 && selectedIndex != -1) {
                          return (webViewData['winnerShare'] != '')
                              ? InkWell(
                                  onTap: () {},
                                  overlayColor:
                                      WidgetStateProperty.all(transparent),
                                  child: SvgPicture.asset(
                                    ImagePathConstant.shareIcon,
                                  ),
                                )
                              : Container();
                        } else {
                          return Container();
                        }
                      },
                    ),
                    sbw(10),
                  ],
                ),
                floatingActionButtonLocation:
                    FloatingActionButtonLocation.centerDocked,
                floatingActionButton: FloatingActionButton(
                  onPressed: () {
                    if (!aadharVerifyStatus) {
                      showTopSnackBar(
                          context,
                          aadharStatus == "InReview"
                              ? "Your aadhaar details is in Review"
                              : "Please verify Aadhaar to access this section.",
                          warnToast);
                      Future.delayed(const Duration(seconds: 1), () async {
                        callNextScreenThen(context, AppRoute.verifyDetails,
                            (then) {
                          callNextScreenAndClearStack(
                              context, AppRoute.dashBoardViewPage,
                              argument: {'index': 0});
                        });
                      });
                    } else if (selectedIndex != -1) {
                      context.read<DashboardCubit>().updateIndex(-1);
                    }
                  },
                  backgroundColor: selectedIndex == -1 ? mainColor : white,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(50),
                  ),
                  child: Icon(
                    Icons.play_arrow_rounded,
                    color: selectedIndex == -1 ? white : blackBg,
                  ),
                ),
                body: selectedIndex == -1
                    ? MiddleScreen()
                    : DashBoardView.widgetOptions[selectedIndex],
                bottomNavigationBar: AnimatedBottomNavigationBar.builder(
                  itemCount: iconPaths.length,
                  tabBuilder: (int index, bool isActive) {
                    final color = isActive ? mainColor : activeText;
                    return Column(
                      mainAxisSize: MainAxisSize.min,
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          iconPaths[index],
                          colorFilter: ColorFilter.mode(
                              selectedIndex == -1 ? activeText : color,
                              BlendMode.srcIn),
                        ),
                        Text(
                          labels[index],
                          style: TextStyle(
                            color: selectedIndex == -1 ? activeText : color,
                            fontSize: ResponsiveUtil.textSize(context, 12),
                            fontWeight: FontWeight.bold,
                            letterSpacing: 1,
                            fontFamily: StringConstant.kunnari,
                          ),
                        ),
                      ],
                    );
                  },
                  shadow: const BoxShadow(
                    offset: Offset(0, 1),
                    blurRadius: 12,
                    spreadRadius: 0.7,
                    color: activeText,
                  ),
                  activeIndex: selectedIndex,
                  gapLocation: GapLocation.center,
                  notchSmoothness: NotchSmoothness.smoothEdge,
                  onTap: (index) {
                    if (index != 0 && !aadharVerifyStatus) {
                      showTopSnackBar(
                          context,
                          aadharStatus == "InReview"
                              ? "Your aadhaar details is in Review"
                              : "Please verify Aadhaar to access this section.",
                          warnToast);
                      Future.delayed(const Duration(seconds: 1), () async {
                        callNextScreenThen(context, AppRoute.verifyDetails,
                            (then) {
                          callNextScreenAndClearStack(
                              context, AppRoute.dashBoardViewPage,
                              argument: {'index': 0});
                        });
                      });
                    } else {
                      context.read<DashboardCubit>().updateIndex(index);
                    }
                  },
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

void initDeepLinkListener(BuildContext context, AppLinks appLinks) async {
  StreamSubscription linkSubscription =
      appLinks.uriLinkStream.listen((Uri? uri) async {
    if (uri?.pathSegments.isNotEmpty ?? false) {
      // Set a flag for deeplink navigation
      SharedPreferences prefs = await SharedPreferences.getInstance();
      await prefs.setBool('is_deeplink_navigation', true);

      final String firstPathSegment = uri?.pathSegments[0] ?? '';
      if (firstPathSegment == 'team') {
        String teamId = (uri?.pathSegments.length ?? 0) > 1
            ? (uri?.pathSegments[1] ?? '')
            : '';
        callNextScreenThen(context, AppRoute.deepLinkTeamPreview, (then) {},
            argument: {'teamId': teamId});
      }
      if (firstPathSegment == 'contest') {
        String matchId = (uri?.pathSegments.length ?? 0) > 0
            ? (uri?.pathSegments[1] ?? '')
            : '';
        String contestId = (uri?.pathSegments.length ?? 0) > 1
            ? (uri?.pathSegments[2] ?? '')
            : '';
        String contestCode = (uri?.pathSegments.length ?? 0) > 2
            ? (uri?.pathSegments[3] ?? '')
            : '';
        callNextScreenThen(context, AppRoute.deepLinkContestDetails, (then) {},
            argument: {
              'contestCode': contestCode,
              'matchId': matchId,
              'contestId': contestId
            });
      }
      if (firstPathSegment == 'profile') {
        String userId = (uri?.pathSegments.length ?? 0) > 0
            ? (uri?.pathSegments[1] ?? '')
            : '';
        callNextScreenThen(context, AppRoute.winnerProfile, (then) {},
            argument: {'userId': userId, 'sportList': StringConstant.sportIds});
      }
      if (firstPathSegment == 'refer') {
        String referCode = (uri?.pathSegments.length ?? 0) > 0
            ? (uri?.pathSegments[1] ?? '')
            : '';
        referalCode.text = referCode;
        AppPreference.setString(StringConstant.referCode, referCode);
        //callNextScreenThen(context, AppRoute.winnerProfile, (then){},argument: {'userId':userId,'sportList':StringConstant.sportIds});
      }
    }
  }, onError: (err) {
    // Error handling
  });
}
// void initDeepLinkListener(BuildContext context,AppLinks appLinks) {
//   StreamSubscription linkSubscription= appLinks.uriLinkStream.listen((Uri? uri) {
//     if (uri?.pathSegments.isNotEmpty??false) {
//       final String firstPathSegment = uri?.pathSegments[0]??'';
//       if (firstPathSegment == 'team') {
//         String teamId = (uri?.pathSegments.length??0) > 1 ? (uri?.pathSegments[1]??'') : '';
//         callNextScreenThen(context, AppRoute.deepLinkTeamPreview, (then){},argument: {'teamId':teamId});
//       }
//       if(firstPathSegment=='contest') {
//         String matchId = (uri?.pathSegments.length??0) > 0 ? (uri?.pathSegments[1]??'') : '';
//         String contestId = (uri?.pathSegments.length??0) > 1 ? (uri?.pathSegments[2]??'') : '';
//         String contestCode = (uri?.pathSegments.length??0) > 2 ? (uri?.pathSegments[3]??'') : '';
//         callNextScreenThen(context, AppRoute.deepLinkContestDetails, (then){},argument: {'contestCode':contestCode,'matchId':matchId,'contestId':contestId});
//       }
//       if(firstPathSegment=='profile'){
//         String userId=(uri?.pathSegments.length??0) > 0 ? (uri?.pathSegments[1]??'') : '';
//         callNextScreenThen(context, AppRoute.winnerProfile, (then){},argument: {'userId':userId,'sportList':StringConstant.sportIds});
//       }
//       if(firstPathSegment=='refer'){
//         String referCode=(uri?.pathSegments.length??0) > 0 ? (uri?.pathSegments[1]??'') : '';
//         referalCode.text=referCode;
//         AppPreference.setString(StringConstant.referCode, referCode);
//         //callNextScreenThen(context, AppRoute.winnerProfile, (then){},argument: {'userId':userId,'sportList':StringConstant.sportIds});
//       }
//     }else{
//     }
//   }, onError: (err) {
//     // if (kDebugMode) {
//     //   print('Deep link error: $err');
//     // }
//   });
// }
