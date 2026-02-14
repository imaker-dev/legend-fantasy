import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class IgnoreRequestBottom extends StatelessWidget {
  final VoidCallback ignoreTap;
  final VoidCallback cancelTap;
  const IgnoreRequestBottom({super.key, required this.ignoreTap, required this.cancelTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      padding: const EdgeInsets.only(left: 16,right: 16,top: 16,bottom: 12),
      decoration: const BoxDecoration(
          borderRadius: BorderRadius.only(topRight: Radius.circular(8),topLeft: Radius.circular(8)),color: white
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(LocalizationService().getString('areYouSure', StringConstant.areYouSure),style: TextThemeFile.black16SemiBoldPoppins(context),),
          sb(12),
          Text(LocalizationService().getString('ignoreRequestChat', StringConstant.ignoreRequestChat),textAlign: TextAlign.center,style: TextThemeFile.activeText14Poppins(context),),
          sb(12),
          CustomButton(
              padding: const EdgeInsets.only(top: 8,bottom: 8),
              title: LocalizationService().getString('ignoreRequest', StringConstant.ignoreRequest).toUpperCase(), onPress: (){
             ignoreTap();
          }, bgColor: green, borderRadius: 5, textStyle: TextThemeFile.white16BoldPoppins(context)),
          sb(12),
          CustomButton(
              padding: const EdgeInsets.only(top: 8,bottom: 8),
              title: LocalizationService().getString('cancel', StringConstant.cancel).toUpperCase(), onPress: (){
            cancelTap();
          }, bgColor: transparent,borderColor: arrowBackground, borderRadius: 5, textStyle: TextThemeFile.black16BoldPoppins(context))
        ],
      ),
    );
  }
}
