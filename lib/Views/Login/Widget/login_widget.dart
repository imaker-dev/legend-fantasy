import 'dart:async';
import 'dart:convert';
import 'dart:math';
// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_facebook_auth/flutter_facebook_auth.dart';
import 'package:geolocator/geolocator.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/app_permissions.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/vpn_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Dashboard/dashboard_view.dart';
import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/bloc_files/comman_bloc/comman_cubit.dart';
import 'package:fantasy_app/bloc_files/login_bloc/login_bloc_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'dart:io' show Platform, exit;
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:webview_flutter/webview_flutter.dart';
import 'package:crypto/crypto.dart';

class LoginWidget extends StatefulWidget {
  final String? from;
  const LoginWidget({this.from, super.key});

  @override
  State<LoginWidget> createState() => _LoginWidgetState();
}

class _LoginWidgetState extends State<LoginWidget> with WidgetsBindingObserver {
  LoginModel loginData = LoginModel();

  VPNModel vpnModel = VPNModel();

  final numberController = TextEditingController();

  bool isPasswordVisible = false;

  bool isConfirm = false;

  final LoginRepo loginRepo = LoginRepo();

  String? accessToken;
  BuildContext? loginContext;
  //sign in with apple
  Future<void> signInWithApple(BuildContext context) async {
    try {
      final credential = await SignInWithApple.getAppleIDCredential(
        scopes: [
          AppleIDAuthorizationScopes.email,
          AppleIDAuthorizationScopes.fullName,
        ],
      );
      //after getting apple login data it will be send to backend
      await context.read<LoginBlocCubit>().fetchLoginApple(
          credential.givenName.toString() + credential.familyName.toString(),
          credential.email.toString(),
          credential.userIdentifier.toString(),
          context,
          position?.latitude,
          position?.longitude);
      AppPreference.setString(
          StringConstant.emailAddress, credential.email.toString());
    } catch (error) {
      if (error is SignInWithAppleAuthorizationException &&
          error.code == AuthorizationErrorCode.canceled) {
        showTopSnackBar(context, 'Login cancelled by user', errorToast);
      } else {
        showTopSnackBar(
            context,
            LocalizationService().getString(
                'socialSignInFailed', StringConstant.socialSignInFailed),
            errorToast);
      }
    }
  }

  //sign in with google
  Future<dynamic> signInWithGoogle(BuildContext context) async {
    // try {
    //   final GoogleSignInAccount? googleUser = await GoogleSignIn().signIn();
    //   if (googleUser == null) {
    //     showTopSnackBar(
    //         context,
    //         LocalizationService().getString(
    //             'socialSignInFailed', StringConstant.socialSignInFailed),
    //         warnToast);
    //     return null;
    //   }
    //   final GoogleSignInAuthentication googleAuth =
    //       await googleUser.authentication;
    //   final credential = GoogleAuthProvider.credential(
    //     accessToken: googleAuth.accessToken,
    //     idToken: googleAuth.idToken,
    //   );
    //   UserCredential userCredential =
    //       await FirebaseAuth.instance.signInWithCredential(credential);
    //   User? user = userCredential.user;
    //   //after getting google login data it will be send to backend
    //   if (user != null) {
    //     await context.read<LoginBlocCubit>().fetchLoginGoogle(
    //           user.displayName ?? "",
    //           user.email ?? "",
    //           user.photoURL ?? "",
    //           context,
    //           position?.latitude,
    //           position?.longitude,
    //         );
    //     AppPreference.setString(
    //         StringConstant.profilePhoto, user.photoURL.toString());
    //     AppPreference.setString(
    //         StringConstant.emailAddress, user.email.toString());
    //   } else {
    //     showTopSnackBar(
    //         context, "Login failed: No user information", errorToast);
    //   }
    //   return await FirebaseAuth.instance.signInWithCredential(credential);
    // } on FirebaseAuthException catch (e) {
    //   showTopSnackBar(
    //       context,
    //       LocalizationService().getString(
    //           'socialSignInFailed', StringConstant.socialSignInFailed),
    //       errorToast);
    // }
  }
  String _generateNonce([int length = 32]) {
    const charset =
        '0123456789ABCDEFGHIJKLMNOPQRSTUVXYZabcdefghijklmnopqrstuvwxyz-._';
    final random = Random.secure();
    return List.generate(length, (_) =>
    charset[random.nextInt(charset.length)]).join();
  }

