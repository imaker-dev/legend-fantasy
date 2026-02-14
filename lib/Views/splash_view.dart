import 'dart:async';
import 'package:connectivity_plus/connectivity_plus.dart';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/bloc_files/comman_bloc/comman_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashView extends StatefulWidget {
  const SplashView({super.key});

  @override
  State<SplashView> createState() => SplashViewState();
}

class SplashViewState extends State<SplashView>
    with SingleTickerProviderStateMixin {
  double opacityLevel2 = 0.0;
  CommanRepo commonRepo = CommanRepo();
  late AnimationController _controller;
  late Animation<double> _fadeInOut;
  late Animation<double> _scaleInFirstImage;
  late Animation<double> _fadeOutFirstImage;
  bool showSecondImage = false;
  bool isConnected = true;
  late StreamSubscription<ConnectivityResult> _connectivitySubscription;
  @override
  void initState() {
    super.initState();
    // Check connectivity first
    checkConnectivity();
    getLoginDetails();

    // Initialize the AnimationController
    _controller = AnimationController(
      duration: const Duration(seconds: 6), // Total time for both animations
      vsync: this,
    );
    // Define the fade in and fade out for the first image
    _fadeInOut = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    // Define the scale (zoom) animation for the first image
    _scaleInFirstImage = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
      ),
    );
    // First image fades out after the second image starts fading in
    _fadeOutFirstImage = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
      ),
    );

    _controller.forward();
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        showSecondImage = true;
      });
      // Start the second fade in animation after the first one
      Future.delayed(const Duration(seconds: 2), () {
        setState(() {
          opacityLevel2 = 1.0;
        });
        Future.delayed(const Duration(seconds: 2), () async {
          if (!isConnected) {
            // Show no internet connection screen if offline
            callNextScreenAndClearStack(context, AppRoute.noInternet);
            return;
          } else {
            SharedPreferences prefs = await SharedPreferences.getInstance();
            bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;

            // Check if this is a deeplink navigation
            bool isDeepLink = prefs.getBool('is_deeplink_navigation') ?? false;

            // If it's a deeplink, bypass license check
            if (isDeepLink) {
              // Clear the deeplink flag
              await prefs.remove('is_deeplink_navigation');

              if (isLoggedIn) {
                callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
                    argument: {'index': 0});
              } else {
                // User not logged in, navigate to language selection
                callNextScreenAndClearStack(context, AppRoute.languagePage);
              }
            } else {
              // Normal navigation logic
              // if (isUserLicenseVerify || !(bannerModel.isLicenseMandatory ?? false)) {
              if (isLoggedIn) {
                callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
                    argument: {'index': 0});
              } else {
                // User not logged in, navigate to language selection
                callNextScreenAndClearStack(context, AppRoute.languagePage);
              }
              // } else {
              //   callNextScreenAndClearStack(context, AppRoute.licensePage);
              //}
            }
          }
        });
      });
    });
  }
  // @override
  // void initState() {
  //   super.initState();
  //   // Check connectivity first
  //   checkConnectivity();
  //   getLoginDetails();
  //
  //   // Initialize the AnimationController
  //   _controller = AnimationController(
  //     duration: const Duration(seconds: 6), // Total time for both animations
  //     vsync: this,
  //   );
  //   // Define the fade in and fade out for the first image
  //   _fadeInOut = Tween<double>(begin: 0.0, end: 1.0).animate(
  //     CurvedAnimation(
  //       parent: _controller,
  //       curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
  //     ),
  //   );
  //   // Define the scale (zoom) animation for the first image
  //   _scaleInFirstImage = Tween<double>(begin: 0.0, end: 1.0).animate(
  //     CurvedAnimation(
  //       parent: _controller,
  //       curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
  //     ),
  //   );
  //   // First image fades out after the second image starts fading in
  //   _fadeOutFirstImage = Tween<double>(begin: 1.0, end: 0.0).animate(
  //     CurvedAnimation(
  //       parent: _controller,
  //       curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
  //     ),
  //   );
  //   _controller.forward();
  //   Future.delayed(const Duration(seconds: 2), () {
  //     setState(() {
  //       showSecondImage = true;
  //     });
  //     // Start the second fade in animation after the first one
  //     Future.delayed(const Duration(seconds: 2), () {
  //       setState(() {
  //         opacityLevel2 = 1.0;
  //       });
  //       Future.delayed(const Duration(seconds: 2), () async {
  //         if (!isConnected) {
  //           // Show no internet connection screen if offline
  //           callNextScreenAndClearStack(context, AppRoute.noInternet);
  //           return;
  //         }else{
  //           SharedPreferences prefs = await SharedPreferences.getInstance();
  //           bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
  //           if(isUserLicenseVerify || !(bannerModel.isLicenseMandatory??true)){
  //             if (isLoggedIn) {
  //               callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage, argument: {'index': 0});
  //             } else {
  //               // User not logged in, navigate to language selection
  //               callNextScreenAndClearStack(context, AppRoute.languagePage);
  //             }
  //           } else {
  //             callNextScreenAndClearStack(context, AppRoute.licensePage);
  //           }
  //         }
  //
  //
  //       });
  //     });
  //   });
  // }

  // Check for internet connectivity
  Future<void> checkConnectivity() async {
    isConnected = await checkInternetConnection();
  }

  //dispose animation controller and connectivity subscription
  @override
  void dispose() {
    _controller.dispose();
    // _connectivitySubscription.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CommanCubit(commonRepo),
      child: BlocListener<CommanCubit, CommanState>(
        listener: (context, state) {
          if (state is CommanSportSucess) {
            //initialize sport data and get from api
            sportModel = state.sportModel;
            //initialize banner data and get from api
            bannerModel = state.data;
            screenShotPermission = bannerModel.screenShotPermission ?? false;
            //assign sport id to tab index
            initialTab = int.parse(sportModel.data?[0].sportsType ?? '0') - 1;
          }
        },
        child: BlocBuilder<CommanCubit, CommanState>(
          builder: (context, state) {
            if (state is CommanInitial && isConnected) {
              //sports tap api calling to get all sports
              context.read<CommanCubit>().sportView();
              //banner api calling to get banners
              context.read<CommanCubit>().banner();
            }
            return Scaffold(
              backgroundColor: mainColor,
              body: Container(
                margin: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                child: Center(
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      // First Image with Zoom and Fade Animation
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) {
                          return Opacity(
                            opacity: showSecondImage
                                ? _fadeOutFirstImage.value
                                : _fadeInOut.value,
                            child: Transform.scale(
                              scale: _scaleInFirstImage.value,
                              child: SvgPicture.asset(ImagePathConstant
                                  .appMainLogo), // First image asset
                            ),
                          );
                        },
                      ),
                      // Second Image with simple fade in
                      SizedBox(
                        width: deviceWidth(context) * 0.4,
                        child: AnimatedOpacity(
                            opacity: opacityLevel2,
                            duration: const Duration(seconds: 1),
                            child: SvgPicture.asset(ImagePathConstant
                                .appMainLogo) // Second image asset
                            ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }

  //function to get user id
  // void getLoginDetails() async {
  //   FirebaseMessaging fcm = FirebaseMessaging.instance;
  //   await fcm.requestPermission().then((details) {});
  //   userId = await AppPreference.getString(StringConstant.userId) ?? "";
  // }
}

// class SplashView extends StatefulWidget {
//   const SplashView({super.key});
//
//   @override
//   State<SplashView> createState() => SplashViewState();
// }
//
// class SplashViewState extends State<SplashView> with SingleTickerProviderStateMixin {
//   double opacityLevel2 = 0.0;
//   CommanRepo commonRepo = CommanRepo();
//   late AnimationController _controller;
//   late Animation<double> _fadeInOut;
//   late Animation<double> _scaleInFirstImage;
//   late Animation<double> _fadeOutFirstImage;
//   bool showSecondImage = false;
//
//   @override
//   void initState() {
//     super.initState();
//     getLoginDetails();
//
//     // Initialize the AnimationController
//     _controller = AnimationController(
//       duration: const Duration(seconds: 6), // Total time for both animations
//       vsync: this,
//     );
//     // Define the fade in and fade out for the first image
//     _fadeInOut = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
//       ),
//     );
//     // Define the scale (zoom) animation for the first image
//     _scaleInFirstImage = Tween<double>(begin: 0.0, end: 1.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.0, 0.5, curve: Curves.easeIn),
//       ),
//     );
//     // First image fades out after the second image starts fading in
//     _fadeOutFirstImage = Tween<double>(begin: 1.0, end: 0.0).animate(
//       CurvedAnimation(
//         parent: _controller,
//         curve: const Interval(0.5, 1.0, curve: Curves.easeOut),
//       ),
//     );
//     _controller.forward();
//     Future.delayed(const Duration(seconds: 2), () {
//       setState(() {
//         showSecondImage = true;
//       });
//       // Start the second fade in animation after the first one
//       Future.delayed(const Duration(seconds: 2), () {
//         setState(() {
//           opacityLevel2 = 1.0;
//         });
//         Future.delayed(const Duration(seconds: 2), () async {
//           SharedPreferences prefs = await SharedPreferences.getInstance();
//           bool isLoggedIn = prefs.getBool('isLoggedIn') ?? false;
//           //showTopSnackBar(context, 'message $isLoggedIn', errorToast);
//           if(isUserLicenseVerify || !(bannerModel.isLicenseMandatory??true)){
//             if (isLoggedIn) {
//               callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage, argument: {'index': 0});
//             } else {
//               // User not logged in, navigate to language selection
//               callNextScreenAndClearStack(context, AppRoute.languagePage);
//             }
//           }else{
//             callNextScreenAndClearStack(context, AppRoute.licensePage);
//           }
//
//         });
//       });
//     });
//   }
//   //dispose animation controller
//   @override
//   void dispose() {
//     _controller.dispose();
//     super.dispose();
//   }
//   @override
//   Widget build(BuildContext context) {
//     return BlocProvider(
//       create: (context) => CommanCubit(commonRepo),
//       child: BlocListener<CommanCubit, CommanState>(
//         listener: (context, state) {
//           if (state is CommanSportSucess) {
//             //initialize sport data and get from api
//             sportModel = state.sportModel;
//             //initialize banner data and get from api
//             bannerModel = state.data;
//             screenShotPermission=bannerModel.screenShotPermission??false;
//             //assign sport id to tab index
//             initialTab = int.parse(sportModel.data?[0].sportsType ?? '0') - 1;
//           }
//         },
//         child: BlocBuilder<CommanCubit, CommanState>(
//           builder: (context, state) {
//            // print('bannerModel.appIconLogo==''');print(bannerModel.appIconLogo);
//             if (state is CommanInitial) {
//               //sports tap api calling to get all sports
//               context.read<CommanCubit>().sportView();
//               //banner api calling to get banners
//               context.read<CommanCubit>().banner();
//             }
//             return Scaffold(
//               backgroundColor: mainColor,
//               body: Container(
//                 margin: const EdgeInsets.fromLTRB(30, 0, 30, 0),
//                 child: Center(
//                   child: Stack(
//                     alignment: Alignment.center,
//                     children: [
//                       // First Image with Zoom and Fade Animation
//                       AnimatedBuilder(
//                         animation: _controller,
//                         builder: (context, child) {
//                           return Opacity(
//                             opacity: showSecondImage ? _fadeOutFirstImage.value : _fadeInOut.value,
//                             child: Transform.scale(
//                               scale: _scaleInFirstImage.value,
//                               child:bannerModel.appIconLogo=='' || bannerModel.appIconLogo==null? SvgPicture.asset(ImagePathConstant.appMainLogo):
//                               SvgPicture.network(bannerModel.appIconLogo??'',
//                                 placeholderBuilder: (context)=> SvgPicture.asset(ImagePathConstant.appMainLogo),
//                                 errorBuilder: (context,url,err) => SvgPicture.asset(ImagePathConstant.appMainLogo),), // First image asset
//                             ),
//                           );
//                         },
//                       ),
//                       // Second Image with simple fade in
//                       SizedBox(
//                         width: deviceWidth(context) * 0.4,
//                         child: AnimatedOpacity(
//                           opacity: opacityLevel2,
//                           duration: const Duration(seconds: 1),
//                           child: bannerModel.logo==''|| bannerModel.logo==null? SvgPicture.asset(ImagePathConstant.appBitmapLogo):
//                           SvgPicture.network(bannerModel.logo??'',
//                               placeholderBuilder: (context)=> SvgPicture.asset(ImagePathConstant.appMainLogo)
//                             ,errorBuilder: (context,url,err) => SvgPicture.asset(ImagePathConstant.appBitmapLogo),), // Second image asset
//                         ),
//                       ),
//                     ],
//                   ),
//                 ),
//               ),
//             );
//           },
//         ),
//       ),
//     );
//   }
//     //function to get user id
void getLoginDetails() async {
  // FirebaseMessaging fcm = FirebaseMessaging.instance;
  // await fcm.requestPermission().then((details) {});
  userId = await AppPreference.getString(StringConstant.userId) ?? "";
}
// }
