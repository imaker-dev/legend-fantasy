import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
class CustomCareerStatsCard extends StatelessWidget {
  final String contestCount;
  final String matchesCount;
  final String losingCount;
  final String winningCount;
  final String joiningLine;

  const CustomCareerStatsCard({super.key, required this.contestCount, required this.matchesCount, required this.losingCount, required this.winningCount, required this.joiningLine});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: deviceWidth(context),
          margin: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
              color: white,
              borderRadius: const BorderRadius.only(
                  topRight: Radius.circular(16),
                  topLeft: Radius.circular(16)),
              border: Border.all(color: myMatchCardBg, width: 1)),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( LocalizationService().getString('careerStats', StringConstant.careerStats),
                textAlign: TextAlign.left,
                style:TextThemeFile.black16BoldPoppins(context),
              ),
              sb(16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Container(
                    width:deviceWidth(context) * 0.21,
                    padding: const EdgeInsets.fromLTRB(4, 6, 4, 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: arrowBackground, width: 1)),
                    child: Column(
                      children: [
                        SizedBox(
                          height: getHeight(45, context),
                          width: getWidth(45, context),
                          child: Image.asset(
                            ImagePathConstant.contestImage,
                            fit: BoxFit.contain,
                          ),
                        ),
                        sb(3),
                        Text( LocalizationService().getString('contest', StringConstant.contest),
                          style: TextThemeFile.activeText11Poppins(context)
                        ),
                        sb(3),
                        Text(
                          contestCount,
                          style: TextThemeFile.black16BoldPoppins(context)
                        )
                      ],
                    ),
                  ),
                  Container(
                      width:deviceWidth(context) * 0.21,
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: arrowBackground, width: 1)),
                    child: Column(
                      children: [
                        SizedBox(
                          height: getHeight(45, context),
                          width: getWidth(45, context),
                          child: Image.asset(
                            ImagePathConstant.matchesImage,
                            fit: BoxFit.contain,
                          ),
                        ),
                        sb(3),
                        Text(LocalizationService().getString('matches', StringConstant.matches),
                          style: TextThemeFile.activeText11Poppins(context)
                        ),
                        sb(3),
                        Text(
                          matchesCount,
                          style: TextThemeFile.black16BoldPoppins(context),
                        )
                      ],
                    ),
                  ),
                  Container(
                    width:deviceWidth(context) * 0.21,
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: arrowBackground, width: 1)),
                    child: Column(
                      children: [
                        SizedBox(
                          height: getHeight(45, context),
                          width: getWidth(45, context),
                          child: Image.asset(
                            ImagePathConstant.winningsImage,
                            fit: BoxFit.contain,
                          ),
                        ),
                        sb(3),
                        Text(LocalizationService().getString('winning', StringConstant.winning),
                          style: TextThemeFile.activeText11Poppins(context)
                        ),
                        sb(3),
                        Text(
                          winningCount,
                          style:TextThemeFile.black16BoldPoppins(context)
                        )
                      ],
                    ),
                  ),
                  Container(
                    width:deviceWidth(context) * 0.21,
                    padding: const EdgeInsets.fromLTRB(8, 6, 8, 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(
                            color: arrowBackground, width: 1)),
                    child: Column(
                      children: [
                        SizedBox(
                          height: getHeight(45, context),
                          width: getWidth(45, context),
                          child: Image.asset(
                            ImagePathConstant.losingImage,
                            fit: BoxFit.contain,
                          ),
                        ),
                        sb(3),
                        Text(LocalizationService().getString('losing', StringConstant.losing),
                          style:  TextThemeFile.activeText11Poppins(context),
                        ),
                        sb(3),
                        Text(
                          losingCount,
                          style: TextThemeFile.black16BoldPoppins(context)
                        )
                      ],
                    ),
                  ),
                ],
              )
            ],
          ),
        ),
        Container(
          alignment: Alignment.center,
          width: deviceWidth(context),
          margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
          padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
          decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomRight: Radius.circular(16),
                  bottomLeft: Radius.circular(16)),
              border: Border(
                  left: BorderSide(color: myMatchCardBg, width: 1),
                  right: BorderSide(color: myMatchCardBg, width: 1),
                  bottom:
                  BorderSide(color: myMatchCardBg, width: 1))),
          child: Text(
            joiningLine,
            style:  TextThemeFile.black11PoppinsRegular(context),
          ),
        ),
      ],
    );
  }
}