  String _sha256ofString(String input) {
    final bytes = utf8.encode(input);
    final digest = sha256.convert(bytes);
    return digest.toString();
  }
  //sign in with facebook
  Future<void> _loginWithFacebook(BuildContext context) async {
    // FirebaseAuth auth = FirebaseAuth.instance;
    // try {
    //   final rawNonce = _generateNonce();
    //   final nonce = _sha256ofString(rawNonce);
    //   // Trigger the sign-in flow
    //   final LoginResult result;
    //   if(Platform.isIOS){
    //     result= await FacebookAuth.instance.login(
    //         loginTracking: LoginTracking.limited,
    //         nonce: nonce
    //     );
    //   }else{
    //     result= await FacebookAuth.instance.login();
    //   }
    //
    //   if (result.status == LoginStatus.success) {
    //     // Create a credential from the access token
    //     final OAuthCredential facebookAuthCredential;
    //     if(Platform.isIOS) {
    //        facebookAuthCredential =
    //       OAuthProvider('facebook.com').credential(
    //         idToken: result.accessToken!.tokenString,
    //         rawNonce: rawNonce,
    //       );
    //     } else{
    //       facebookAuthCredential =
    //           FacebookAuthProvider.credential(result.accessToken!.tokenString);
    //     }
    //     // Once signed in, return the UserCredential
    //     final UserCredential userCredential =
    //         await auth.signInWithCredential(facebookAuthCredential);
    //     //after getting facebook data it will be send to backend
    //     await context.read<LoginBlocCubit>().fetchLoginFacebook(
    //           userCredential.user?.displayName ?? "",
    //           userCredential.user?.email ?? "",
    //           userCredential.user?.uid ?? "",
    //           userCredential.user?.photoURL ?? "",
    //           position?.latitude,
    //           position?.longitude,
    //           context,
    //         );
    //     AppPreference.setString(StringConstant.profilePhoto,
    //         userCredential.user?.photoURL.toString());
    //     AppPreference.setString(
    //         StringConstant.emailAddress, userCredential.user?.email.toString());
    //   }
    // } catch (e) {
    //   showTopSnackBar(
    //       context,
    //       LocalizationService().getString(
    //           'socialSignInFailed', StringConstant.socialSignInFailed),
    //       errorToast);
    // }
  }

