import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_team_bottom_player_count_card.dart';
import 'package:fantasy_app/Custom/custom_team_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/main.dart';

class CustomSelectTeamCard extends StatelessWidget {
  final int index;
  final Function(String teamId) selectTeam;
  final int length;
  final TeamData teamData;
  final UpcomingMatchData upcomingMatchData;
  final String team1PlayerCount;
  final String team2PlayerCount;
  final int wkCount;
  final int arCount;
  final int bowlCount;
  final int batCount;
  final bool alreadyJoined;
  final String alreadyJoinedText;
  final bool isMultipleTeam;
  final bool checkBoxValue;
  final String radioValue;
  final List<String> selectTeamList;
  final int alreadyJoinedCount;
  final VoidCallback onTap;

    const CustomSelectTeamCard({
    super.key,
    required this.index,
    required this.selectTeam,
    required this.length,
    required this.teamData,
    required this.upcomingMatchData,
    required this.team1PlayerCount,
    required this.team2PlayerCount,
    required this.wkCount,
    required this.arCount,
    required this.bowlCount,
    required this.batCount,
    required this.alreadyJoined,
    required this.alreadyJoinedText,
    required this.isMultipleTeam,
    required this.radioValue,
    required this.checkBoxValue,
      required this.selectTeamList,
      required this.alreadyJoinedCount, required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(
              top: 8, bottom: 8, left: 16, right: 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              alreadyJoined? Container(
                margin:const EdgeInsets.only(left: 8),
                child: Text(alreadyJoinedText,
                  style: TextThemeFile.black16BoldPoppins(context),),):Container(),
              Row(
                children: [
                  Expanded(
                    child: InkWell(
                      onTap: (){
                        onTap();
                      },
                      child: Container(
                        decoration: BoxDecoration(color: white,
                          image:   DecorationImage(
                              image: AssetImage((initialTab==2)
                                  ? ImagePathConstant.basketballTeamCardBackgroundImage
                                  : (initialTab==4)
                                  ? ImagePathConstant.kabaddiTeamCardBackgroundImage: ImagePathConstant.teamCardBackgroundImage),
                              fit: BoxFit.fill),
                          borderRadius: BorderRadius.circular(8),
                          border: Border.all(color: white, width: 4),
                          boxShadow: <BoxShadow>[
                            BoxShadow(
                                color: arrowBackground.withOpacity(0.3),
                                blurRadius: 5,
                                spreadRadius: 7,
                                offset: const Offset(0, 3)),
                          ],
                        ),
                        child: Column(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                              decoration: BoxDecoration(
                                  color: transparent.withOpacity(0.3),
                                  borderRadius: const BorderRadius.only(
                                      topRight: Radius.circular(8),
                                      topLeft: Radius.circular(8)),
                                  border: Border(bottom: BorderSide(
                                          color: arrowBackground.withOpacity(0.5), width: 1))),
                              child: Row(
                                children: [
                                  Text(
                                    teamData.userTeamName??'',
                                    style: TextThemeFile.white14MediumPoppins(context),
                                  )
                                ],
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.fromLTRB(13, 10, 13, 10),
                              decoration: const BoxDecoration(
                                  borderRadius: BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                      bottomRight: Radius.circular(8)),
                                  gradient: LinearGradient(
                                    begin: Alignment.topCenter, end: Alignment.bottomCenter,
                                    colors: [transparent, black38,], stops: [0.8, 0.99999999],
                                  )),
                              child: Column(
                                children: [
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Column(
                                        mainAxisAlignment: MainAxisAlignment.center,
                                        crossAxisAlignment: CrossAxisAlignment.center,
                                        children: [
                                          Container(
                                            margin: const EdgeInsets.only(top: 8),
                                            padding: const EdgeInsets.fromLTRB(8, 0, 10, 0),
                                            decoration: BoxDecoration(
                                                borderRadius: BorderRadius.circular(9)),
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Column(mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                        upcomingMatchData.team1?.teamSName ?? '',
                                                        style: TextThemeFile.white12MediumPoppins(context)),
                                                    Text(team1PlayerCount.toString(),
                                                      style: TextThemeFile.white16BoldPoppins(context),
                                                    ),
                                                  ],
                                                ),
                                                sbw(16),
                                                Column(mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      upcomingMatchData.team2?.teamSName ?? '',
                                                      style: TextThemeFile.white12MediumPoppins(context),
                                                    ),
                                                    Text(team2PlayerCount.toString(),
                                                        style: TextThemeFile.white16BoldPoppins(context)),
                                                  ],
                                                )
                                              ],
                                            ),
                                          )
                                        ],
                                      ),
                                      Container(
                                        margin:const EdgeInsets.only(right: 6),
                                        child: Row(children: [
                                          CustomTeamCaptainCard(
                                              roundBgColor: blackBg,
                                              roundBorderColor: white,
                                              captainTypeLetter:(initialTab==2) ? StringConstant.pp :
                                              StringConstant.c,
                                              playerName: teamData.captain?.name ?? '',
                                              playerNameCardBgColor: blackBg,
                                              playerImageUrl:teamData.captain?.image ??
                                                  ImagePathConstant.networkImage2,
                                              playerNameFontColor: white,
                                              playerNameFontSize: ResponsiveUtil.textSize(context, 12),
                                              playerNameFontWeight: FontWeight.w500,
                                              captainTypeLetterColor: white,
                                              playerCardHeight: getHeight(50, context), playerPoints: '', onTap: () {  }, credit: '',),
                                          CustomTeamCaptainCard(
                                              roundBgColor: blackBg,
                                              roundBorderColor: white,
                                              captainTypeLetter:(initialTab==2) ? StringConstant.sp :
                                              StringConstant.vc,
                                              playerName: teamData.viceCaptain?.name ?? '',
                                              playerNameCardBgColor: white,
                                              playerImageUrl:teamData.viceCaptain?.image ??
                                                  ImagePathConstant.networkImage2,
                                              playerNameFontColor: blackBg,
                                              playerNameFontSize: ResponsiveUtil.textSize(context, 12),
                                              playerNameFontWeight: FontWeight.w500,
                                              captainTypeLetterColor: white,
                                              playerCardHeight: getHeight(50, context), playerPoints: '', onTap: () {  }, credit: '',),
                                        ]),
                                      ),
                                    ],
                                  ),
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(10, 0, 10, 8),
                                    decoration: const BoxDecoration(
                                      borderRadius: BorderRadius.only(
                                          bottomLeft: Radius.circular(8),
                                          bottomRight: Radius.circular(8)),
                                    ),
                                    child:
                                    CustomTeamBottomPlayerCountCard(
                                        wkCount: wkCount.toString(),
                                        batCount: batCount.toString(),
                                        arCount: arCount.toString(),
                                        bowlCount: bowlCount.toString(),
                                        rightPadding: 0),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  alreadyJoined
                      ? Container(padding: const EdgeInsets.all(16),margin: const EdgeInsets.all(8),)
                      : isMultipleTeam
                      ? Checkbox(
                      value: checkBoxValue,
                      activeColor: green,
                      onChanged: (onChanged) {
                        selectTeam(teamData.sId ?? '');
                      })
                      : Radio(
                     activeColor:  green,
                      value: teamData.sId ??'',
                      groupValue: radioValue,
                      onChanged: (onChanged) {
                        selectTeam(teamData.sId ?? '');
                      }),
                ],
              ),
            ],
          ),
        ),
        if((length == selectTeamList.length+alreadyJoinedCount && (!checkBoxValue ) && isMultipleTeam && !alreadyJoined)||false)
          Positioned(
            top: 0,bottom: 0,right: 0,left: 16,
            child: Container(
              decoration: BoxDecoration(color: white.withOpacity(0.3)),
            ),
          )
      ],
    );
  }
}
