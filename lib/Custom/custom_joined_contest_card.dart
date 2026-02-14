import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';

class CustomJoinedContestCard extends StatelessWidget {
  final String winningPercentage;
  final String upToCount;
  final String wonAmount;
  final bool isMatchLive;
  final VoidCallback onTap;
  final ContestData contestData;
  final List<TeamData> teamData;
  final UpcomingMatchData upcomingMatchData;
  final bool isFlexible;

  const CustomJoinedContestCard(
      {super.key,
      required this.winningPercentage,
      required this.upToCount,
      required this.wonAmount,
      required this.isMatchLive,
      required this.onTap,
      required this.contestData,
        required this.teamData, required this.upcomingMatchData, required this.isFlexible});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 16),
        alignment: Alignment.centerLeft,
        width: MediaQuery.of(context).size.width,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: arrowBackground, width: 1)),
        child: Column(
          children: [
            Container(
              width: deviceWidth(context),
              decoration: BoxDecoration(
                  border: Border(
                      bottom: BorderSide(color: arrowBackground, width: 1))),
              padding: const EdgeInsets.only(bottom: 10),
              margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
              child:(contestData.IsPrivateContest??false) ? Text(
                'Contest by ${contestData.privatecontestName}',
                style: TextThemeFile.black16MediumPoppins(context),
              ) :contestData.totalWinnigAmount==0
                  ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text( LocalizationService().getString('practiceContest',StringConstant.practiceContest),
                          style: TextThemeFile.black16MediumPoppins(context),
                        ),
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                              text: contestData.maxParticipants.toString(),
                              style: TextThemeFile.activeText12Poppins(context)),
                          const TextSpan(text: ' ',),
                          TextSpan(
                              text: LocalizationService().getString('spots',StringConstant.spots),
                              style: TextThemeFile.activeText12Poppins(context)),
                        ]))
                      ],
                    )
                  : Text(
                      '${StringConstant.rs}${contestData.isFlexible??false? contestData.flexTotalWinningAmount.toString():contestData.totalWinnigAmount.toString()}',
                      style: TextThemeFile.black16MediumPoppins(context),
                    ),
            ),
            contestData.totalWinnigAmount==0
                ? Container()
                : Container(
                    margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                    child: Row(
                      children: [
                        Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text( LocalizationService().getString('prizePool',StringConstant.prizePool),
                              style: TextThemeFile.activeText12Poppins(context),
                            ),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle.trim(),
                                  style: TextThemeFile.black14Regular(context)),
                              TextSpan(
                                  text: formatToIndianCurrency(contestData.isFlexible??false?contestData.flexTotalWinningAmount??0:contestData.totalWinnigAmount??0),
                                  style: TextThemeFile.black14RegularPoppins(context)),
                            ])),
                          ],
                        ),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Text(LocalizationService().getString('spots',StringConstant.spots),
                                style: TextThemeFile.activeText12Poppins(context),
                              ),
                              Text(contestData.maxParticipants.toString(),
                                  style: TextThemeFile.black14RegularPoppins(context))
                            ],
                          ),
                        ),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(LocalizationService().getString('entrySmall',StringConstant.entrySmall),
                              style: TextThemeFile.activeText12Poppins(context),
                            ),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle.trim(),
                                  style: TextThemeFile.black14Regular(context)),
                              TextSpan(
                                  text: formatToIndianCurrency(int.parse(contestData.entryFee??'0')),
                                  style: TextThemeFile.black14RegularPoppins(context))
                            ]))
                          ],
                        )
                      ],
                    ),
                  ),
            Container(
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),
              decoration: const BoxDecoration(
                color: fillColor,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      SvgPicture.asset(
                        isFlexible?ImagePathConstant.flexibleImage:ImagePathConstant.rightRoundedImage,
                        height: isFlexible?12:20,
                      ),
                      sbw(2),
                      RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text:isFlexible ? LocalizationService().getString('contestTypeFilter6', StringConstant.contestTypeFilter6) : LocalizationService().getString('contestTypeFilter5', StringConstant.contestTypeFilter5),
                                style: TextThemeFile.activeText12MediumKunnari(context)),
                          ])),
                      sbw(2),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events_outlined,
                        size: getIconSize(18, context),
                        color: blackBg,
                      ),
                      sbw(2),
                      Text(
                        winningPercentage + StringConstant.percentage,
                        style: TextThemeFile.activeText12MediumKunnari(context),
                      ),
                      sbw(2),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 20, width: 20,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: blackBg, width: 1)),
                        child: Text(int.parse(upToCount)> 1?
                          'M':'S',
                          style: TextThemeFile.black9SemiBoldPoppins(context),
                        ),
                      ),
                      sbw(3),
                      Text(int.parse(upToCount) == 1? LocalizationService().getString('single', StringConstant.single):LocalizationService().getString('upTo', StringConstant.upTo)+ upToCount,
                          style: TextThemeFile.activeText12MediumKunnari(
                              context)),
                      sbw(2),
                    ],
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        ImagePathConstant.medalImage,
                        height: getHeight(20, context),
                        colorFilter: const ColorFilter.mode(blackBg, BlendMode.srcIn),
                      ),
                      sbw(1),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: StringConstant.rupeesTitle.trim(),
                            style: TextThemeFile.activeText12(context)),
                        TextSpan(
                            text: formatToIndianCurrency(contestData.isFlexible??false?contestData.flexFirstWinningAmount??0 :contestData.firstWinningAmount??0),
                            style: TextThemeFile.activeText12MediumKunnari(context)),
                      ])),
                    ],
                  )
                ],
              ),
            ),
            Container(
              decoration: const BoxDecoration(color: joinedCardBg,
                  borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),bottomLeft: Radius.circular(8))),
              child: ListView.builder(
                  shrinkWrap: true,
                  physics:const NeverScrollableScrollPhysics(),
                  itemCount:teamData.length,
                  itemBuilder: (context,index){
                    List<Players> allPlayers =
                        teamData[index].players ?? [];
                    List<Players> wkList = [];
                    List<Players> allRounderList = [];
                    List<Players> batsmanList = [];
                    List<Players> bowlingList = [];
                    int team1PlayerCount = 0;
                    int team2PlayerCount = 0;
                    double creditCount=100;

                    for (var player in allPlayers) {
                      double playerCredit=double.parse(player.credits.toString());
                      if(initialTab==0){
                        switch (player.role) {
                          case StringConstant.wkRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              team1PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            } else if (player.teamId ==
                             upcomingMatchData.team2?.teamId
                                    .toString()) {
                              team2PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            }
                            wkList.add(player);
                            break;
                          case StringConstant.allRole:
                            if (player.teamId ==
                               upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                 upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                            break;
                          case StringConstant.batRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                             upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                            break;
                          case StringConstant.bowlRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                 upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            bowlingList.add(player);
                            break;
                          default:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                 upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                        }
                      }
                      else if(initialTab==1){
                        switch (player.role) {
                          case StringConstant.gkRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              team1PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              team2PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            }
                            wkList.add(player);
                            break;
                          case StringConstant.midRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                            break;
                          case StringConstant.forRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                            break;
                          case StringConstant.defRole:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                 upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            bowlingList.add(player);
                            break;
                          default:
                            if (player.teamId ==
                                 upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                 upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                        }
                      }
                      else if(initialTab==2){
                        switch (player.role) {
                          case StringConstant.guardRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              team1PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              team2PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            }
                            wkList.add(player);
                            break;
                          case StringConstant.forRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                            break;
                          case StringConstant.centerRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                            break;
                          default:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                        }
                      }
                      else  if(initialTab==3){
                        switch (player.role) {
                          case StringConstant.oFRole1:
                          case StringConstant.oFRole2:
                          case StringConstant.oFRole3:
                          case StringConstant.oFRole4:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              team1PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              team2PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            }
                            wkList.add(player);
                            break;
                          case StringConstant.pRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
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
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                            break;
                          case StringConstant.cRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            bowlingList.add(player);
                            break;
                          default:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                        }
                      }
                      else  if(initialTab==4){
                        switch (player.role) {
                          case StringConstant.defenderRole1:
                          case StringConstant.defenderRole2:
                          case StringConstant.defenderRole3:
                          case StringConstant.defenderRole4:
                          case StringConstant.defenderRole5:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              team1PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              team2PlayerCount++;
                              creditCount=creditCount-playerCredit;
                            }
                            wkList.add(player);
                            break;
                          case StringConstant.allRounderRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                            break;
                          case StringConstant.riderRole:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            batsmanList.add(player);
                            break;
                          default:
                            if (player.teamId ==
                                upcomingMatchData.team1?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team1PlayerCount++;
                            } else if (player.teamId ==
                                upcomingMatchData.team2?.teamId
                                    .toString()) {
                              creditCount=creditCount-playerCredit;
                              team2PlayerCount++;
                            }
                            allRounderList.add(player);
                        }
                      }
                    }
                return InkWell(
                  onTap: (){
                    showModalBottomSheet(
                      backgroundColor: transparent,
                      context: context,
                      isScrollControlled: true,
                      useSafeArea: true,
                      constraints: const BoxConstraints(
                          maxWidth: double.infinity),
                      builder: (BuildContext context) {
                        return CreateTeamBottomSheet(
                          team1SelectPlayerCount:
                          team1PlayerCount.toString(),
                          team2SelectPlayerCount:
                          team2PlayerCount.toString(),
                          creditCount: creditCount.toString(),
                          contestId: '',
                          playerList: teamData[index].players ?? [],
                          upcomingMatchModel:
                          upcomingMatchData  ,
                          userName: userTeamName ?? '',
                          wkList: wkList,
                          batterList: batsmanList,
                          bowlerList: bowlingList,
                          allRoundList: allRounderList,
                          captainId: teamData[index].captain?.playerId ?? '',
                          viceCaptainId: teamData[index].viceCaptain?.playerId ?? '',
                          showPoints: true,
                          teamId: teamData[index].sId ?? '',
                          backupPlayer: teamData[index].backups ?? [],
                          teamName: teamData[index].userTeamName ?? '',
                          totalPoints: teamData[index].totalPoints.toString(),
                          shareTap: (){
                            shareTeam(userTeamName?.toUpperCase() ??'',
                                "${upcomingMatchData.team1?.teamName??''} VS  ${upcomingMatchData.team2?.teamName??'' }",teamData[index].sId ?? '');
                          },
                          editTap: () {}, sportTab: initialTab,
                        );
                      },
                    );
                  },
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                        child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Text(userName??'',
                              style: TextThemeFile.black14MediumPoppins(context),
                            ),
                            Container(
                              padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                              decoration: BoxDecoration(color: fieldBoxBg,
                                  borderRadius: BorderRadius.circular(4)),
                              child: Text(teamData[index].userTeamName??'',
                                  style: TextThemeFile.activeText14Poppins(context)),
                            ),
                            Text(
                              teamData[index].totalPoints.toString(),
                              style: TextThemeFile.activeText14MediumPoppins(context),
                            ),
                            Text(
                              StringConstant.has + teamData[index].rank.toString(),
                              style: TextThemeFile.black14MediumPoppins(context),
                            )
                          ],
                        ),
                      ),
                      sb(4),
                      ((isMatchLive&& (teamData[index].rank.toString() == '1' ||  double.parse(teamData[index].prize.toString()) > 0))
                          ? Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: Text(
                          LocalizationService().getString('youAreInWinning', StringConstant.youAreInWinning),
                          style: TextThemeFile.green10Poppins(context),
                        ),
                      )
                          : ((double.parse(teamData[index].prize.toString()) == 0 && teamData[index].rank.toString() == '1') ||
                          double.parse(teamData[index].prize.toString()) > 0)
                          ? Padding(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        child: RichText(
                            text: TextSpan(children: [
                              TextSpan(
                                  text: LocalizationService().getString('youWon', StringConstant.youWon),
                                  style: TextThemeFile.green12Poppins(context)),
                              if (double.parse(teamData[index].prize.toString()) > 0) ...[
                                TextSpan(
                                    text: StringConstant.rupeesTitle,
                                    style: TextThemeFile.textGreen12(context)),
                                TextSpan(
                                    text: teamData[index].prize.toString(),
                                    style: TextThemeFile.green12Poppins(context)),
                              ]
                            ])),
                      )
                          : Container()),

                      //
                      // ((isMatchLive && double.parse(teamData[index].prize.toString())>0) || (isMatchLive && teamData[index].prize.toString() == '0' && teamData[index].rank.toString()=="1"&&contestData.totalWinnigAmount==0))
                      //     ? Padding(
                      //   padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      //       child: Text(LocalizationService().getString('youAreInWinning',StringConstant.youAreInWinning),style:TextThemeFile.green10Poppins(context)),
                      //     )
                      //     : ((double.parse(teamData[index].prize.toString())==0 && teamData[index].rank.toString()=='1') || double.parse(teamData[index].prize.toString())>0)
                      //     ? Padding(
                      //   padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                      //       child: RichText(
                      //       text: TextSpan(children: [
                      //         TextSpan(
                      //             text: LocalizationService().getString('youWon', StringConstant.youWon),
                      //             style: TextThemeFile.green12Poppins(context)),
                      //         if(double.parse(teamData[index].prize.toString())>0)...[
                      //           TextSpan(
                      //               text: StringConstant.rupeesTitle,
                      //               style: TextThemeFile.textGreen12(context)),
                      //           TextSpan(
                      //               text: teamData[index].prize.toString(),
                      //               style: TextThemeFile.green12Poppins(context)),
                      //         ]
                      //       ])),
                      //     ):Container(),
                      if(teamData.length>1 && teamData.length != index+1)Container(width:deviceWidth(context),height:1,
                        decoration:const BoxDecoration(color: white),)
                    ],
                  ),
                );
              })
            )
          ],
        ),
      ),
    );
  }
  void shareTeam(String teamName, String matchDetails,String teamId) {
    String message = '''
${LocalizationService().getString('teamPerformanceTitle', StringConstant.teamPerformanceTitle)}

${LocalizationService().getString('teamName',  StringConstant.teamName)} $teamName  
${LocalizationService().getString('matchDetails',StringConstant.matchDetails )} $matchDetails  

${LocalizationService().getString('teamPlayers', StringConstant.teamPlayers)} ${ApiConstant.teamShareDeepLink+teamId}

${LocalizationService().getString('downloadApp', StringConstant.downloadApp)} ${StringConstant.playStoreLink}  
${LocalizationService().getString('useReferralCode', StringConstant.useReferralCode)}
''';

    Share.share(message, subject: LocalizationService().getString('myTeamPerformanceSubject',StringConstant.myTeamPerformanceSubject ));
  }

}