  @override
  void initState() {
    WidgetsBinding.instance.addObserver(this);
    initDeepLinkListener(context, appLinks);
    super.initState();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) async {
    bool? isFromSet = loginContext?.read<LoginBlocCubit>().isFromSettings;
    if (state == AppLifecycleState.resumed && isFromSet == true) {
      if (!Platform.isAndroid) {
        loginContext?.read<LoginBlocCubit>().getLatLon(context).then((val) {});
      }
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBlocCubit(loginRepo),
      child: BlocListener<LoginBlocCubit, LoginBlocState>(
        listener: (context, state) async {
          if (state is LoginBlocLocation) {
            context.read<LoginBlocCubit>().getLocationPermission(context);
          }
          //to get location
          if (state is GetLocationState) {
            position = state.position;
            // position = await Geolocator.getCurrentPosition(
            //     desiredAccuracy: LocationAccuracy.high);
          }
          if (state is GetLocationSettingState) {
            position = state.position;
          }
          if (state is LoginSocialLoaded) {
            loginData = state.data;
            AppPreference.setString(
                StringConstant.authToken, loginData.data?.accessToken);
            AppPreference.setString(StringConstant.userId, loginData.data?.id);
            AppPreference.setBool(StringConstant.aadharVerifyStatus,
                loginData.aadharVerifyStatus);
            userId = loginData.data?.id;
            if (userId != null && (userId?.isNotEmpty ?? false)) {
              LiveScoreRepo dashboardRepo = LiveScoreRepo();
              dashboardRepo.getNotificationCount();
            }
            userName = loginData.data?.userName ?? "";
            profileImage = loginData.data?.profilePhoto ?? "";
            AppPreference.setString(
                StringConstant.fullName, loginData.data?.fullName ?? "");
            AppPreference.setString(
                StringConstant.userName, loginData.data?.userName ?? "");
            AppPreference.setString(StringConstant.mobileNumber,
                loginData.data?.mobileNumber ?? "");
            AppPreference.setString(
                StringConstant.balance, loginData.balance.toString());
            AppPreference.setString(StringConstant.totalLegendCoins,
                loginData.totalLegendCoins.toString());
            AppPreference.setString(StringConstant.userSkillScore,
                loginData.data?.skillScore ?? '0');
            AppPreference.setString(StringConstant.profilePhoto,
                loginData.data?.profilePhoto ?? "");
            AppPreference.setString(
                StringConstant.userName, loginData.data?.userTeamName ?? "");
          }
          if (state is LoginLoaded) {
            //success state to get data and save in preferences
            loginData = state.data;
            accessToken = loginData.data?.accessToken;
            callNextScreen(context, AppRoute.otpVerificationPage, argument: {
              'from': "manualLogin",
              'otp': loginData.data?.otp,
              'role': loginData.data?.role,

              // Convert to string if needed
              'number': numberController.text
            });
          }
          if (state is LoginError) {
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
          //in case of deleted account support mail
          if (state is LoginDeActive) {
            showDialog(
              context: context,
              builder: (BuildContext context) {
                return AlertDialog(
                  contentPadding: const EdgeInsets.only(left: 15, right: 15),
                  content: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(state.error),
                      GestureDetector(
                          onTap: () async {
                            final Uri emailUri = Uri(
                              scheme: 'mailto',
                              path: 'helpdesk@mylegend11.com',
                              queryParameters: {
                                'subject': 'Request',
                              },
                            );
                            // Check if the mail can be launched
                            if (await canLaunchUrl(emailUri)) {
                              await launchUrl(emailUri);
                            }
                          },
                          child: Text(
                            StringConstant.contactSupport,
                            style: TextThemeFile.textPurple12Underline(context),
                          )),
                    ],
                  ),
                  actions: [
                    TextButton(
                      child: Text(StringConstant.cancel),
                      onPressed: () {
                        pop(context);
                      },
                    ),
                  ],
                );
              },
            );
          }
          if (state is LoginBlocChanged) {
            isConfirm = state.ageConfirmCheckbox;
          }
        },
        child: BlocBuilder<LoginBlocCubit, LoginBlocState>(
          builder: (context, state) {
            loginContext = context;
            if (state is LoginBlocInitial) {
              // permission for notification and location
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              // context.read<LoginBlocCubit>().notificationPermission();
              context.read<LoginBlocCubit>().callLocation();
              // notificationService.foregroundMessage();
              // notificationService.firebaseInit(context);
              // notificationService.setupInteractMessage(context);
            }
            return CustomAuthWidget(
              onTap: () {
                if (widget.from == "1") {
                  exit(0);
                } else {
                  pop(context);
                }
              },
              pageTitle: LocalizationService()
                  .getString('loginTitle', StringConstant.loginTitle),
              pageSubTitle: LocalizationService()
                  .getString('loginSubTitle', StringConstant.loginSubTitle),
              widget: Stack(
                children: [
                  Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        LocalizationService().getString(
                            'welcomeTitle', StringConstant.welcomeTitle),
                        textAlign: TextAlign.center,
                        style: TextThemeFile.blackBold30Poppins(context),
                      ),
                      sb(24),
                      Container(
                        width: deviceWidth(context),
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            border: Border.all(color: mainColor, width: 1)),
                        child: IntrinsicHeight(
                          child: Row(
                            children: [
                              Padding(
                                padding: const EdgeInsets.only(
                                    top: 8.0, left: 12, bottom: 8, right: 5),
                                child: Row(
                                  children: [
                                    Image.asset(
                                      ImagePathConstant.india,
                                      height: 30,
                                      width: 30,
                                    ),
                                    sbw(10),
                                    verticalDivider(),
                                  ],
                                ),
                              ),
                              Expanded(
                                child: CustomerTextField(
                                  borderColor: transparent,
                                  borderColorBg: transparent,
                                  backgroundColor: white,
                                  hintText: LocalizationService().getString(
                                      'usernameHintText',
                                      StringConstant.usernameHintText),
                                  secureText: false,
                                  inputFormatters: <TextInputFormatter>[
                                    FilteringTextInputFormatter.allow(
                                        RegExp(r'[0-9]')),
                                    FilteringTextInputFormatter.digitsOnly
                                  ],
                                  maxLength: 10,
                                  keyboardType: TextInputType.number,
                                  controller: numberController,
                                  suffixIconVisible: false,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      sb(12),
                      InkWell(
                        onTap: () {
                          //age confirm check box ui update function tap
                          context.read<LoginBlocCubit>().ageConfirm(isConfirm);
                        },
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Container(
                              height: 19,
                              width: 19,
                              padding: const EdgeInsets.all(4),
                              child: Checkbox(
                                activeColor: splashBgColor,
                                visualDensity: const VisualDensity(
                                  horizontal: VisualDensity.minimumDensity,
                                  vertical: VisualDensity.minimumDensity,
                                ),
                                value: isConfirm,
                                onChanged: (value) {
                                  //age confirm check box ui update
                                  context
                                      .read<LoginBlocCubit>()
                                      .ageConfirm(value!);
                                },
                              ),
                            ),
                            sbw(8),
                            Expanded(
                              child: RichText(
                                  textAlign: TextAlign.start,
                                  softWrap: true,
                                  text: TextSpan(children: [
                                    TextSpan(
                                      text: LocalizationService().getString(
                                          'ageConfirmText',
                                          StringConstant.ageConfirmText),
                                      style: TextThemeFile.activeText11Poppins(
                                          context),
                                    ),
                                    TextSpan(
                                      recognizer: TapGestureRecognizer()
                                        ..onTap = () {
                                          showDialog(
                                            context: context,
                                            builder: (contextParent) {
                                              return TermsAndConditionsPopup(
                                                isConfirmView: isConfirm,
                                                onTapAgree: () {
                                                  if (isConfirm == false) {
                                                    context
                                                        .read<LoginBlocCubit>()
                                                        .ageConfirm(isConfirm);
                                                    pop(context);
                                                  } else {
                                                    pop(context);
                                                  }
                                                },
                                                onTapDecline: () {
                                                  if (isConfirm == true) {
                                                    context
                                                        .read<LoginBlocCubit>()
                                                        .ageConfirm(isConfirm);
                                                    pop(context);
                                                  } else {
                                                    pop(context);
                                                  }
                                                },
                                              );
                                            },
                                          );
                                        },
                                      text: LocalizationService().getString(
                                          'termConditionShortForm',
                                          StringConstant
                                              .termConditionShortForm),
                                      style:
                                          TextThemeFile.textPurple12Underline(
                                              context),
                                    ),
                                  ])),
                            ),
                          ],
                        ),
                      ),
                      sb(35),
                      CustomButton(
                        title: LocalizationService().getString(
                            'loginSmallTitle',
                            StringConstant.loginSmallTitle.toUpperCase()),
                        onPress: () async {
                          if (state is! LoginLoading) {
                            if (isConfirm) {
                              if (numberController.text.isNotEmpty &&
                                  numberController.text.length < 10) {
                                showTopSnackBar(
                                    context,
                                    "Please enter valid mobile number",
                                    errorToast);
                              } else if (numberController.text.isEmpty) {
                                showTopSnackBar(context,
                                    "Please enter mobile number", errorToast);
                              } else {
                                LocationPermission permission =
                                    await AppPermissions()
                                        .locationPermissionStatus();
                                if (permission == LocationPermission.always ||
                                    permission ==
                                        LocationPermission.whileInUse) {
                                  context
                                      .read<LoginBlocCubit>()
                                      .getLocationPermission(context);
                                  await context
                                      .read<LoginBlocCubit>()
                                      .sendOTPOnNumber(
                                          numberController.text,
                                          position?.latitude.toString() ?? '',
                                          position?.longitude.toString() ?? '');
                                } else {
                                  context
                                      .read<LoginBlocCubit>()
                                      .getLocationPermission(context);
                                }
                              }
                            } else {
                              showTopSnackBar(context,
                                  "You must confirm your age", errorToast);
                            }
                          }
                        },
                        padding: const EdgeInsets.all(10),
                        bgColor: isConfirm ? splashBgColor : deActiveBtn,
                        height: 50,
                        width: deviceWidth(context),
                        borderRadius: 10,
                        textStyle:
                            TextThemeFile.white16SemiBoldPoppins(context),
                      ),
                      sb(20),
                      InkWell(
                        onTap: () {
                          AppPreference.setString(StringConstant.referCode, "");
                          bottomSheetRefer(context);
                        },
                        child: Text(
                          LocalizationService().getString(
                              'haveInviteCode', StringConstant.haveInviteCode),
                          style: TextThemeFile.textRed14(context),
                        ),
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: List.generate(23, (index) {
                          return Container(
                              margin: const EdgeInsets.only(right: 4),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: mainColor, width: 1)));
                        }),
                      ),
                      sb(44),
                      if((bannerModel.iosSocial?.facebook??false) ||
                          (bannerModel.androidSocial?.facebook??false) ||
                          (bannerModel.iosSocial?.google??false) ||
                          (bannerModel.androidSocial?.google??false)||
                          (bannerModel.iosSocial?.iosLogin??false))...[
                        Row(
                          children: [
                            Expanded(flex: 1, child: divider()),
                            sbw(6),
                            Text(
                              LocalizationService().getString(
                                  'otherLogin', StringConstant.otherLogin),
                              style: TextThemeFile.activeText14Poppins(context),
                            ),
                            sbw(6),
                            Expanded(flex: 1, child: divider()),
                          ],
                        ),
                        sb(18)
                      ],
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          if((Platform.isIOS && (bannerModel.iosSocial?.facebook??false)) || (Platform.isAndroid && (bannerModel.androidSocial?.facebook??false)))GestureDetector(
                            onTap: () {
                              if (state is! LoginLoading) {
                                if (position?.longitude != null &&
                                    position?.latitude != null) {
                                  _loginWithFacebook(context);
                                } else {
                                  showTopSnackBar(context,
                                      StringConstant.validLocation, errorToast);
                                  context
                                      .read<LoginBlocCubit>()
                                      .getLocationPermission(context)
                                      .then((val) {
                                    _loginWithFacebook(context);
                                  });
                                }
                              }
                            },
                            child: Image.asset(ImagePathConstant.fb,
                                height: 80, width: 100),
                          ),
                          if((Platform.isIOS && (bannerModel.iosSocial?.google??false)) ||(Platform.isAndroid && (bannerModel.androidSocial?.google??false)))GestureDetector(
                            onTap: () async {
                              if (state is! LoginLoading) {
                                if (position?.longitude != null &&
                                    position?.latitude != null) {
                                  signInWithGoogle(context);
                                } else {
                                  showTopSnackBar(context,
                                      StringConstant.validLocation, errorToast);
                                  context
                                      .read<LoginBlocCubit>()
                                      .getLocationPermission(context)
                                      .then((val) {
                                    signInWithGoogle(context);
                                  });
                                }
                              }
                            },
                            child: Image.asset(
                              ImagePathConstant.google,
                              height: 80,
                              width: 100,
                            ),
                          ),
                          if (Platform.isIOS && (bannerModel.iosSocial?.iosLogin??false))
                            GestureDetector(
                              onTap: () {
                                if (state is! LoginLoading) {
                                  if (position?.longitude != null &&
                                      position?.latitude != null) {
                                    signInWithApple(context);
                                  } else {
                                    showTopSnackBar(
                                        context,
                                        StringConstant.validLocation,
                                        errorToast);
                                    context
                                        .read<LoginBlocCubit>()
                                        .getLocationPermission(context)
                                        .then((val) {
                                      signInWithApple(context);
                                    });
                                  }
                                }
                              },
                              child: Image.asset(
                                ImagePathConstant.apple,
                                height: 80,
                                width: 100,
                              ),
                            ),
                        ],
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(0, 0, 0, 20),
                        child: Wrap(
                          children: [
                            RichText(
                                textAlign: TextAlign.center,
                                text: TextSpan(children: [
                                  TextSpan(
                                    text: LocalizationService().getString(
                                        'agreeContinue',
                                        StringConstant.agreeContinue),
                                    style: TextThemeFile
                                        .black10PoppinsRegularLogin(context),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        callNextScreen(
                                            context, AppRoute.webView,
                                            argument: {"screenName": '1'});
                                      },
                                    text: LocalizationService().getString(
                                        'termOfService',
                                        StringConstant.termOfService),
                                    style: TextThemeFile.textPurple12Underline(
                                        context),
                                  ),
                                  TextSpan(
                                    text: LocalizationService()
                                        .getString('and', StringConstant.and),
                                    style: TextThemeFile
                                        .black10PoppinsRegularLogin(context),
                                  ),
                                  TextSpan(
                                    recognizer: TapGestureRecognizer()
                                      ..onTap = () {
                                        callNextScreen(
                                            context, AppRoute.webView,
                                            argument: {"screenName": '3'});
                                      },
                                    text: LocalizationService().getString(
                                        'privacy', StringConstant.privacy),
                                    style: TextThemeFile.textPurple12Underline(
                                        context),
                                  ),
                                ])),
                          ],
                        ),
                      ),
                    ],
                  ),
                  if (state is LoginLoading && state is! LoginBlocLocation)
                    showProgressBar()
                ],
              ),
              title: '',
            );
          },
        ),
      ),
    );
  }

  //bottomSheet referal code
  void bottomSheetRefer(BuildContext context) {
    showModalBottomSheet(
      isScrollControlled: true,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.only(
            topLeft: Radius.circular(16), topRight: Radius.circular(16)),
      ),
      backgroundColor: white,
      isDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return Padding(
            padding: EdgeInsets.only(
                bottom: MediaQuery.of(context).viewInsets.bottom),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        InkWell(
                            onTap: () {
                              pop(context);
                            },
                            child: const Icon(
                              Icons.clear,
                              size: 30,
                            )),
                        Expanded(
                          child: Text(
                            LocalizationService().getString(
                                'referCode', StringConstant.referCode),
                            style:
                                TextThemeFile.black12SemiBoldPoppins(context),
                            textAlign: TextAlign.center,
                          ),
                        ),
                        const Icon(
                          Icons.clear,
                          size: 30,
                          color: transparent,
                        ),
                      ],
                    ),
                  ),
                  dividerWithColor(mainColor.withOpacity(.6)),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        sb(10),
                        TextField(
                          controller: referalCode,
                          decoration: InputDecoration(
                            hintText: LocalizationService().getString(
                                'inviteCode', StringConstant.inviteCode),
                            hintStyle: TextThemeFile.activeText14MediumPoppins(
                                context),
                            filled: true,
                            fillColor: mainColor.withOpacity(.22),
                            contentPadding: const EdgeInsets.symmetric(
                                horizontal: 16.0, vertical: 12.0),
                          ),
                          onChanged: (value) {
                            // Trigger state rebuild on input change
                            setState(() {});
                          },
                        ),
                        sb(8),
                        Text(
                            LocalizationService().getString(
                                'notApplicableRefer',
                                StringConstant.notApplicableRefer),
                            style:
                                TextThemeFile.black11PoppinsRegular(context)),
                        CustomButton(
                          title: LocalizationService().getString(
                              'apply', StringConstant.apply.toUpperCase()),
                          onPress: referalCode.text.isNotEmpty
                              ? () async {
                                  AppPreference.setString(
                                      StringConstant.referCode,
                                      referalCode.text);
                                  pop(context);
                                }
                              : null,
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.only(top: 20),
                          bgColor: referalCode.text.isNotEmpty
                              ? mainColor
                              : deActiveBtn.withOpacity(.5),
                          height: 50,
                          width: deviceWidth(context),
                          borderRadius: 5,
                          textStyle:
                              TextThemeFile.white16SemiBoldPoppins(context),
                        ),
                      ],
                    ),
                  )
                ],
              ),
            ),
          );
        });
      },
    );
  }
}

