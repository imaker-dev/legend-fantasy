import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/all_repo/report_user_repo.dart';
import 'package:fantasy_app/bloc_files/report_user_bloc/report_user_cubit.dart';

class ReportProfileDetail extends StatelessWidget {
  final dynamic screenType;
  final String userId;
   ReportProfileDetail({super.key,this.screenType, required this.userId});
   final ReportUserRepo reportUserRepo=ReportUserRepo();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => ReportUserCubit(reportUserRepo),
  child: BlocListener<ReportUserCubit, ReportUserState>(
  listener: (context, state) {
     if(state is ReportUserSucess){
       //report success message
       pop(context);
       showTopSnackBar(context, state.sucessMessage, sucessToast);
       pop(context);
     }
     if(state is ReportUserFailure){
       //report error message
       showTopSnackBar(context, state.error, errorToast);
     }
  },
  child: BlocBuilder<ReportUserCubit, ReportUserState>(
  builder: (context, state) {
    return Scaffold(
      backgroundColor: white,
      appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            leadingIcon: GestureDetector(
                onTap: (){
                  pop(context);
                },
                child:  const Icon(Icons.close,color: white,size: 30,)
            ),
            title: '',titleWidget: Text(LocalizationService().getString('reportProfile',StringConstant.reportProfile),style: TextThemeFile.white18BoldKunnari(context),),)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: screenType==1?Column(
          //report for profile picture
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
              Text(LocalizationService().getString('titlePictureReport',StringConstant.titlePictureReport),style: TextThemeFile.black14SemiBoldPoppinsFixed(context),),
                sb(10),
                  Text(LocalizationService().getString('descPictureReport',StringConstant.descPictureReport),
                  style: TextThemeFile.black12Poppins(context),)
                ],
              ),
            ),
            CustomButton(title:LocalizationService().getString('report',StringConstant.report), onPress: (){
              Map<String,dynamic> formData={
                'reportUser':userId,
                'reason':'Profile Picture is disrespectful and unsuitable.',
                'reportType':1
              };
              //api calling report user
              context.read<ReportUserCubit>().reportUser(formData);
            }, bgColor: green, borderRadius: 68,
              padding: const EdgeInsets.all(12),
                textStyle: TextThemeFile.white12w600Poppins(context)),
            sb(10),
            CustomButton(title:LocalizationService().getString('cancel',StringConstant.cancel), onPress: (){
              pop(context);
            }, bgColor: white, borderRadius: 68,
                padding: const EdgeInsets.all(12),
                textStyle: TextThemeFile.black12SemiBoldPoppins(context),borderColor: blackBg,borderWith: 1,),
          ],
        ):
        Column(children: [
          //report for violent content
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(LocalizationService().getString('titleContentReport',StringConstant.titleContentReport),style: TextThemeFile.black14SemiBoldPoppinsFixed(context),),
                  sb(10),
                  Text(LocalizationService().getString('descContentReport',StringConstant.descContentReport),
                    style: TextThemeFile.black12Poppins(context),)
                ],
              ),
            ),
            CustomButton(title: LocalizationService().getString('report',StringConstant.report), onPress: (){
              Map<String,dynamic> formData={
                'reportUser':userId,
                'reason':'Team name is unacceptable and offensive.',
                'reportType':2
              };
              //api calling report user
              context.read<ReportUserCubit>().reportUser(formData);
            }, bgColor: green, borderRadius: 68,
                padding: const EdgeInsets.all(12),
                textStyle: TextThemeFile.white12w600Poppins(context)),
            sb(10),
            CustomButton(title: LocalizationService().getString('cancel',StringConstant.cancel), onPress: (){
              pop(context);
            }, bgColor: white, borderRadius: 68,
              padding: const EdgeInsets.all(12),
              textStyle: TextThemeFile.black12SemiBoldPoppins(context),borderColor: blackBg,borderWith: 1,),
          ],
        ),
      ),

    );
  },
),
),
);
  }
}