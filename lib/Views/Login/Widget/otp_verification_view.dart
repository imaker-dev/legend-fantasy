import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';

import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/bloc_files/login_bloc/login_bloc_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:pin_code_fields/pin_code_fields.dart';
import 'package:sms_autofill/sms_autofill.dart';

class OtpVerificationView extends StatefulWidget {
  final String? from;
  final String? otp;
  final String? role;
  final String? number;
   const OtpVerificationView(
      {super.key, this.from, this.otp,this.role, this.number});

  @override
  State<OtpVerificationView> createState() => _OtpVerificationViewState();
}

class _OtpVerificationViewState extends State<OtpVerificationView> with CodeAutoFill  {
  final cont = TextEditingController();
  // Timer-related fields
  Timer? _timer;
  int _start = 30;// 30-second countdown
  String _appSignature = "Fetching...";

  @override
  void initState() {
    super.initState();

    listenForCode();
    startTimer();
    getAppSignature();
    if(widget.role =="test"){
      Future.delayed(const Duration(seconds: 1), () async {
        if (widget.otp != null ) {
          cont.text = widget.otp!;
        }
      });
    }
  }

  Future<void> getAppSignature() async {
    String? signature = await SmsAutoFill().getAppSignature;
    setState(() {
      _appSignature = signature ?? "Failed to get hash";
    });
    //print("App Signature Hash: $_appSignature"); // Print in console
  }

