import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';

class ReportProfile extends StatelessWidget {
  final String reportUserId;
  const ReportProfile({super.key, required this.reportUserId});

  @override
    Widget build(BuildContext context) {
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
        body: Column(
          children: [
            sb(5),
            CustomListTile(title:LocalizationService().getString('titleReport1',StringConstant.titleReport1),
              titleTextStyle:TextThemeFile.black12SemiBoldPoppins(context),
              subTitle:LocalizationService().getString('subTitleReport1',StringConstant.subTitleReport1) ,
            trailingIconPath: ImagePathConstant.rightArrow,
              onTap: (){
                callNextScreen(
                    context, AppRoute.reportProfileDetail,argument: {'screenType':1,'userId':reportUserId});
              },),
            sb(5),
            divider(),
            sb(5),
            CustomListTile(title:LocalizationService().getString('titleReport2',StringConstant.titleReport2),
              titleTextStyle:TextThemeFile.black12SemiBoldPoppins(context),
              subTitle: LocalizationService().getString('subTitleReport1',StringConstant.subTitleReport1),
              trailingIconPath: ImagePathConstant.rightArrow,
            onTap: (){
              callNextScreen(
                  context, AppRoute.reportProfileDetail,argument: {'screenType':2,'userId':reportUserId});
            },),
            sb(5),
            divider(),
          ],
        ),

      );
    }
}
