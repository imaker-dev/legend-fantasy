import 'package:fantasy_app/main.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/comman_repo.dart';
import 'package:fantasy_app/bloc_files/comman_bloc/comman_cubit.dart';

class LicenseVerify extends StatefulWidget {
  const LicenseVerify({super.key});

  @override
  State<LicenseVerify> createState() => _LicenseVerifyState();
}

class _LicenseVerifyState extends State<LicenseVerify> {
  CommanRepo commanRepo=CommanRepo();
  final licenseController=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => CommanCubit(commanRepo),
  child: Scaffold(backgroundColor: mainColor,
      body: BlocListener<CommanCubit, CommanState>(
  listener: (context, state) {
    if (state is CommanSportSucess) {
      //initialize sport data and get from api
      sportModel = state.sportModel;
      //initialize banner data and get from api
      bannerModel = state.data;
      screenShotPermission=bannerModel.screenShotPermission??false;
      //assign sport id to tab index
      initialTab = int.parse(sportModel.data?[0].sportsType ?? '0') - 1;
    }
    if(state is CommanSucess){
      if(state.data['status']==ApiConstant.sucess1 ){
        isUserLicenseVerify=true;
       // AppPreference.setBool(StringConstant.isLicenseVerify, true);
        callNextScreenWithEnd(context, AppRoute.splashPage);
      }
    }
    if(state is CommanFailure){
      showTopSnackBar(context, state.error, errorToast);
    }
  },
  child: BlocBuilder<CommanCubit, CommanState>(
        builder: (context, state) {
          if (state is CommanInitial) {
            DeveloperModeChecker.checkAndShowDialog(context);
            DeveloperModeChecker.closeDialog(context);
            //sports tap api calling to get all sports
            context.read<CommanCubit>().sportView();
            //banner api calling to get banners
            context.read<CommanCubit>().banner();
          }
          return Stack(
            children: [
              Padding(padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(30, 30, 30, 0),
                      child:  SizedBox(
                        height: 200,
                        child: SvgPicture.asset(
                            ImagePathConstant.appMainLogo),
                      ),
                    ),
                    Expanded(
                        child: SingleChildScrollView(
                          child: Column(
                                                //mainAxisAlignment: MainAxisAlignment.center,
                                                //crossAxisAlignment: CrossAxisAlignment.center,
                                                children: [
                          sb(40),
                          Text('Verify Your License',
                            style: TextThemeFile.white24Bold(context),
                          ),
                          sb(40),
                          Container(
                            margin: const EdgeInsets.only(left: 16,right: 16),
                            child: TextFormField(
                              controller: licenseController,
                              obscureText: true,
                              onTapOutside: (pt){
                                FocusScope.of(context).unfocus();
                              },
                              decoration: InputDecoration(
                                focusedBorder: OutlineInputBorder(borderSide: BorderSide(color: arrowBackground,),borderRadius: BorderRadius.circular(12)),
                                  border: OutlineInputBorder(borderSide: BorderSide(color: arrowBackground,),borderRadius: BorderRadius.circular(12)),
                                  fillColor: white,filled: true,
                                  hintText: 'Enter your license key'
                              ),
                            ),
                          ),
                          sb(25),
                          CustomButton(
                            title: LocalizationService().getString('continueButton',
                                StringConstant.continueButton),
                            onPress: () {
                              //callNextScreen(context, AppRoute.splashPage);
                              if(state is! CommanLoading){
                                if(licenseController.text.isNotEmpty){
                                  context.read<CommanCubit>().verifyMasterPassword(licenseController.text);
                                }else{
                                  showTopSnackBar(context, 'Enter Your License Key', errorToast);
                                }
                              }
                            },
                            padding: const EdgeInsets.only(top: 8, bottom: 8),
                            bgColor: white, height: 50, width: double.infinity,
                            borderRadius: 8, margin: const EdgeInsets.only(
                              right: 16, left: 16, bottom: 8),
                            textStyle: TextThemeFile.black16BoldPoppins(context),
                          ),
                          sb(20),
                                                ],
                                              ),
                        ))

                  ],
                ),
              ),
              if(state is CommanLoading) Center(child: showProgressBar(),)
            ],
          );
        },
      ),
)
         
    ),
);
  }
}