class TermsAndConditionsPopup extends StatefulWidget {
  final bool isConfirmView;
  final void Function()? onTapAgree;
  final void Function()? onTapDecline;

  const TermsAndConditionsPopup(
      {super.key,
      required this.isConfirmView,
      this.onTapAgree,
      this.onTapDecline});

  @override
  State<TermsAndConditionsPopup> createState() =>
      _TermsAndConditionsPopupState();
}

class _TermsAndConditionsPopupState extends State<TermsAndConditionsPopup> {
  late WebViewController controller;
  bool isScrolledToBottom = false;
  String url = '';
  CommanRepo commanRepo = CommanRepo();
  final LoginRepo loginRepo = LoginRepo();
  bool isLoading = true;
  String js = """
            document.addEventListener('wheel', function (event) {
              if (event.ctrlKey) {
                event.preventDefault();
              }
            }, { passive: false });
            
            document.addEventListener('keydown', function (event) {
              if (event.ctrlKey && (event.key === '+' || event.key === '-' || event.key === '0')) {
                event.preventDefault();
              }
            });
          """;
  void _injectScrollDetectionScript() {
    const scrollDetectionScript = '''
      (function() {
        function checkScrollPosition() {
          var scrollTop = window.pageYOffset || document.documentElement.scrollTop;
          var scrollHeight = document.documentElement.scrollHeight;
          var clientHeight = document.documentElement.clientHeight;
          
          console.log('ScrollTop: ' + scrollTop);
          console.log('ScrollHeight: ' + scrollHeight);
          console.log('ClientHeight: ' + clientHeight);
          
          if (scrollTop + clientHeight >= scrollHeight - 10) {
            window.ScrollChannel.postMessage('scrolled_to_bottom');
          }
        }
        
        window.addEventListener('scroll', checkScrollPosition);
        
        // Initial check in case content is already short
        checkScrollPosition();
      })();
    ''';

    controller.runJavaScript(scrollDetectionScript);
  }

