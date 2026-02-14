import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:geolocator/geolocator.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/register_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/Views/Notification/notification_service.dart';
import 'package:fantasy_app/all_repo/register_repo.dart';
import 'package:fantasy_app/bloc_files/register_bloc/register_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class RegisterView extends StatelessWidget {
  RegisterView({super.key});

  final usernameController = TextEditingController();
  final numberController = TextEditingController();
  final passwordController = TextEditingController();
  final referController = TextEditingController();
  bool ageConfirmCheckbox = false;
  String? deviceToken;
  final RegisterRepo registerRepo = RegisterRepo();
  //final NotificationService notificationService = NotificationService();
  Position? position;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(registerRepo),
      child: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) async {
          if (state is RegisterChanged) {
            //age confirm check box ui update
            ageConfirmCheckbox = state.ageConfirmCheckbox;
          }
          if(state is GetLocationState){
            position=state.position;
          }
          if (state is RegisterSucess) {
            //success state to get data and save in preferences
            RegisterModel registerData = state.registerData;
            AppPreference.setString(StringConstant.authToken, registerData.data?.accessToken);
            AppPreference.setString(StringConstant.email, registerData.data?.email ??"");
            AppPreference.setBool(StringConstant.aadharVerifyStatus, registerData.data?.aadharVerifyStatus ??false);
            AppPreference.setString(StringConstant.mobileNumber, registerData.data?.mobileNumber ??"");
            AppPreference.setString(StringConstant.fullName, registerData.data?.fullName ??"");
            AppPreference.setString(StringConstant.userName, registerData.data?.userName ??"");
            AppPreference.setString(StringConstant.balance, "0");
            AppPreference.setString(StringConstant.totalLegendCoins, registerData.totalLegendCoins.toString() );
            AppPreference.setString(StringConstant.userId,registerData.data?.id);
            userId=registerData.data?.id;
            userName=registerData.data?.userName;
            AppPreference.setString(StringConstant.profilePhoto, "");
            showTopSnackBar(context, registerData.message.toString(), sucessToast);
            callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage, argument: {'index': 0});
          }
          if (state is RegisterFailure) {
            final data = state.error;
            //throws error message
            showTopSnackBar(context, data, errorToast);
          }
        },
        child: BlocBuilder<RegisterCubit, RegisterState>(
          builder: (context, state) {
            if(state is RegisterInitial) {
                //position = await getLocation(context);
              //context.read<RegisterCubit>().getLocationPermission(context);
            }
            return CustomAuthWidget(
                pageTitle:  LocalizationService()
                    .getString('registerPageTitle', StringConstant.registerPageTitle),
                pageSubTitle: LocalizationService()
                    .getString('registerPageSubTitle', StringConstant.registerPageSubTitle),
                widget: Stack(
                  children: [
                    Column(
                      children: [
                        Text(
                          LocalizationService().getString('registerTitle', StringConstant.registerTitle),
                          style: TextThemeFile.blackBold24(context),
                        ),
                        CustomerTextField(
                          hintText: LocalizationService().getString('userNameHint', StringConstant.userNameHint),
                          secureText: false,
                          width: deviceWidth(context),
                          controller: usernameController,
                          margin: const EdgeInsets.fromLTRB(0, 32, 0, 0),
                          suffixIconVisible: false,
                        ),
                        CustomerTextField(
                          hintText: LocalizationService().getString('usernameHintText', StringConstant.usernameHintText),
                          secureText: false,
                          width: deviceWidth(context),
                          controller: numberController,
                          keyboardType: TextInputType.number,
                          maxLength: 10,
                          inputFormatters: <TextInputFormatter>[
                            FilteringTextInputFormatter.allow(RegExp(r'[0-9]')),
                            FilteringTextInputFormatter.digitsOnly
                          ],
                          margin: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                          suffixIconVisible: true,
                        ),
                        CustomerTextField(
                          hintText: LocalizationService().getString('passwordHintText', StringConstant.passwordHintText),
                          secureText: true,
                          width: deviceWidth(context),
                          height: getHeight(56, context),
                          inputFormatters:<TextInputFormatter> [
                            FilteringTextInputFormatter.deny( RegExp(r'\s'))
                          ],
                          controller: passwordController,
                          margin: const EdgeInsets.fromLTRB(0, 16, 0, 0),
                          suffixIconVisible: true,
                        ),
                        CustomerTextField(
                          hintText:LocalizationService().getString('referCodeHint', StringConstant.referCodeHint),
                          secureText: false,
                          width: deviceWidth(context),
                          controller: referController,
                          margin: const EdgeInsets.fromLTRB(0, 16, 0, 24),
                          suffixIconVisible: true,
                        ),
                        Row(
                          children: [
                            SizedBox(
                              height: getHeight(15, context),
                              width: getWidth(15, context),
                              child: Checkbox(
                                  activeColor: splashBgColor,
                                  visualDensity: const VisualDensity(
                                      horizontal: VisualDensity.minimumDensity,
                                      vertical: VisualDensity.minimumDensity),
                                  value: ageConfirmCheckbox,
                                  onChanged: (value) {
                                    context.read<RegisterCubit>().ageConfirm();
                                  }),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(8, 0, 0, 0),
                              child: Text(  LocalizationService()
                                  .getString('ageConfirmText', StringConstant.ageConfirmText),
                                  style: TextThemeFile.activeText10Poppins(context)),
                            ),
                          ],
                        ),
                        CustomButton(
                          title: LocalizationService().getString('registerBtn', StringConstant.registerBtn),
                          onPress: () async {
                            //get location
                            if(state is! RegisterLoading ){
                              //getLocation(context);
                              if (usernameController.text.isEmpty) {
                                return showTopSnackBar(context,StringConstant.userNameHint, errorToast);
                              } else if (numberController.text.isEmpty) {
                                return showTopSnackBar(context, StringConstant.usernameHintText, errorToast);
                              } else if (numberController.text.isNotEmpty && numberController.text.length < 10) {
                                return showTopSnackBar(context, StringConstant.validMobileNo, errorToast);
                              } else if (passwordController.text.isEmpty) {
                                return showTopSnackBar(context, StringConstant.validPassword, errorToast);
                              } else if (passwordController.text.length < 8) {
                                return showTopSnackBar(context, StringConstant.validPassword, errorToast);
                              } else if (referController.text.isNotEmpty && referController.text.length > 15) {
                                return showTopSnackBar(context, StringConstant.validReferralCode, errorToast);
                              } else if (!ageConfirmCheckbox) {
                                return showTopSnackBar(context, StringConstant.validAge, errorToast);
                              } else if (position == null) {
                                context.read<RegisterCubit>().getLocationPermission(context);
                                return showTopSnackBar(context, StringConstant.validLocation, errorToast);
                              } else {
                              //  deviceToken=await notificationService.getDeviceToken();
                                Map<String, dynamic> formData = {
                                  "fullName": usernameController.text,
                                  "mobileNumber": numberController.text,
                                  "password": passwordController.text,
                                  "referalCode": referController.text,
                                  "fcmToken": deviceToken,
                                  "role": StringConstant.appRegisterRole,
                                  "latitude":position?.latitude??0,
                                  "longitude":position?.longitude??0,
                                };
                                //register user data api calling
                                await context.read<RegisterCubit>().registerData(formData);
                              }
                            }

                          },
                          padding: const EdgeInsets.all(10),
                          margin: const EdgeInsets.fromLTRB(0, 14, 0, 24),
                          bgColor: ageConfirmCheckbox ? splashBgColor : deActiveBtn,
                          width: deviceWidth(context),
                          borderRadius: 10,
                          textStyle: TextThemeFile.white16SemiBoldPoppins(context),
                        ),
                        Container(
                          margin: const EdgeInsets.fromLTRB(0, 30, 0, 10),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text( LocalizationService().getString('alreadyHaveAccount', StringConstant.alreadyHaveAccount)),
                              sbw(5),
                              InkWell(
                                onTap: () {
                                  pop(context);
                                },
                                child: Text(
                                  LocalizationService().getString('loginNow', StringConstant.loginNow),
                                  style: TextThemeFile.textRed14Bold(context),
                                ),
                              ),
                            ],
                          ),
                        ),
                        Expanded(child: Container()),
                      ],
                    ),
                    if (state is RegisterLoading) showProgressBar()
                  ],
                ),
                title: '');
          },
        ),
      ),
    );
  }
}
