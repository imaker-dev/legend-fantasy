import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';

class CustomTeamCaptainCard extends StatelessWidget {
  final Color roundBgColor;
  final Color roundBorderColor;
  final String captainTypeLetter;
  final Color captainTypeLetterColor;
  final String playerName;
  final Color playerNameCardBgColor;
  final String playerImageUrl;
  final Color playerNameFontColor;
  final double playerNameFontSize;
  final FontWeight playerNameFontWeight;
  final bool? captainCircleVisible;
  final double? playerCardHeight;
  final String playerPoints;
  final String credit;
  final VoidCallback? onTap;

  const CustomTeamCaptainCard(
      {super.key,
      required this.roundBgColor,
      required this.roundBorderColor,
      required this.captainTypeLetter,
      required this.playerName,
      required this.playerNameCardBgColor,
      required this.playerImageUrl,
      required this.playerNameFontColor,
      required this.playerNameFontSize,
      required this.playerNameFontWeight,
      required this.captainTypeLetterColor,
      this.captainCircleVisible,
      this.playerCardHeight,required this.playerPoints,  this.onTap, required this.credit});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        children: [
          Stack(
            children: [
                Positioned(
                  child: (captainCircleVisible ?? true)? Container(
                    height: 20, width: 20,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                        color: roundBgColor,
                        borderRadius: BorderRadius.circular(15),
                        border: Border.all(color: roundBorderColor, width: 0.67)),
                    child: Text(
                      captainTypeLetter,
                      style: TextStyle(
                          color: captainTypeLetterColor,
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          fontFamily: StringConstant.poppins),
                    ),
                  ):const SizedBox(height: 20, width: 20,),
                ),
              Container(
                margin:const EdgeInsets.only(left: 5,right: 5),
                child: Column(
                  children: [
                    SizedBox(
                      height: playerCardHeight ?? 60,
                      width: 60,
                      child: CachedNetworkImage(
                            imageUrl: playerImageUrl == ''
                                ? ImagePathConstant.networkImage2
                                : playerImageUrl,fit: BoxFit.contain,
                            errorWidget: (context, url, error) =>
                                Image.network(ImagePathConstant.teamDummyImage))
                    ),
                  ],
                ),
              )
            ],
          ),
          Container(
            alignment: Alignment.center,
            padding: const EdgeInsets.only(left: 6, right: 6,),
            decoration: BoxDecoration(
              color: playerNameCardBgColor,
            ),
            child: Text(
              playerName.length > 8
                  ? "${playerName.substring(0, 8)}.."
                  : playerName,
              style: TextStyle(
                  color: playerNameFontColor,
                  fontSize: playerNameFontSize,
                  fontWeight: playerNameFontWeight,
                  fontFamily: StringConstant.poppins),
            ),
          ),
          playerPoints.isNotEmpty?Container(
            margin:const EdgeInsets.only(top: 5),
            alignment: Alignment.center,
            child: Text(playerPoints,style: TextThemeFile.white10Medium(context),),
          ):credit.isNotEmpty?Container(
            margin:const EdgeInsets.only(top: 5),
            alignment: Alignment.center,
            child: Text(credit,style: TextThemeFile.white10Medium(context),),
          ):Container()
        ],
      ),
    );
  }
}
