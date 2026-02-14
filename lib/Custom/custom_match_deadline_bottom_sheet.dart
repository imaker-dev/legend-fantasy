import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomMatchDeadlineBottomSheet extends StatelessWidget {
  final VoidCallback onTap;
  const CustomMatchDeadlineBottomSheet({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      padding: const EdgeInsets.fromLTRB(16, 20, 16, 20),
      decoration: const BoxDecoration(
        color: white,
        borderRadius: BorderRadius.only(topLeft: Radius.circular(12),topRight: Radius.circular(12))
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(   LocalizationService().getString('deadlinePassed', StringConstant.deadlinePassed),style: TextThemeFile.black16SemiBoldPoppins(context),),
          Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.only(top: 15),
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: arrowBackground,width: 5)
            ),
            child: const Icon(Icons.warning_amber,color: mainColor2,size: 35),
          ),
          Container(
            margin: const EdgeInsets.only(top: 25,bottom: 15),
            child: Text(
            textAlign: TextAlign.center,
                LocalizationService().getString('cantJoinAnyMore', StringConstant.cantJoinAnyMore)
          ),),
          CustomButton(
              title:LocalizationService().getString('viewUpcomingMatches', StringConstant.viewUpcomingMatches).toUpperCase(),
              onPress: () {
                onTap();
              },
              bgColor: green,
              borderRadius: 5,
              padding: const EdgeInsets.only(top: 10,bottom: 10),
              textStyle: TextThemeFile.white14SemiBoldPoppins(context))
        ],
      ),
    );
  }
}
