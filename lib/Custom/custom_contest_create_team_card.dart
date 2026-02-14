import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomContestCreateTeamCard extends StatelessWidget {
  final String teamName;
  final String captainName;
  final String viseCaptainName;
  final String contestAmount;
  final VoidCallback editBtnClick;
  final VoidCallback switchBtnClick;
  final VoidCallback addBtnClick;
  final VoidCallback onTap;
  final bool addBtnVisible;

  const CustomContestCreateTeamCard(
      {super.key,
      required this.teamName,
      required this.captainName,
      required this.viseCaptainName,
      required this.contestAmount,
      required this.editBtnClick,
      required this.switchBtnClick,
      required this.onTap,
      required this.addBtnClick,
        required this.addBtnVisible});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Column(
        children: [
          Container(
            margin: const EdgeInsets.only(top: 10),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
                color: teamCardBg,
                borderRadius: BorderRadius.circular(10),
                border:
                    Border.all(color: lightRedBorder.withOpacity(0.7), width: 1)),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text( teamName,
                          style: TextThemeFile.black16BoldPoppins(context)),
                    ),
                    InkWell(
                      onTap: editBtnClick,
                      child: const Icon(
                        Icons.edit_outlined,
                        color: blackBg,
                        size: 20,
                      ),
                    ),
                    sbw(10),
                    InkWell(
                      onTap: switchBtnClick,
                      child: const Icon(
                        Icons.swap_horiz_outlined,
                        color: blackBg,
                      ),
                    ),
                  ],
                ),
                Container(
                  margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text( LocalizationService().getString('captain', StringConstant.captain),
                            style: TextThemeFile.activeText12Poppins(context),
                          ),
                          Text(
                            captainName.length > 8
                                ? "${captainName.substring(0, 8)}.."
                                : captainName,
                            style: TextThemeFile.black12Poppins(context),
                          ),
                        ],
                      ),
                      sbw(16),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text( LocalizationService().getString('viceCaptain', StringConstant.viceCaptain),
                            style: TextThemeFile.activeText12Poppins(context),
                          ),
                          Text(
                            viseCaptainName.length > 8
                                ? "${viseCaptainName.substring(0, 8)}.."
                                : viseCaptainName,
                            style: TextThemeFile.black12Poppins(context),
                          ),
                        ],
                      )
                    ],
                  ),
                )
              ],
            ),
          ),
          if(addBtnVisible)
          CustomButton(
            titleWidget: RichText(
                text: TextSpan(children: [
              TextSpan(
                  text: '${LocalizationService().getString('addTeam', StringConstant.addTeam).toUpperCase()} ',
                  style: /*const  TextStyle(color: blackBg,fontWeight: FontWeight.w500)*/
                      TextThemeFile.black16BoldPoppins(context)),
              TextSpan(
                  text: StringConstant.rupeesTitle,
                  style: TextThemeFile.black16SemiBold(context)),
              TextSpan(
                  text: contestAmount,
                  style: TextThemeFile.black16BoldPoppins(context))
            ])),
            title: " ",
            onPress: addBtnClick,
            padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
            margin: const EdgeInsets.only(top: 8, bottom: 10),
            bgColor: transparent,
            height: getHeight(45, context),
            width: deviceWidth(context),
            borderRadius: 8,
            borderWith: 1,
            textStyle: TextThemeFile.black16MediumPoppins(context),
            borderColor: blackBg,
          )
        ],
      ),
    );
  }
}
