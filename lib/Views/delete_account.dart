import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_textField.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

class DeleteAccount extends StatelessWidget {
  DeleteAccount({super.key});
  final msgController = TextEditingController();
  final drawerRepo = DrawerRepo();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => DrawerCubit(drawerRepo),
      child: BlocBuilder<DrawerCubit, DrawerState>(
        builder: (context, state) {
          if (state is DeleteSuccess) {
            //delete api success - redirection login page
            callNextScreenAndClearStack(context, AppRoute.loginWidgetPage);
          }
          if (state is DrawerError) {
            //throws error message
            showTopSnackBar(context,StringConstant.internalServerError, errorToast);
          }
          return Scaffold(
            appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
              child: GradientAppBar(
                title: LocalizationService().getString('deleteAccount',StringConstant.deleteAccount)
              ),
            ),
            body: Padding(padding: const EdgeInsets.all(12.0),
              child: Column(
                children: [
                  CustomerTextField(
                    hintText: LocalizationService().getString('deleteAccountReason',StringConstant.deleteAccountReason),
                    controller: msgController, maxLines: 5,
                  ),
                  const Spacer(),
                  CustomButton(
                      title:LocalizationService().getString('delete',StringConstant.delete),
                      onPress: () {
                        if (msgController.text.isNotEmpty) {
                          showDialog(
                            context: context,
                            builder: (BuildContext context) {
                              return AlertDialog(
                                title:  Text( LocalizationService().getString('deleteAccount',StringConstant.deleteAccount)),
                                content:  Text( LocalizationService().getString('deleteAccountSure',StringConstant.deleteAccountSure),),
                                actions: [
                                  BlocProvider(
                                    create: (context) => DrawerCubit(drawerRepo),
                                    child: BlocBuilder<DrawerCubit, DrawerState>(
                                      builder: (context, state) {
                                        return TextButton(
                                          child: Text(  LocalizationService().getString('ok',StringConstant.ok)),
                                          onPressed: () {
                                            //account delete api calling
                                            context.read<DrawerCubit>().deleteAccount(
                                                    msgController.text, context);
                                            msgController.clear();
                                          },
                                        );
                                      },
                                    ),
                                  ),
                              TextButton(
                              child: Text(LocalizationService().getString('cancelBtn',StringConstant.cancel)),
                              onPressed: () {
                                pop(context);
                                msgController.clear();
                              }),
                                ],
                              );
                            },
                          );
                        } else if (msgController.text.isEmpty) {
                          showTopSnackBar(context, LocalizationService().getString('deleteAccountReason',StringConstant.deleteAccountReason), errorToast);
                        }
                      },
                      bgColor: mainColor, borderRadius: 12,
                      padding: const EdgeInsets.all(12),
                      textStyle: TextThemeFile.white12BoldPoppins(context))
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}