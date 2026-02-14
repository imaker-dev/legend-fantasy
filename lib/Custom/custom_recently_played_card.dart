import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/main.dart';

class CustomRecentlyPlayedCard extends StatelessWidget {
  final String team1Name;
  final String team2Name;
  final String team2ImageUrl;
  final String team1ImageUrl;
  final String sportName;
  final String winningTagLine;
  final String date;
  final String createdTeamCount;
  final String highestPoint;
  final String highestPointTeamName;
  final String dreamTeamPoints;
  final String? userWinnerName;
  final TeamData? teamData;
  final UpcomingMatchData? upcomingMatchData;
  final VoidCallback? shareTap;

   const CustomRecentlyPlayedCard(
      {super.key,
      required this.team1Name,
      required this.team2Name,
      required this.team2ImageUrl,
      required this.team1ImageUrl,
      required this.sportName,
      required this.winningTagLine,
      required this.date,
      required this.createdTeamCount,
      required this.highestPoint,
      required this.highestPointTeamName,
      required this.dreamTeamPoints,
         this.teamData,
         this.userWinnerName,
         this.upcomingMatchData, this.shareTap});

  @override
  Widget build(BuildContext context) {
    List<Players> allPlayers =
        teamData?.players ?? [];
    List<Players> wkList = [];
    List<Players> allRounderList = [];
    List<Players> batsmanList = [];
    List<Players> bowlingList = [];
    int team1PlayerCount = 0;
    int team2PlayerCount = 0;
    double creditCount=100;

    for (var player in allPlayers) {
      double playerCredit=double.parse(player.credits.toString());
      if(sportName==StringConstant.footballSportId.toString()){
        switch (player.role) {
          case StringConstant.gkRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              team1PlayerCount++;
              creditCount=creditCount-playerCredit;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              team2PlayerCount++;
              creditCount=creditCount-playerCredit;
            }
            wkList.add(player);
            break;
          case StringConstant.midRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
            break;
          case StringConstant.forRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
            break;
          case StringConstant.defRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            bowlingList.add(player);
            break;
          default:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
        }
      }
      else if(sportName==StringConstant.basketballSportId.toString()){
        switch (player.role) {
          case StringConstant.guardRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              team1PlayerCount++;
              creditCount=creditCount-playerCredit;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              team2PlayerCount++;
              creditCount=creditCount-playerCredit;
            }
            wkList.add(player);
            break;
          case StringConstant.forRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
            break;
          case StringConstant.centerRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
            break;

          default:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
        }
      }
      else if(sportName==StringConstant.baseballSportId.toString()){
        switch (player.role) {
          case StringConstant.oFRole1:
          case StringConstant.oFRole2:
          case StringConstant.oFRole3:
          case StringConstant.oFRole4:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              team1PlayerCount++;
              creditCount=creditCount-playerCredit;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              team2PlayerCount++;
              creditCount=creditCount-playerCredit;
            }
            wkList.add(player);
            break;
          case StringConstant.pRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
            break;
          case StringConstant.iFRole1:
          case StringConstant.iFRole2:
          case StringConstant.iFRole3:
          case StringConstant.iFRole4:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
            break;
          case StringConstant.cRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            bowlingList.add(player);
            break;
          default:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
        }
      }
      else if(sportName==StringConstant.kabaddiSportId.toString()){
        switch (player.role) {
          case StringConstant.defenderRole1:
          case StringConstant.defenderRole2:
          case StringConstant.defenderRole3:
          case StringConstant.defenderRole4:
          case StringConstant.defenderRole5:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              team1PlayerCount++;
              creditCount=creditCount-playerCredit;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              team2PlayerCount++;
              creditCount=creditCount-playerCredit;
            }
            wkList.add(player);
            break;
          case StringConstant.allRounderRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
            break;
          case StringConstant.riderRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
            break;

          default:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
        }
      }
      else  {
        switch (player.role) {
          case StringConstant.wkRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              team1PlayerCount++;
              creditCount=creditCount-playerCredit;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              team2PlayerCount++;
              creditCount=creditCount-playerCredit;
            }
            wkList.add(player);
            break;
          case StringConstant.allRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
            break;
          case StringConstant.batRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            batsmanList.add(player);
            break;
          case StringConstant.bowlRole:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            bowlingList.add(player);
            break;
          default:
            if (player.teamId ==
                upcomingMatchData?.team1?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team1PlayerCount++;
            } else if (player.teamId ==
                upcomingMatchData?.team2?.teamId
                    .toString()) {
              creditCount=creditCount-playerCredit;
              team2PlayerCount++;
            }
            allRounderList.add(player);
        }
      }
    }
    return InkWell(
      overlayColor:WidgetStateColor.transparent,
      onTap:(){
        if(highestPointTeamName.isNotEmpty ){
          showModalBottomSheet(
            backgroundColor: transparent,
            context: context,
            isScrollControlled: true,
            useSafeArea: true,
            constraints: const BoxConstraints(
                maxWidth: double.infinity),
            builder: (BuildContext context) {
              return CreateTeamBottomSheet(
                team1SelectPlayerCount: team1PlayerCount.toString(),
                team2SelectPlayerCount: team2PlayerCount.toString(),
                creditCount: creditCount.toString(),
                contestId: '',
                playerList: teamData?.players ?? [],
                upcomingMatchModel: upcomingMatchData ??UpcomingMatchData(),
                userName:userWinnerName ?? userTeamName??"",
                wkList: wkList,
                batterList: batsmanList,
                bowlerList: bowlingList,
                allRoundList: allRounderList,
                captainId: teamData?.captain?.playerId ??'',
                viceCaptainId: teamData?.viceCaptain?.playerId ??'',
                showPoints:  true,
                teamId: teamData?.sId??'',
                backupPlayer: teamData?.backups??[],
                teamName:teamData?.userTeamName??'',
                totalPoints:teamData?.totalPoints.toString()??'0' ,
                editTap: (){},
                shareTap:  shareTap,
                //     (){
                //   shareTeam(teamData?.userTeamName??'', "${upcomingMatchData?.team1?.teamName ??''} VS  ${ upcomingMatchData?.team2?.teamName ??''}");
                // },
                sportTab: sportName=='2'
                    ? 1
                    : sportName=='3'
                    ? 2
                    : sportName=='4'
                    ? 3
                    : sportName=='5'
                    ? 4
                    : 0,
              );
            },
          );
        }
      },
      child: Container(
        margin:const EdgeInsets.only(right: 10),
        width: deviceWidth(context) * 0.9 ,
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: arrowBackground, width: 1)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SizedBox(
                          height: 25,
                          width: 25,
                          child: CachedNetworkImage(
                              imageUrl: team1ImageUrl == ''
                                  ? ImagePathConstant.teamDummyImage
                                  : team1ImageUrl,
                              placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                      ),
                      sbw(8),
                      Text(team1Name,
                        style: TextThemeFile.black14BoldPoppins(context),
                      ),
                      sbw(8),
                      Text(StringConstant.vs,
                        style: TextThemeFile.activeText14BoldPoppins(context),
                      ),
                      sbw(8),
                      SizedBox(
                          height: 25, width: 25,
                          child: CachedNetworkImage(
                              imageUrl: team2ImageUrl == ''
                                  ? ImagePathConstant.teamDummyImage
                                  : team2ImageUrl,
                              placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                      ),
                      sbw(8),
                      Text(team2Name,
                        style: TextThemeFile.black14BoldPoppins(context),
                      ),
                    ],
                  ),
                  Container(
                    padding:const EdgeInsets.fromLTRB(8, 4, 8, 4),
                    decoration: BoxDecoration(
                      color: sportBgColor,
                      borderRadius: BorderRadius.circular(40)
                    ),
                    child: Text(sportName=='2'?'FootBall':sportName=='3'? 'Basketball' :sportName=='4'? 'Baseball' :sportName=='5'? 'Kabaddi':'Cricket',style: TextThemeFile.activeText12Poppins(context),),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Container(
                      margin:const EdgeInsets.only(top: 8),
                      child: Text(winningTagLine,style: TextThemeFile.activeText12Poppins(context),),
                    ),
                  ),
                  Container(
                    margin:const EdgeInsets.only(top: 8),
                    child: Text(date,style: TextThemeFile.activeText12Poppins(context),),
                  )
                ],
              ),
            ),
            Container(
              margin:const EdgeInsets.only(top: 8),
              padding:const EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 8),
              decoration:const BoxDecoration(
                color: fieldBoxBg,
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                    Text(LocalizationService().getString('highestPoints',StringConstant.highestPoint),style: TextThemeFile.black12Poppins(context),),
                    Text(LocalizationService().getString('teamCreated',StringConstant.teamCreated),style: TextThemeFile.black12Poppins(context),)
                    ],
                  ),
                  sb(4),
                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(text: TextSpan(
                        children: [
                          TextSpan(
                            style: TextThemeFile.black16BoldPoppins(context),
                            text: highestPoint == 'null'?'': highestPoint,
                          ),const TextSpan(
                            text: ' ',
                          ),
                          if(highestPointTeamName.isNotEmpty )TextSpan(
                            text: '($highestPointTeamName)',
                            style: TextThemeFile.black10PoppinsRegular(context),
                          ) ,
                        ]
                      )),
                      Text(createdTeamCount,style: TextThemeFile.black16BoldPoppins(context),)
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

}
