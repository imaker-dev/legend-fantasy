import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/login_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Login/custom_auth_widget.dart';
import 'package:fantasy_app/all_repo/register_repo.dart';
import 'package:fantasy_app/bloc_files/register_bloc/register_cubit.dart';
//ignore: must_be_immutable
class NewPasswordView extends StatelessWidget {
  NewPasswordView({super.key});

  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  bool passwordVisible = false;
  final registerRepo = RegisterRepo();
  LoginModel newPass= LoginModel();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RegisterCubit(registerRepo),
      child: BlocListener<RegisterCubit, RegisterState>(
        listener: (context, state) {
          if (state is RegisterChanged) {
            //changed state of age confirm
            passwordVisible = state.ageConfirmCheckbox;
          }
          if (state is SaveNewPasswordSucess) {
            //password reset success state
            newPass = state.data;
            showTopSnackBar(context,newPass.message.toString(), sucessToast);
            callNextScreen(context, AppRoute.loginWidgetPage);
          }
          if (state is SaveNewPasswordFailure) {
            //throws error message
            showTopSnackBar(context,state.error, errorToast);
          }
        },
        child: BlocBuilder<RegisterCubit, RegisterState>(
          builder: (context, state) {
            return CustomAuthWidget(
                pageTitle: StringConstant.newPasswordPageTitle,
                pageSubTitle: StringConstant.newPasswordPageSubTitle,
                onTap: (){
                  callNextScreenAndClearStack(context, AppRoute.loginWidgetPage);
                },
                widget: Stack(
                  children: [
                    Column(
                      children: [
                        Text(
                          StringConstant.newPasswordTitle,
                          style: TextThemeFile.blackBold24(context),
                        ),
                        sb(8),
                        Text(StringConstant.newPasswordSubTitle,
                            textAlign: TextAlign.center,
                            style: TextThemeFile.activeText14Poppins(context)),
                        CustomerTextField(
                          hintText: StringConstant.newPasswordHint,
                          secureText: false,
                          width: deviceWidth(context),
                          height: getHeight(56, context),
                          inputFormatters:<TextInputFormatter> [
                            FilteringTextInputFormatter.deny( RegExp(r'\s'))
                          ],
                          controller: passwordController,
                          margin: const EdgeInsets.fromLTRB(0, 25, 0, 10),
                          suffixIconVisible: false,
                        ),
                        CustomerTextField(
                            hintText: StringConstant.confirmNewPasswordHint,
                            secureText: !passwordVisible,
                            width: deviceWidth(context),
                            inputFormatters:<TextInputFormatter> [
                              FilteringTextInputFormatter.deny( RegExp(r'\s'))
                            ],
                            height: getHeight(56, context),
                            controller: confirmPasswordController,
                            padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
                            margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
                            suffixIconVisible: true,
                            suffixIcon: IconButton(
                                onPressed: () {
                                  //age confirm function state update
                                  context.read<RegisterCubit>().ageConfirm();
                                },
                                icon: Icon(passwordVisible
                                    ? Icons.visibility_off : Icons.visibility))),
                        CustomButton(
                          title: StringConstant.verify,
                          onPress: () async {
                            if(state is! RegisterLoading){
                              if (passwordController.text.isEmpty ||
                                  confirmPasswordController.text.isEmpty) {
                                showTopSnackBar(context,
                                    'Please Enter Your new Password', errorToast);
                              } else if (passwordController.text !=
                                  confirmPasswordController.text) {
                                showTopSnackBar(context,
                                    'Your Confirm password not Match to the New password.',
                                    errorToast);
                              } else {
                                Map<String, dynamic> formData = {
                                  "password": passwordController.text,
                                  "confirmPassword": confirmPasswordController.text
                                };
                                //change password api
                                context.read<RegisterCubit>().changeNewPassword(formData);
                              }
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
