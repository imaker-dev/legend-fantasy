import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_team_bottom_player_count_card.dart';
import 'package:fantasy_app/Custom/custom_team_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomMyJoinedTeamCard extends StatelessWidget {
  final String userName;
  final String team1Name;
  final String team2Name;
  final String contestId;
  final String points;
  final String wkCount;
  final String batCount;
  final String arCount;
  final String bowlCount;
  final String captainName;
  final String captainImageURL;
  final String viceCaptainName;
  final String viceCaptainImageUrl;
  final VoidCallback shareClick;
  final VoidCallback editClick;
  final bool editVisible;
  final String team1Count;
  final String team2Count;
  final String teamId;
  final String captainId;
  final String viceCaptainId;
  final VoidCallback? onTap;
  final VoidCallback backupTap;

  const CustomMyJoinedTeamCard(
      {super.key,
      required this.userName,
      required this.team1Name,
      required this.team2Name,
      required this.contestId,
      required this.points,
      required this.wkCount,
      required this.batCount,
      required this.arCount,
      required this.bowlCount,
      required this.captainName,
      required this.captainImageURL,
      required this.viceCaptainName,
      required this.viceCaptainImageUrl,
      required this.shareClick,
      required this.editClick,
      required this.editVisible,
        required this.team1Count,
        required this.team2Count,
        required this.teamId,
        required this.captainId,
        required this.viceCaptainId,
         this.onTap, required this.backupTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      decoration: BoxDecoration(
        image:   DecorationImage(
            image: AssetImage((initialTab==2)
                ? ImagePathConstant.basketballTeamCardBackgroundImage
                : (initialTab==4) ? ImagePathConstant.kabaddiTeamCardBackgroundImage : ImagePathConstant.teamCardBackgroundImage),
            fit: BoxFit.fill),
        border: Border.all(color: white, width: 4),
        borderRadius: BorderRadius.circular(8),
        boxShadow: const <BoxShadow>[
          BoxShadow(
              color: myMatchCardBg,
              blurRadius: 2.0,
              spreadRadius: 0,
              offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
            decoration: BoxDecoration(
                borderRadius: const BorderRadius.only(
                    topLeft: Radius.circular(8), topRight: Radius.circular(8)),
                color: blackBg.withOpacity(0.3)),
            child: Row(
              children: [
                Expanded(
                    child: Text(
                  '$userName ',
                  style: TextThemeFile.white14Poppins(context),
                )),
                if (editVisible) ...[
                  InkWell(
                    onTap: editClick,
                    child: const Icon(
                      Icons.edit_outlined,
                      color: white,
                    ),
                  ),
                  sbw(16),
                  if(initialTab==0 || initialTab == 1 || initialTab==3)InkWell(
                    onTap: backupTap,
                    child: Container(
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: white,width: 2)
                      ),
                      child: const Icon(
                        Icons.import_export_outlined,
                        color: white,size: 20,
                      ),
                    ),
                  ),
                ],
                sbw(16),
                InkWell(
                  onTap: shareClick,
                  child: SvgPicture.asset(
                    ImagePathConstant.shareIcon,
                  )
                )
              ],
            ),
          ),
          divider(),
          Container(
            margin: const EdgeInsets.fromLTRB(16, 11, 16, 16),
            padding: const EdgeInsets.fromLTRB(12.5, 0, 0, 8),
            decoration: const BoxDecoration(
              borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(9),
                  bottomRight: Radius.circular(9)),
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  transparent,
                  black38,
                ],
                stops: [0.7, 0.99999999],
              ),
            ),
            child: InkWell(
              onTap: onTap,
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      (!editVisible)
                          ? Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text( LocalizationService().getString('pts',StringConstant.points),
                                  style: TextThemeFile.white12BoldPoppins(context),
                                ),
                                Text(
                                  points,
                                  style: TextThemeFile.white24Bold(context),
                                )
                              ],
                            )
                          : Container(
                              margin: const EdgeInsets.only(top: 8),
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(9)),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(team1Name,
                                          style: TextThemeFile.white12MediumPoppins(context)),
                                      Text(team1Count,
                                        style: TextThemeFile.white16BoldPoppins(context),
                                      ),
                                    ],
                                  ),
                                  sbw(16),
                                  Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Text(team2Name,
                                        style: TextThemeFile.white12MediumPoppins(context),
                                      ),
                                      Text(team2Count,
                                          style: TextThemeFile.white16BoldPoppins(context)),
                                    ],
                                  )
                                ],
                              ),
                            ),
                      Container(
                        margin:const EdgeInsets.only(right: 6),
                        child: Row(
                          children: [
                            CustomTeamCaptainCard(
                              roundBgColor: blackBg,
                              roundBorderColor: white,
                              captainTypeLetter: (initialTab == 2)? StringConstant.pp :StringConstant.c,
                              playerName: captainName,
                              playerNameCardBgColor: blackBg,
                              playerImageUrl: captainImageURL == ''
                                  ? ImagePathConstant.networkImage2
                                  : captainImageURL,
                              playerNameFontColor: white,
                              playerNameFontSize: 12,
                              playerNameFontWeight: FontWeight.w500,
                              captainTypeLetterColor: white,
                              playerCardHeight: 50,
                              playerPoints: '',
                              credit: '',
                            ),
                            sbw(10),
                            CustomTeamCaptainCard(
                              roundBgColor: white,
                              roundBorderColor: blackBg,
                              captainTypeLetter:(initialTab == 2)? StringConstant.sp : StringConstant.vc,
                              playerName: viceCaptainName,
                              playerNameCardBgColor: white,
                              playerImageUrl: viceCaptainImageUrl == ''
                                  ? ImagePathConstant.networkImage2
                                  : viceCaptainImageUrl,
                              playerNameFontColor: blackBg,
                              playerNameFontSize: 12,
                              playerNameFontWeight: FontWeight.w500,
                              captainTypeLetterColor: black,
                              playerCardHeight: 50,
                              playerPoints: '',  credit: '',
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                  CustomTeamBottomPlayerCountCard(
                    wkCount: wkCount,
                    batCount: batCount,
                    arCount: arCount,
                    bowlCount: bowlCount,
                  )
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
