import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomCreateTeamPlayerCreditCard extends StatelessWidget {
  final String playerCount;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String team1Name;
  final Color? teamNameFontColor;
  final String team2Name;
  final String team1SelectPlayerCount;
  final String team2SelectPlayerCount;
  final String creditCount;
  final Color? playersTitleFontColor;
  final Color? creditTitleFontColor;
  final double? teamCardHeightWidth;
  final String? from;

  const CustomCreateTeamPlayerCreditCard(
      {super.key,
      required this.playerCount,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.team1Name,
      required this.team2Name,
      required this.team1SelectPlayerCount,
      required this.team2SelectPlayerCount,
      required this.creditCount,
      this.playersTitleFontColor,
      this.creditTitleFontColor,
      this.teamNameFontColor,
      this.teamCardHeightWidth, this.from});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text( LocalizationService().getString('players',StringConstant.players),
                style: TextStyle(
                    color: playersTitleFontColor ?? white,
                    fontSize: ResponsiveUtil.textSize(context, 14),
                    fontFamily: StringConstant.kunnari,
                    fontWeight: FontWeight.w500),
              ),
              Text((initialTab==0 || initialTab==1)
                  ? '$playerCount/${StringConstant.cricketTeamMember}'
                  : (initialTab==2)
                  ? '$playerCount/${StringConstant.basketballTeamMember}'
                  :(initialTab==3)
                  ? '$playerCount/${StringConstant.baseballTeamMember}'
                  : (initialTab==4)?'$playerCount/${StringConstant.kabaddiTeamMember}':'0' ,
                  style: TextThemeFile.white14Poppins(context))
            ],
          ),
        ),
        Expanded(
          flex: 2,
            child: Row(
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            if(from=='sheet')...[
              Container(
                margin:const EdgeInsets.only(right: 8),
                padding:const EdgeInsets.fromLTRB(8, 1, 8, 1),
                    decoration: BoxDecoration(
                      color: black,
                      borderRadius: BorderRadius.circular(4)
                    ),
                child: Text(team1Name,style: TextThemeFile.white10Medium(context),),
              ),
              Text(
                team1SelectPlayerCount,
                style: TextThemeFile.white12MediumPoppins(context),
              ),
            ]else...[
              Container(
                  height: teamCardHeightWidth ?? 30,
                  width: teamCardHeightWidth ?? 30,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: white, borderRadius: BorderRadius.circular(5)),
                  child: CachedNetworkImage(
                      imageUrl: team1ImageUrl == ''
                          ? ImagePathConstant.teamDummyImage
                          : team1ImageUrl,fit: BoxFit.contain,
                      errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
              ),
              sbw(8),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    team1Name,
                    style: TextStyle(
                        color: teamNameFontColor ?? white,
                        fontSize: ResponsiveUtil.textSize(context, 12),
                        fontFamily: StringConstant.poppins),
                  ),
                  Text(
                    team1SelectPlayerCount,
                    style: TextThemeFile.white14Poppins(context),
                  ),
                ],
              ),
            ]
          ],
        )),
        (from=='sheet')? Text(' : ',style: TextThemeFile.white12MediumPoppins(context),):sbw(15),
        Expanded(
          flex: 2,
            child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            if(from=='sheet')...[
              Text(team2SelectPlayerCount,
                style: TextThemeFile.white12MediumPoppins(context),
              ),
              sbw(8),
              Container(
                margin:const EdgeInsets.only(right: 8),
                padding:const EdgeInsets.fromLTRB(8, 1, 8, 1),
                decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(4)
                ),
                child: Text(team2Name,style: TextThemeFile.black10MediumPoppins(context),),
              ),
            ]else ...[
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    team2Name,
                    style: TextStyle(
                        color: teamNameFontColor ?? white,
                        fontSize: ResponsiveUtil.textSize(context, 12),
                        fontFamily: StringConstant.poppins),
                  ),
                  Text(
                    team2SelectPlayerCount,
                    style: TextThemeFile.white14Poppins(context),
                  ),
                ],
              ),
              sbw(8),
              Container(
                  height: teamCardHeightWidth ?? 30,
                  width: teamCardHeightWidth ?? 30,
                  padding: const EdgeInsets.all(2),
                  decoration: BoxDecoration(
                      color: white, borderRadius: BorderRadius.circular(5)),
                  child: CachedNetworkImage(
                      imageUrl: team2ImageUrl == ''
                          ? ImagePathConstant.teamDummyImage
                          : team2ImageUrl,fit: BoxFit.contain,
                      errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
              ),
            ]
          ],
        )),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                softWrap: true,
                overflow: TextOverflow.ellipsis,
                LocalizationService().getString('creditLeft',StringConstant.creditLeft),
               // StringConstant.creditLeft,
                style: TextStyle(
                    color: creditTitleFontColor ?? white,
                    fontSize: ResponsiveUtil.textSize(context, 14),
                    fontWeight: FontWeight.w500,
                    fontFamily: StringConstant.kunnari),
              ),
              Text(
                creditCount,
                style: TextThemeFile.white14Poppins(context),
              )
            ],
          ),
        )
      ],
    );
  }
}