  @override
  void initState() {
    super.initState();
    controller = WebViewController()
      ..setJavaScriptMode(JavaScriptMode.unrestricted)
      ..addJavaScriptChannel('ScrollChannel',
          onMessageReceived: (JavaScriptMessage message) {
        if (message.message == 'scrolled_to_bottom') {
          setState(() {
            isScrolledToBottom = true;
          });
        }
      })
      ..setNavigationDelegate(
        NavigationDelegate(
          onPageStarted: (url) async {
            await controller.enableZoom(false);
          },
          onPageFinished: (String url) {
            _injectScrollDetectionScript();
          },
        ),
      );
  }

  @override
  void dispose() {
    // TODO: implement dispose
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => CommanCubit(commanRepo),
        ),
        BlocProvider(
          create: (context) => LoginBlocCubit(loginRepo),
        ),
      ],
      child: BlocListener<CommanCubit, CommanState>(
        listener: (context, state) {
          if (state is CommanSucess) {
            Map<String, dynamic> data = state.data;
            url = data['termsconditions'] ?? '';
            task(url);
          }
        },
        child: BlocBuilder<CommanCubit, CommanState>(
          builder: (context, state) {
            if (state is CommanInitial) {
              context.read<CommanCubit>().getUrls();
            }
            return Dialog(
              backgroundColor: white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(1),
              ),
              insetPadding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 32),
              child: Column(
                children: [
                  Expanded(
                    child: (state is CommanSucess) && !isLoading
                        ? Column(
                            children: [
                              Expanded(
                                child: WebViewWidget(controller: controller),
                              ),
                              if (isScrolledToBottom)
                                Align(
                                  alignment: Alignment.bottomCenter,
                                  child: Padding(
                                    padding: const EdgeInsets.symmetric(
                                      horizontal: 16,
                                      vertical: 12,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Container(
                                          height: 15,
                                          width: 15,
                                          margin: const EdgeInsets.all(4),
                                          child: Checkbox(
                                            activeColor: splashBgColor,
                                            visualDensity: const VisualDensity(
                                              horizontal:
                                                  VisualDensity.minimumDensity,
                                              vertical:
                                                  VisualDensity.minimumDensity,
                                            ),
                                            value: widget.isConfirmView,
                                            onChanged: isScrolledToBottom
                                                ? (value) {
                                                    context
                                                        .read<LoginBlocCubit>()
                                                        .ageConfirm(widget
                                                            .isConfirmView);
                                                  }
                                                : null,
                                          ),
                                        ),
                                        sbw(8),
                                        Expanded(
                                            child: GestureDetector(
                                                onTap: widget.onTapAgree,
                                                child: Text(
                                                  "Agree to the terms and conditions",
                                                  style:
                                                      TextThemeFile.textRed14(
                                                          context),
                                                ))
                                            // RichText(
                                            //   textAlign: TextAlign.start,
                                            //   softWrap: true,
                                            //   text: TextSpan(
                                            //     children: [
                                            //       TextSpan(
                                            //         text: "Agree to the terms and conditions",
                                            //         style: TextThemeFile.textRed14(context),
                                            //       ),
                                            //
                                            //     ],
                                            //   ),
                                            // ),
                                            ),
                                        Align(
                                          alignment: Alignment.centerRight,
                                          child: GestureDetector(
                                              onTap: widget.onTapDecline,
                                              child: Text(
                                                "Decline",
                                                style: TextThemeFile
                                                    .red13MediumPoppins(
                                                        context),
                                              )),
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                            ],
                          )
                        : showProgressBar(),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Future<void> task(String url) async {
    if (url.isNotEmpty && Uri.tryParse(url)?.hasAbsolutePath == true) {
      await controller.enableZoom(false);
      controller.loadRequest(Uri.parse(url));
      setState(() {
        isLoading = false;
      });
    }
  }
}
