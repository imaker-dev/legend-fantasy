// import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/forgot_password_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/all_repo/login_repo.dart';
import 'package:fantasy_app/all_repo/register_repo.dart';
import 'package:fantasy_app/bloc_files/login_bloc/login_bloc_cubit.dart';
import 'package:sms_autofill/sms_autofill.dart';

class PasswordResetView extends StatefulWidget {
  const PasswordResetView({super.key});

  @override
  State<PasswordResetView> createState() => _PasswordResetViewState();
}
class _PasswordResetViewState extends State<PasswordResetView> {
  final LoginRepo loginRepo = LoginRepo();
  final numberController = TextEditingController();
  ForgotPasswordModel forgotPasswordModel = ForgotPasswordModel();
  String _verificationId="";
  RegisterRepo registerRepo = RegisterRepo();
  @override
  void initState() {
    listenForOtp();
    super.initState();
  }
  //auto listen sms otp
  void listenForOtp() async {
    await SmsAutoFill().listenForCode();
  }
  // final firebaseService = FirebaseService();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginBlocCubit(loginRepo),
      child: BlocListener<LoginBlocCubit, LoginBlocState>(
        listener: (context, state) {
       if (state is LoginError) {
            //throws error message
            showTopSnackBar(context,state.error, errorToast);
          }
        },
        child: BlocBuilder<LoginBlocCubit, LoginBlocState>(
          builder: (context, state) {
            return CustomAuthWidget(
                pageTitle: LocalizationService().getString('resetPasswordPageTitle', StringConstant.resetPasswordPageTitle),
                pageSubTitle: LocalizationService().getString('resetPasswordPageSubTitle', StringConstant.resetPasswordPageSubTitle),
                widget: Stack(
                  children: [
                    Column(mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(LocalizationService().getString('resetPasswordTitle', StringConstant.resetPasswordTitle),
                          style: TextThemeFile.blackBold24(context),
                        ),
                        sb(8),
                        Text(LocalizationService().getString('resetPasswordSubTitle', StringConstant.resetPasswordSubTitle),
                            textAlign: TextAlign.center,
                            style: TextThemeFile.activeText14Poppins(context)),
                        CustomerTextField(
                          hintText:LocalizationService().getString('usernameHintText', StringConstant.usernameHintText),
                          secureText: false,
                          maxLength: 10,
                          keyboardType: TextInputType.number,
                          width: deviceWidth(context),
                          height: getHeight(56, context),
                          controller: numberController,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          margin: const EdgeInsets.fromLTRB(0, 32, 0, 40),
                          suffixIconVisible: false,
                        ),
                        CustomButton(
                          title: LocalizationService().getString('sendCode', StringConstant.sendCode),
                          onPress: () async {
                            if (numberController.text.isNotEmpty) {
                         //     verifyPhoneNumber();
                            } else {
                              showTopSnackBar(context,LocalizationService()
                                  .getString('usernameHintText', StringConstant.usernameHintText), errorToast);
                            }
                          },
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.fromLTRB(0, 5, 0, 10),
                          bgColor: splashBgColor,
                          height: getHeight(50, context),
                          width: deviceWidth(context),
                          borderRadius: 10,
                          textStyle: TextThemeFile.white16SemiBoldPoppins(context),
                        ),
                        const Spacer(),
                        Container(margin: const EdgeInsets.fromLTRB(15, 5, 15, 20),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text( LocalizationService()
                                  .getString('rememberPassword', StringConstant.rememberPassword),
                                style: TextThemeFile.black14MediumPoppins(context),
                              ),
                              sbw(5),
                              InkWell(
                                onTap: () {
                                  pop(context);
                                },
                                child: Text(  LocalizationService()
                                    .getString('loginSmallTitle', StringConstant.loginSmallTitle),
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
                ),
                title: '');
          },
        ),
      ),
    );
  }
  //verify phone number to get sms otp firebase
  // final FirebaseAuth auth = FirebaseAuth.instance;
  // Future<void> verifyPhoneNumber({bool isResend = false}) async {
  //   final phoneNumber = '+91${numberController.text}';
  //   if (phoneNumber.isEmpty) return;
  //
  //   await firebaseService.verifyPhoneNumber(
  //     phoneNumber: phoneNumber,
  //   //  forceResendingToken:  null,
  //     onCodeSent: (verificationId) {
  //       setState(() {
  //         _verificationId = verificationId;
  //       });
  //             callNextScreen(context, AppRoute.otpVerificationPage, argument: {
  //               'from': AppRoute.loginWidgetPage,
  //               'verificationId': _verificationId,
  //               'number' :numberController.text.trim()
  //             });
  //     },
  //     onVerificationCompleted: (credential) async {
  //       await firebaseService.signInWithOtp(
  //         verificationId: credential.verificationId ?? "",
  //         otp: credential.smsCode ?? "",
  //       );
  //     },
  //     onVerificationFailed: (error) {
  //       showTopSnackBar(context, error.message ?? "Verification failed", errorToast);
  //     },
  //     onTimeout: (verificationId) {
  //       setState(() {
  //         _verificationId = verificationId;
  //       });
  //     },
  //   );
  // }
}
