// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:fantasy_app/bloc_files/login_bloc/login_bloc_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
//ignore: must_be_immutable
class AddMobileNumber extends StatelessWidget {
  final String verifyType;
  AddMobileNumber({super.key, required this.verifyType});
  final LoginRepo loginRepo = LoginRepo();
  final DrawerRepo drawerRepo = DrawerRepo();
  final TextEditingController numberController = TextEditingController();
  final TextEditingController otpCon = TextEditingController();
  LoginModel loginData = LoginModel();
  UserDetailsModel userDetails = UserDetailsModel();
  // final FirebaseAuth firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn googleSignIn = GoogleSignIn();
  final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
  bool isEmailAdd=false;
  bool isResendOtp=true;
  String? accessToken;
  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
  providers: [
    BlocProvider(
  create: (context) => LoginBlocCubit(loginRepo),
),
    BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
    ),
  ],
  child: BlocListener<LoginBlocCubit, LoginBlocState>(
  listener: (context, state) {
     if(state is LoginLoaded){
       loginData = state.data;
       accessToken  = loginData.data?.accessToken;
       callNextScreen(context, AppRoute.otpVerificationPage, argument: {
         'from': "socialLogin",
         'verificationId': '', // Convert to string if needed
         'number': numberController.text
       });
     } else if (state is LoginError) {
       //throws error message
       showTopSnackBar(context, state.error, errorToast);
     }
  },
  child: BlocListener<DrawerCubit, DrawerState>(
      listener: (context, state) async {
        if (state is DrawerLoaded) {
          if(verifyType=='1'){
          userDetails = state.data;
          // Save details to shared preferences
          await AppPreference.setString(
              StringConstant.mobileNumber, userDetails.data?.mobileNumber);
          await AppPreference.setString(
              StringConstant.emailAddress, userDetails.data?.email);
          await AppPreference.setString(
              StringConstant.profilePhoto, userDetails.data?.profilePhoto);
          await AppPreference.setString(
              StringConstant.userId, userDetails.data?.sId);
          await AppPreference.setString(
              StringConstant.fullName, userDetails.data?.fullName);
          // Navigate to dashboard
          callNextScreenAndClearStack(
              context, AppRoute.dashBoardViewPage, argument: {'index': 0});
          }
          // else if(verifyType=='2'){
          //   userDetails = state.data;
          //
          //   //api calling send otp to mail
          //   //context.read<DrawerCubit>().sentOtpToEmail(context);
          // }
        } else if (state is DrawerError) {
          //throws error message
          showTopSnackBar(context, state.error, errorToast);
        }
        if(state is DrawerOtpSentSucess){
          isEmailAdd=true;
        }
        if(state is EmailOtpVerifySucess){
          //email verify success state
          showTopSnackBar(context, 'Email Verify Successfully', sucessToast);
          pop(context);
        }
      },
      child:
    // BlocBuilder<LoginBlocCubit, LoginBlocState>(
    //     builder: (context, loginState) {
        //  return
      verifyType == "1"
          //verify mobile number widget
              ? CustomAuthWidget(
                        pageTitle: LocalizationService().getString(
                            'addNumberTitle', StringConstant.addNumberTitle),
                        pageSubTitle: LocalizationService().getString(
                            'mobileNumberAddDetails',
                            StringConstant.mobileNumberAddDetails),
                        onTap: () async {
                          // await firebaseAuth.signOut();
                          await googleSignIn.signOut();
                          // await FirebaseAuth.instance.signOut();
                          callNextScreenAndClearStack(
                              context, AppRoute.loginWidgetPage);
                        },
                        widget: BlocBuilder<LoginBlocCubit, LoginBlocState>(
                          builder: (context, drawerState) {

                            return Stack(
                              children: [
                                Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    CustomerTextField(
                                      hintText: LocalizationService().getString(
                                          'usernameHintText',
                                          StringConstant.usernameHintText),
                                      secureText: false,
                                      width: deviceWidth(context),
                                      height: 56,
                                      onChanged: (value) {
                                          context.read<LoginBlocCubit>().autoFillOtp('');
                                      },
                                      keyboardType: TextInputType.number,
                                      maxLength: 10,
                                      inputFormatters: <TextInputFormatter>[
                                        FilteringTextInputFormatter.allow(
                                            RegExp(r'[0-9]')),
                                        FilteringTextInputFormatter.digitsOnly,
                                      ],
                                      controller: numberController,
                                      padding:
                                          const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                      margin: const EdgeInsets.fromLTRB(
                                          0, 24, 0, 16),
                                      suffixIconVisible: false,
                                      suffixChange: (bool? value) {},
                                      suffixIcon: const SizedBox(),
                                    ),
                                    /*BlocBuilder<LoginBlocCubit, LoginBlocState>(
                      builder: (context, drawerState) {

                        return*/
                                    CustomButton(
                                      title: LocalizationService().getString(
                                          'continueButton',
                                          StringConstant.continueButton),
                                      onPress: numberController.text.length ==
                                              10
                                          ? () async {
                                              //api calling to verify number
                                              if (drawerState
                                                  is! LoginLoading) {
                                                if (numberController
                                                        .text.isNotEmpty &&
                                                    numberController
                                                            .text.length <
                                                        10) {
                                                  showTopSnackBar(
                                                      context,
                                                      "Please enter valid mobile number",
                                                      errorToast);
                                                } else if (numberController
                                                    .text.isEmpty) {
                                                  showTopSnackBar(
                                                      context,
                                                      "Please enter mobile number",
                                                      errorToast);
                                                } else {
                                                  await context
                                                      .read<LoginBlocCubit>()
                                                      .sendOTPOnNumberSocial(
                                                          numberController.text,
                                                          position?.latitude
                                                                  .toString() ??
                                                              '',
                                                          position?.longitude
                                                                  .toString() ??
                                                              '');
                                                }
                                              }
                                            }
                                          : null,
                                      padding: const EdgeInsets.all(10),
                                      margin: const EdgeInsets.fromLTRB(
                                          0, 15, 0, 24),
                                      bgColor:
                                          numberController.text.length == 10
                                              ? mainColor
                                              : activeText.withOpacity(.6),
                                      borderRadius: 10,
                                      width: deviceWidth(context),
                                      textStyle:
                                          TextThemeFile.white16SemiBoldPoppins(
                                              context),
                                    ),
                                    /* },
                    ),*/
                                    sb(10),
                                  ],
                                ),
                                if (drawerState is LoginLoading)
                                  showProgressBar()
                              ],
                            );
                          },
                        ),
                        title: '',
                      ) //verify email widget
              : Scaffold(
            backgroundColor: white,
                  appBar: PreferredSize(preferredSize: const Size.fromHeight(55), child: GradientAppBar(title:LocalizationService().getString(
                      'verifyEmail', StringConstant.verifyEmail).toUpperCase())),
            body: Container(padding: const EdgeInsets.all(16),
              child: BlocBuilder<DrawerCubit, DrawerState>(
                    builder: (context, drawerState) {
                      return Stack(
                        children: [
                          Column(crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(LocalizationService().getString('enterEmail',StringConstant.enterEmail),
                                style: TextThemeFile.black14MediumPoppins(context),),
                              sb(5),
                              CustomerTextField(
                                hintText:LocalizationService().getString('enterEmail',StringConstant.enterEmail),
                                secureText: false,
                                width: deviceWidth(context),
                                keyboardType: TextInputType.emailAddress,
                                height: 56,
                                onChanged: (value) {},
                                controller: numberController,
                                padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                                margin: const EdgeInsets.fromLTRB(0, 0, 0, 16),
                                suffixIconVisible: false,
                                suffixChange: (bool? value) {},
                                suffixIcon: const SizedBox(),
                              ),
                              if(isEmailAdd)...[
                                Text(LocalizationService().getString('enterOtp',StringConstant.enterOtp),style: TextThemeFile.black14MediumPoppins(context),),
                                sb(5),
                                PinCodeTextField(
                                  keyboardType: TextInputType.number,
                                  length: 6,
                                  obscureText: false,
                                  pinTheme: PinTheme(
                                    fieldOuterPadding: const EdgeInsets.all(2),
                                    inactiveColor: textFieldBorderColor,
                                    inactiveFillColor: myMatchCardBg,
                                    selectedFillColor: white,
                                    selectedColor: splashBgColor,
                                    shape: PinCodeFieldShape.box,
                                    borderRadius: BorderRadius.circular(5),
                                    fieldHeight: 55,
                                    activeFillColor: white,
                                  ),
                                  enableActiveFill: true,
                                  controller: otpCon,
                                  onCompleted: (v) {},
                                  onChanged: (value) {},
                                  appContext: context,
                                ),
                              ],
                              CustomButton(
                                title: LocalizationService().getString('continueButton', StringConstant.continueButton),
                                onPress:  () async {
                                  if(drawerState is !DrawerLoading){
                                    if(isEmailAdd){
                                      if (otpCon.text.length ==6) {
                                        //api calling to verify email
                                        Map<String,String> formData={"email":numberController.text,"otp":otpCon.text};
                                        context.read<DrawerCubit>().verifyEmailOtp(formData,context);
                                      } else {
                                        showTopSnackBar(
                                            context, LocalizationService().getString('enterValidOtp',
                                            StringConstant.enterValidOtp), errorToast);
                                      }
                                    }
                                    else {
                                      //api calling to update email
                                      if(emailRegex.hasMatch(numberController.text)){
                                        context.read<DrawerCubit>().sentOtpToEmail(context,numberController.text);
                                        //context.read<DrawerCubit>().updateEmailDetails(numberController.text);
                                      }else {
                                        showTopSnackBar(
                                            context,  LocalizationService().getString('enterValidEmail',
                                            StringConstant.enterValidEmail), errorToast);
                                      }
                                    }
                                  }
                                },
                                padding: const EdgeInsets.all(10),
                                margin: const EdgeInsets.fromLTRB(0, 15, 0, 24),
                                bgColor:  green, height: 50,
                                width: deviceWidth(context), borderRadius: 10,
                                textStyle: TextThemeFile.white16SemiBoldPoppins(context),
                              ),
                              if(isEmailAdd)Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  InkWell(
                                    overlayColor: WidgetStateColor.transparent,
                                    onTap: (){
                                      if(isResendOtp){
                                        context.read<DrawerCubit>().sentOtpToEmail(context,numberController.text);
                                        isResendOtp=false;
                                      }else{
                                        showTopSnackBar(context,  LocalizationService().getString('otpSentToEmail', StringConstant.otpSentToEmail), warnToast);
                                      }
                                    },
                                      child: Text(LocalizationService().getString('resendOtp', StringConstant.resendOtp),style: TextThemeFile.black12NormalPoppins(context))),
                                ],
                              )
                            ],
                          ),
                          if(drawerState is DrawerLoading)showProgressBar()
                        ],
                      );
                    },
                  ),
            ),
          )
      //   },
      // ),
    ),
  ),
);
  }
}