  @override
  void dispose() {
    super.dispose();
    _timer?.cancel();
  }
  //resend otp timer
  void startTimer() {
    setState(() {
      _start = 30;
    });
    _timer?.cancel();
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_start == 0) {
        setState(() {
          _timer?.cancel();
        });
      } else {
        setState(() {
          _start--;
        });
      }
    });
  }
  LoginModel loginData=LoginModel();
  // final firebaseService = FirebaseService();
  final LoginRepo loginRepo = LoginRepo();
  BuildContext? blocContext;
  // Position? position;
  @override
  Widget build(BuildContext context) {

    return BlocProvider(
  create: (context) => LoginBlocCubit(loginRepo),
  child: BlocListener<LoginBlocCubit, LoginBlocState>(
          listener: (context, state)  {
        if (state is LoginLoaded) {
          //success state to get data of otp resend
          loginData = state.data;
        }
        if(state is LoginOtpGet){
          cont.text=state.otp;
        }
        // if(state is GetLocationState){
        //   position=state.position;
        //   print("position.latitude ${position?.latitude}");
        // }
        if (state is LoginSocialLoaded) {
          //success state to get data of otp resend

          loginData = state.data;
          AppPreference.setString(StringConstant.authToken, loginData.data?.accessToken);
          AppPreference.setString(StringConstant.userId, loginData.data?.id);
          AppPreference.setBool(StringConstant.aadharVerifyStatus, loginData.aadharVerifyStatus);
          userId=loginData.data?.id;
          AppPreference.setString(StringConstant.profileCompletePercentage, '0');
          if(userId != null && (userId?.isNotEmpty??false)){
            LiveScoreRepo dashboardRepo=LiveScoreRepo();
            dashboardRepo.getNotificationCount();
          }
          userName=loginData.data?.userName ?? "";
          profileImage=loginData.data?.profilePhoto?? "";
          fullName=loginData.data?.fullName??'';
          AppPreference.setString(StringConstant.fullName, loginData.data?.fullName ?? "");
          AppPreference.setString(StringConstant.userName, loginData.data?.userName ?? "");
          AppPreference.setString(StringConstant.mobileNumber, loginData.data?.mobileNumber ??"");
          AppPreference.setString(StringConstant.balance, loginData.balance.toString() );
          AppPreference.setString(StringConstant.totalLegendCoins, loginData.totalLegendCoins.toString() );
          AppPreference.setString(StringConstant.userSkillScore, loginData.data?.skillScore??'0' );
          AppPreference.setString(StringConstant.profilePhoto, loginData.data?.profilePhoto?? "");
          AppPreference.setString(StringConstant.userName, loginData.data?.userTeamName?? "");

        }
        if (state is LoginSuccess) {
          loginData=state.data;
          AppPreference.setString(StringConstant.authToken, loginData.data?.accessToken);
          AppPreference.setString(StringConstant.userId, loginData.data?.id);
          AppPreference.setBool(StringConstant.aadharVerifyStatus, loginData.aadharVerifyStatus);
          userId=loginData.data?.id;
          AppPreference.setString(StringConstant.profileCompletePercentage, '0');
          if(userId != null && (userId?.isNotEmpty??false)){
            LiveScoreRepo dashboardRepo=LiveScoreRepo();
            dashboardRepo.getNotificationCount();
          }
          userName=loginData.data?.userName ?? "";
          profileImage=loginData.data?.profilePhoto?? "";
          AppPreference.setString(StringConstant.fullName, loginData.data?.fullName ?? "");
          AppPreference.setString(StringConstant.userName, loginData.data?.userName ?? "");
          AppPreference.setString(StringConstant.mobileNumber, loginData.data?.mobileNumber ??"");
          AppPreference.setString(StringConstant.balance, loginData.balance.toString() );
          AppPreference.setString(StringConstant.totalLegendCoins, loginData.totalLegendCoins.toString() );
          AppPreference.setString(StringConstant.userSkillScore, loginData.data?.skillScore??'0' );
          AppPreference.setString(StringConstant.profilePhoto, loginData.data?.profilePhoto?? "");
          AppPreference.setString(StringConstant.userName, loginData.data?.userTeamName?? "");
        }
        if(state is LoginError) {
        //  context.read<LoginBlocCubit>().getLocationPermission(context);
          showTopSnackBar(context, state.error, errorToast);

        }
          },
          child: BlocBuilder<LoginBlocCubit, LoginBlocState>(
            builder: (context, state) {
              blocContext=context;
              if(state is LoginBlocInitial) {
              //  context.read<LoginBlocCubit>().getLocationPermissionOtp(context);
              }
              return CustomAuthWidget(
                  pageTitle: LocalizationService().getString('otpVerifyPageTitle', StringConstant.otpVerifyPageTitle),
                  widget: Stack(
                    children: [
                      Column(
                        children: [
                          Text(
                            LocalizationService().getString('otpVerifyTitle', StringConstant.otpVerifyTitle),
                            style: TextThemeFile.blackBold24(context),
                          ),
                          Text(
                            "${LocalizationService().getString('otpVerifySubTitle',
                                StringConstant.otpVerifySubTitle)} +91 ${widget.number}",
                            textAlign: TextAlign.center, style: TextThemeFile.activeText14Poppins(context),
                          ),
                          sb(20),
                          PinCodeTextField(
                            inputFormatters: <TextInputFormatter>[
                              FilteringTextInputFormatter.allow(
                                  RegExp(r'[0-9]')),
                              FilteringTextInputFormatter.digitsOnly
                            ],
                            keyboardType: TextInputType.number,
                            length: 6,
                            obscureText: false,
                            onChanged:  (code) {
                          if (code.length == 6) {
                             cont.text = code;
                           }},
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
                            controller: cont,
                            appContext: context,
                          ),
                          CustomButton(
                            title: LocalizationService().getString('verify', StringConstant.verify),
                            onPress: () async {
                              if(state is! LoginLoading ) {
                                if(cont.text.isEmpty) {
                                  showTopSnackBar(context,"Please enter otp", errorToast);
                                }
                                // else if(position==null){
                                //   context.read<LoginBlocCubit>().getLocationPermission(context);
                                // }
                                else{
                                  if(widget.from =="socialLogin"){
                                    Map<String, dynamic> formData = {
                                      "mobileNumber": widget.number.toString(),
                                      "otp": cont.text,
                                      "latitude":position?.latitude,
                                      "longitude": position?.longitude,
                                    };
                                    await context.read<LoginBlocCubit>().otpVerifySocial(formData, context);
                                  } else{
                                    await context.read<LoginBlocCubit>().fetchDataLogin(
                                        widget.number.toString(),cont.text,
                                        position?.latitude, position?.longitude,context
                                    );
                                  }
                                }

                                // if (position?.longitude != null && position?.latitude !=null) {
                                //   if(widget.from =="socialLogin"){
                                //     if(cont.text.isEmpty) {
                                //       showTopSnackBar(context,"Please enter otp", errorToast);
                                //     }else{
                                //       Map<String, dynamic> formData = {
                                //         "mobileNumber": widget.number.toString(),
                                //         "otp": cont.text,
                                //       };
                                //       await context.read<LoginBlocCubit>().otpVerifySocial(formData, context);
                                //     }
                                //   } else{
                                //     if(cont.text.isEmpty) {
                                //       showTopSnackBar(context,"Please enter otp", errorToast);
                                //     }  else{
                                //       await context.read<LoginBlocCubit>().fetchDataLogin(
                                //           widget.number.toString(),cont.text,
                                //           position?.latitude, position?.longitude,context
                                //       );
                                //     }
                                //
                                //   }
                                // } else {
                                //   context.read<LoginBlocCubit>().getLocationPermission(context).then((val) async {
                                //     if (position?.longitude != null && position?.latitude !=null) {
                                //       if(widget.from =="socialLogin"){
                                //         Map<String, dynamic> formData = {
                                //           "mobileNumber": widget.number.toString(),
                                //           "otp": cont.text,
                                //         };
                                //         await context.read<LoginBlocCubit>().otpVerifySocial(formData, context);
                                //       } else{
                                //         await context.read<LoginBlocCubit>().fetchDataLogin(
                                //             widget.number.toString(),cont.text,
                                //             position?.latitude, position?.longitude,context
                                //         );
                                //         return showTopSnackBar(context, StringConstant.validLocation, errorToast);
                                //
                                //       }
                                //     }
                                //   });
                                //
                                // }
                              }
                            },
                            padding: const EdgeInsets.all(10),
                            margin: const EdgeInsets.fromLTRB(0, 40, 0, 10),
                            bgColor: splashBgColor,
                            height: getHeight(56, context),
                            width: deviceWidth(context),
                            borderRadius: 10,
                            textStyle: TextThemeFile.white16SemiBoldPoppins(context),
                          ),
                          const Spacer(),
                          Container(
                            margin: const EdgeInsets.fromLTRB(0, 25, 0, 40),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  LocalizationService().getString('doNotReceivedCode',
                                      StringConstant.doNotReceivedCode),
                                  style: TextThemeFile.black14MediumPoppins(context),
                                ),
                                sbw(5),
                                InkWell(onTap: _start == 0
                                      ? () async {
                                    cont.text = "";
                                    await context.read<LoginBlocCubit>().sendOTPOnNumber(
                                        widget.number.toString(),position?.latitude.toString()??'',position?.longitude.toString()??''
                                    ).then((val){
                                      startTimer();
                                      // Future.delayed(const Duration(seconds: 3), () async {
                                      //   if (loginData.data!.otp != null && loginData.data!.otp!.isNotEmpty) {
                                      //     cont.text = loginData.data!.otp!;
                                      //   }
                                      // });
                                    });
                                    showTopSnackBar(context, "Resending OTP...", sucessToast);
                                  } : null, // Disable if timer is active
                                  child: Text(
                                    _start == 0 ? LocalizationService().getString(
                                        'resend', StringConstant.resend) : "${LocalizationService().getString(
                                        'resend', StringConstant.resend)} $_start ${LocalizationService().getString(
                                        'seconds', StringConstant.seconds)}",
                                    style: TextThemeFile.textRed14Bold(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                      if (state is LoginLoading) showProgressBar()
                    ],
                  ), title: '');
            },
          ),
        ),
);
  }

  @override
  void codeUpdated() {
    // TODO: implement codeUpdated
    if(blocContext != null){
      blocContext?.read<LoginBlocCubit>().autoFillOtp(code??'');
    }
  }

}
