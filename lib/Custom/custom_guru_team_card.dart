import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_team_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/guru_team_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/main.dart';

class CustomGuruTeamCard extends StatelessWidget {
  final GuruTeamData guruTeamData;
  final UpcomingMatchData upcomingMatchData;

  const CustomGuruTeamCard(
      {super.key, required this.guruTeamData, required this.upcomingMatchData});

  @override
  Widget build(BuildContext context) {
    int teamLength = guruTeamData.teams?.length ?? 0;
    return Column(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          padding: const EdgeInsets.only(left: 8, right: 8, top: 8),
          decoration: BoxDecoration(
              color: white,
              border: Border.all(color: arrowBackground, width: 1),
              boxShadow: [
                BoxShadow(
                    color: transparent.withOpacity(0.15),
                    blurRadius: 6.0,
                    offset: const Offset(0, 2)),
              ]),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    height: 50,
                    width: 50,
                    decoration: BoxDecoration(
                        color: white,
                        shape: BoxShape.circle,
                        border: Border.all(color: myMatchCardBg, width: 2)),
                    child: CircleAvatar(
                      radius: 25,
                      backgroundImage: NetworkImage(
                        guruTeamData.profilePhoto ??
                            ImagePathConstant.networkImage2,
                      ),
                    ),
                  ),
                  sbw(3),
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Text(guruTeamData.name ?? '',
                                style: TextThemeFile.black14SemiBoldPoppins(
                                    context)),
                            sbw(5),
                            SizedBox(
                                height: getHeight(20, context),
                                width: getWidth(20, context),
                                child: Image.asset(
                                  ImagePathConstant.userVerifiedImage,
                                  fit: BoxFit.contain,
                                ))
                          ],
                        ),
                        sb(6),
                      ],
                    ),
                  ),
                  if (guruTeamData.guruPoints != '0')
                    Row(
                      children: [
                        SizedBox(
                            height: 20,
                            width: 20,
                            child: Image.asset(
                              ImagePathConstant.guruGoldMedalImage,
                              fit: BoxFit.contain,
                            )),
                        sbw(5),
                        Text(guruTeamData.guruPoints.toString(),
                            style: TextThemeFile.black16BoldPoppins(context))
                      ],
                    )
                ],
              ),
              sb(8),
              teamLength == 1
                  ? Builder(builder: (context) {
                      List<Players> allPlayers =
                          guruTeamData.teams?.first.players ?? [];
                      List<Players> wkList = [];
                      List<Players> allRounderList = [];
                      List<Players> batsmanList = [];
                      List<Players> bowlingList = [];
                      int team1PlayerCount = 0;
                      int team2PlayerCount = 0;
                      double creditCount = 100;
                      for (var player in allPlayers) {
                        double playerCredit =
                            double.parse(player.credits.toString());
                        if (initialTab == 0) {
                          switch (player.role) {
                            case StringConstant.wkRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                team1PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                team2PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              }
                              wkList.add(player);
                              break;
                            case StringConstant.allRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                              break;
                            case StringConstant.batRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                              break;
                            case StringConstant.bowlRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              bowlingList.add(player);
                              break;
                            default:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                          }
                        } else if (initialTab == 1) {
                          switch (player.role) {
                            case StringConstant.gkRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                team1PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                team2PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              }
                              wkList.add(player);
                              break;
                            case StringConstant.midRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                              break;
                            case StringConstant.forRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                              break;
                            case StringConstant.defRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              bowlingList.add(player);
                              break;
                            default:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                          }
                        } else if (initialTab == 2) {
                          switch (player.role) {
                            case StringConstant.guardRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                team1PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                team2PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              }
                              wkList.add(player);
                              break;
                            case StringConstant.forRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                              break;
                            case StringConstant.centerRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                              break;
                            default:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                          }
                        } else if (initialTab == 3) {
                          switch (player.role) {
                            case StringConstant.oFRole1:
                            case StringConstant.oFRole2:
                            case StringConstant.oFRole3:
                            case StringConstant.oFRole4:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                team1PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                team2PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              }
                              wkList.add(player);
                              break;
                            case StringConstant.pRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                              break;

                            case StringConstant.iFRole1:
                            case StringConstant.iFRole2:
                            case StringConstant.iFRole3:
                            case StringConstant.iFRole4:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                              break;
                            case StringConstant.cRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              bowlingList.add(player);
                              break;
                            default:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                          }
                        } else if (initialTab == 4) {
                          switch (player.role) {
                            case StringConstant.defenderRole1:
                            case StringConstant.defenderRole2:
                            case StringConstant.defenderRole3:
                            case StringConstant.defenderRole4:
                            case StringConstant.defenderRole5:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                team1PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                team2PlayerCount++;
                                creditCount = creditCount - playerCredit;
                              }
                              wkList.add(player);
                              break;
                            case StringConstant.allRounderRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                              break;
                            case StringConstant.riderRole:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              batsmanList.add(player);
                              break;
                            default:
                              if (player.teamId ==
                                  upcomingMatchData.team1?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team1PlayerCount++;
                              } else if (player.teamId ==
                                  upcomingMatchData.team2?.teamId.toString()) {
                                creditCount = creditCount - playerCredit;
                                team2PlayerCount++;
                              }
                              allRounderList.add(player);
                          }
                        }
                      }
                      return InkWell(
                        onTap: () {
                          showModalBottomSheet(
                            backgroundColor: transparent,
                            context: context,
                            isScrollControlled: true,
                            useSafeArea: true,
                            constraints:
                                const BoxConstraints(maxWidth: double.infinity),
                            builder: (BuildContext context) {
                              return CreateTeamBottomSheet(
                                team1SelectPlayerCount:
                                    team1PlayerCount.toString(),
                                team2SelectPlayerCount:
                                    team2PlayerCount.toString(),
                                creditCount: creditCount.toString(),
                                contestId: '',
                                playerList:
                                    guruTeamData.teams?.first.players ?? [],
                                upcomingMatchModel: upcomingMatchData,
                                userName: guruTeamData.name ?? '',
                                wkList: wkList,
                                batterList: batsmanList,
                                bowlerList: bowlingList,
                                allRoundList: allRounderList,
                                captainId: guruTeamData
                                        .teams?.first.captain?.playerId ??
                                    '',
                                viceCaptainId: guruTeamData
                                        .teams?.first.viceCaptain?.playerId ??
                                    '',
                                showPoints: false,
                                teamId: '',
                                backupPlayer:
                                    guruTeamData.teams?.first.backups ?? [],
                                teamName:
                                    guruTeamData.teams?.first.userTeamName ??
                                        '',
                                totalPoints: '0',
                                guruPoints: guruTeamData.guruPoints,
                                editTap: () {
                                  pop(context);
                                },
                                sportTab: initialTab,
                              );
                            },
                          );
                        },
                        child: Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          width: deviceWidth(context),
                          decoration: BoxDecoration(
                              border:
                                  Border.all(color: arrowBackground, width: 1),
                              borderRadius: BorderRadius.circular(8)),
                          child: Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.only(
                                    top: 8, bottom: 8, left: 16, right: 16),
                                decoration: BoxDecoration(
                                    borderRadius: const BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8)),
                                    image: DecorationImage(
                                        image: AssetImage(
                                          (initialTab == 2)
                                              ? ImagePathConstant
                                                  .basketballTeamCardBackgroundImage
                                              : (initialTab == 4)
                                                  ? ImagePathConstant
                                                      .kabaddiTeamCardBackgroundImage
                                                  : ImagePathConstant
                                                      .teamCardBackgroundImage,
                                        ),
                                        fit: BoxFit.fill)),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.center,
                                            crossAxisAlignment:
                                                CrossAxisAlignment.center,
                                            children: [
                                              CustomTeamCaptainCard(
                                                roundBgColor: blackBg,
                                                roundBorderColor: white,
                                                captainTypeLetter:
                                                    (initialTab == 2)
                                                        ? StringConstant.pp
                                                        : StringConstant.c,
                                                playerName: guruTeamData
                                                        .teams
                                                        ?.first
                                                        .captain
                                                        ?.nickName ??
                                                    '',
                                                playerNameCardBgColor: blackBg,
                                                playerImageUrl:
                                                    ImagePathConstant
                                                        .networkImage2,
                                                playerNameFontColor: white,
                                                playerNameFontSize:
                                                    ResponsiveUtil.textSize(
                                                        context, 12),
                                                playerNameFontWeight:
                                                    FontWeight.w500,
                                                captainTypeLetterColor: white,
                                                playerCardHeight: 35,
                                                playerPoints: '',
                                                //   onTap: () {
                                                //   showModalBottomSheet(
                                                //     backgroundColor: transparent,
                                                //     context: context,
                                                //     isScrollControlled: true,
                                                //     useSafeArea: true,
                                                //     constraints: const BoxConstraints(
                                                //         maxWidth: double.infinity),
                                                //     builder: (BuildContext context) {
                                                //       return CreateTeamBottomSheet(
                                                //         team1SelectPlayerCount: team1PlayerCount.toString(),
                                                //         team2SelectPlayerCount: team2PlayerCount.toString(),
                                                //         creditCount: creditCount.toString(),
                                                //         contestId: '',
                                                //         playerList: guruTeamData.teams?.first.players ?? [],
                                                //         upcomingMatchModel:upcomingMatchData,
                                                //         userName: guruTeamData.name ?? '',
                                                //         wkList: wkList,
                                                //         batterList: batsmanList,
                                                //         bowlerList: bowlingList,
                                                //         allRoundList: allRounderList, captainId: guruTeamData.teams?.first.captain?.playerId ??'',
                                                //         viceCaptainId: guruTeamData.teams?.first.viceCaptain?.playerId ??'',
                                                //         showPoints:  false,
                                                //         teamId: '',
                                                //         backupPlayer: guruTeamData.teams?.first.backups??[],
                                                //         teamName:guruTeamData.teams?.first.userTeamName??'',
                                                //         totalPoints:'0' ,
                                                //         editTap: (){
                                                //           pop(context);
                                                //         }, sportTab: initialTab,
                                                //       );
                                                //     },
                                                //   );
                                                // },
                                                credit: '',
                                              ),
                                              sbw(10),
                                              CustomTeamCaptainCard(
                                                roundBgColor: blackBg,
                                                roundBorderColor: white,
                                                captainTypeLetter:
                                                    (initialTab == 2)
                                                        ? StringConstant.sp
                                                        : StringConstant.vc,
                                                playerName: guruTeamData
                                                        .teams
                                                        ?.first
                                                        .viceCaptain
                                                        ?.nickName ??
                                                    '',
                                                playerNameCardBgColor: white,
                                                playerImageUrl:
                                                    ImagePathConstant
                                                        .networkImage2,
                                                playerNameFontColor: blackBg,
                                                playerNameFontSize:
                                                    ResponsiveUtil.textSize(
                                                        context, 12),
                                                playerNameFontWeight:
                                                    FontWeight.w500,
                                                captainTypeLetterColor: white,
                                                playerCardHeight: 35,
                                                playerPoints: '',
                                                //   onTap: () {
                                                //   showModalBottomSheet(
                                                //     backgroundColor: transparent,
                                                //     context: context,
                                                //     isScrollControlled: true,
                                                //     useSafeArea: true,
                                                //     constraints: const BoxConstraints(
                                                //         maxWidth: double.infinity),
                                                //     builder: (BuildContext context) {
                                                //       return CreateTeamBottomSheet(
                                                //         team1SelectPlayerCount: team1PlayerCount.toString(),
                                                //         team2SelectPlayerCount: team2PlayerCount.toString(),
                                                //         creditCount: creditCount.toString(),
                                                //         contestId: '',
                                                //         playerList: guruTeamData.teams?.first.players ?? [],
                                                //         upcomingMatchModel:upcomingMatchData,
                                                //         userName: guruTeamData.name ?? '',
                                                //         wkList: wkList,
                                                //         batterList: batsmanList,
                                                //         bowlerList: bowlingList,
                                                //         allRoundList: allRounderList, captainId: guruTeamData.teams?.first.captain?.playerId ??'',
                                                //         viceCaptainId: guruTeamData.teams?.first.viceCaptain?.playerId ??'',
                                                //         showPoints:  false,
                                                //         teamId: '',
                                                //         backupPlayer: guruTeamData.teams?.first.backups??[],
                                                //         teamName:guruTeamData.teams?.first.userTeamName??'',
                                                //         totalPoints:'0' ,
                                                //         editTap: (){
                                                //           pop(context);
                                                //         }, sportTab: initialTab,
                                                //       );
                                                //     },
                                                //   );
                                                // },
                                                credit: '',
                                              ),
                                            ]),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.center,
                                          children: [
                                            Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment
                                                      .spaceBetween,
                                              children: [
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                        '${upcomingMatchData.team1?.teamSName}',
                                                        style: TextThemeFile
                                                            .white10PoppinsRegular(
                                                                context)),
                                                    Text(
                                                      team1PlayerCount
                                                          .toString(),
                                                      style: TextThemeFile
                                                          .white16BoldPoppins(
                                                              context),
                                                    ),
                                                  ],
                                                ),
                                                sbw(16),
                                                Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment.center,
                                                  children: [
                                                    Text(
                                                      '${upcomingMatchData.team2?.teamSName}',
                                                      style: TextThemeFile
                                                          .white10PoppinsRegular(
                                                              context),
                                                    ),
                                                    Text(
                                                        team2PlayerCount
                                                            .toString(),
                                                        style: TextThemeFile
                                                            .white16BoldPoppins(
                                                                context)),
                                                  ],
                                                )
                                              ],
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.fromLTRB(0, 4, 16, 8),
                                decoration: const BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(8),
                                        bottomLeft: Radius.circular(8))),
                                child: Column(
                                  children: [
                                    Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            if (guruTeamData.teams?.first
                                                    .guruSelectCount !=
                                                '0')
                                              Container(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          16, 3, 0, 3),
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  decoration:
                                                      const BoxDecoration(
                                                    gradient: LinearGradient(
                                                        begin: Alignment
                                                            .centerRight,
                                                        end: Alignment.topLeft,
                                                        colors: [
                                                          white,
                                                          greenGradient1Color
                                                        ],
                                                        stops: [
                                                          0.6,
                                                          1
                                                        ]),
                                                  ),
                                                  child: RichText(
                                                      text: TextSpan(children: [
                                                    TextSpan(
                                                      text: guruTeamData
                                                          .teams
                                                          ?.first
                                                          .guruSelectCount
                                                          .toString(),
                                                      style: TextThemeFile
                                                          .black12SemiBoldPoppins(
                                                              context),
                                                    ),
                                                    const TextSpan(
                                                      text: ' ',
                                                    ),
                                                    TextSpan(
                                                      text: StringConstant
                                                          .timePick,
                                                      style: TextThemeFile
                                                          .black12Poppins(
                                                              context),
                                                    )
                                                  ]))),
                                          ],
                                        ),
                                        CustomButton(
                                          title: LocalizationService()
                                              .getString('pickTeam',
                                                  StringConstant.pickTeam)
                                              .toUpperCase(),
                                          onPress: () {
                                            callNextScreen(context,
                                                AppRoute.createTeamTabPage,
                                                argument: {
                                                  'matchId':
                                                      upcomingMatchData.matchId,
                                                  'contestId': '',
                                                  'teamId': '',
                                                  'amount': 0,
                                                  'upcomingmatchModel':
                                                      upcomingMatchData,
                                                  'mode': 'add',
                                                  'guruTeamId': guruTeamData
                                                      .teams?.first.sId,
                                                  'teamData':
                                                      guruTeamData.teams?.first
                                                });
                                          },
                                          padding: const EdgeInsets.fromLTRB(
                                              16, 5, 16, 5),
                                          margin: EdgeInsets.zero,
                                          bgColor: mainColor,
                                          borderRadius: 12,
                                          textStyle:
                                              TextThemeFile.white12BoldPoppins(
                                                  context),
                                        )
                                      ],
                                    ),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
                      );
                    })
                  : SingleChildScrollView(
                      padding: const EdgeInsets.only(bottom: 12),
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(guruTeamData.teams?.length ?? 0,
                            (index) {
                          List<Players> allPlayers =
                              guruTeamData.teams?[index].players ?? [];
                          List<Players> wkList = [];
                          List<Players> allRounderList = [];
                          List<Players> batsmanList = [];
                          List<Players> bowlingList = [];
                          int team1PlayerCount = 0;
                          int team2PlayerCount = 0;
                          double creditCount = 100;
                          for (var player in allPlayers) {
                            double playerCredit =
                                double.parse(player.credits.toString());
                            if (initialTab == 0) {
                              switch (player.role) {
                                case StringConstant.wkRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    team1PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    team2PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  }
                                  wkList.add(player);
                                  break;
                                case StringConstant.allRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                                  break;
                                case StringConstant.batRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                                  break;
                                case StringConstant.bowlRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  bowlingList.add(player);
                                  break;
                                default:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                              }
                            } else if (initialTab == 1) {
                              switch (player.role) {
                                case StringConstant.gkRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    team1PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    team2PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  }
                                  wkList.add(player);
                                  break;
                                case StringConstant.midRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                                  break;
                                case StringConstant.forRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                                  break;
                                case StringConstant.defRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  bowlingList.add(player);
                                  break;
                                default:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                              }
                            } else if (initialTab == 2) {
                              switch (player.role) {
                                case StringConstant.guardRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    team1PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    team2PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  }
                                  wkList.add(player);
                                  break;
                                case StringConstant.forRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                                  break;
                                case StringConstant.centerRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                                  break;
                                default:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                              }
                            } else if (initialTab == 3) {
                              switch (player.role) {
                                case StringConstant.oFRole1:
                                case StringConstant.oFRole2:
                                case StringConstant.oFRole3:
                                case StringConstant.oFRole4:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    team1PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    team2PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  }
                                  wkList.add(player);
                                  break;
                                case StringConstant.pRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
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
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                                  break;
                                case StringConstant.cRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  bowlingList.add(player);
                                  break;
                                default:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                              }
                            } else if (initialTab == 4) {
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
                                    creditCount = creditCount - playerCredit;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    team2PlayerCount++;
                                    creditCount = creditCount - playerCredit;
                                  }
                                  wkList.add(player);
                                  break;
                                case StringConstant.allRounderRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                                  break;
                                case StringConstant.riderRole:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  batsmanList.add(player);
                                  break;
                                default:
                                  if (player.teamId ==
                                      upcomingMatchData.team1?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team1PlayerCount++;
                                  } else if (player.teamId ==
                                      upcomingMatchData.team2?.teamId
                                          .toString()) {
                                    creditCount = creditCount - playerCredit;
                                    team2PlayerCount++;
                                  }
                                  allRounderList.add(player);
                              }
                            }
                          }
                          return Container(
                            margin: const EdgeInsets.only(right: 12),
                            width: deviceWidth(context) * 0.8,
                            decoration: BoxDecoration(boxShadow: [
                              BoxShadow(
                                  color: transparent.withOpacity(0.15),
                                  blurRadius: 6.0,
                                  offset: const Offset(0, 2)),
                            ]),
                            child: InkWell(
                              onTap: () {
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
                                      playerList:
                                          guruTeamData.teams?[index].players ??
                                              [],
                                      upcomingMatchModel: upcomingMatchData,
                                      userName: guruTeamData.name ?? '',
                                      wkList: wkList,
                                      batterList: batsmanList,
                                      bowlerList: bowlingList,
                                      allRoundList: allRounderList,
                                      captainId: guruTeamData.teams?[index]
                                              .captain?.playerId ??
                                          '',
                                      viceCaptainId: guruTeamData.teams?[index]
                                              .viceCaptain?.playerId ??
                                          '',
                                      showPoints: false,
                                      teamId: '',
                                      backupPlayer:
                                          guruTeamData.teams?[index].backups ??
                                              [],
                                      teamName: guruTeamData
                                              .teams?[index].userTeamName ??
                                          '',
                                      totalPoints: '0',
                                      guruPoints: guruTeamData.guruPoints,
                                      editTap: () {
                                        pop(context);
                                      },
                                      sportTab: initialTab,
                                    );
                                  },
                                );
                              },
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.only(
                                        top: 8, bottom: 8, left: 16, right: 16),
                                    decoration: BoxDecoration(
                                        borderRadius: const BorderRadius.only(
                                            topLeft: Radius.circular(8),
                                            topRight: Radius.circular(8)),
                                        image: DecorationImage(
                                            image: AssetImage(
                                              (initialTab == 2)
                                                  ? ImagePathConstant
                                                      .basketballTeamCardBackgroundImage
                                                  : (initialTab == 4)
                                                      ? ImagePathConstant
                                                          .kabaddiTeamCardBackgroundImage
                                                      : ImagePathConstant
                                                          .teamCardBackgroundImage,
                                            ),
                                            fit: BoxFit.fill)),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.center,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  CustomTeamCaptainCard(
                                                    roundBgColor: blackBg,
                                                    roundBorderColor: white,
                                                    captainTypeLetter:
                                                        (initialTab == 2)
                                                            ? StringConstant.pp
                                                            : StringConstant.c,
                                                    playerName: guruTeamData
                                                            .teams?[index]
                                                            .captain
                                                            ?.nickName ??
                                                        '',
                                                    playerNameCardBgColor:
                                                        blackBg,
                                                    playerImageUrl:
                                                        ImagePathConstant
                                                            .networkImage2,
                                                    playerNameFontColor: white,
                                                    playerNameFontSize:
                                                        ResponsiveUtil.textSize(
                                                            context, 12),
                                                    playerNameFontWeight:
                                                        FontWeight.w500,
                                                    captainTypeLetterColor:
                                                        white,
                                                    playerCardHeight: 35,
                                                    playerPoints: '',
                                                    credit: '',
                                                  ),
                                                  sbw(10),
                                                  CustomTeamCaptainCard(
                                                    roundBgColor: blackBg,
                                                    roundBorderColor: white,
                                                    captainTypeLetter:
                                                        (initialTab == 2)
                                                            ? StringConstant.sp
                                                            : StringConstant.vc,
                                                    playerName: guruTeamData
                                                            .teams?[index]
                                                            .viceCaptain
                                                            ?.nickName ??
                                                        '',
                                                    playerNameCardBgColor:
                                                        white,
                                                    playerImageUrl:
                                                        ImagePathConstant
                                                            .networkImage2,
                                                    playerNameFontColor:
                                                        blackBg,
                                                    playerNameFontSize:
                                                        ResponsiveUtil.textSize(
                                                            context, 12),
                                                    playerNameFontWeight:
                                                        FontWeight.w500,
                                                    captainTypeLetterColor:
                                                        white,
                                                    playerCardHeight: 35,
                                                    playerPoints: '',
                                                    credit: '',
                                                  ),
                                                ]),
                                            Column(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.center,
                                              children: [
                                                Row(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                            '${upcomingMatchData.team1?.teamSName}',
                                                            style: TextThemeFile
                                                                .white10PoppinsRegular(
                                                                    context)),
                                                        Text(
                                                          team1PlayerCount
                                                              .toString(),
                                                          style: TextThemeFile
                                                              .white16BoldPoppins(
                                                                  context),
                                                        ),
                                                      ],
                                                    ),
                                                    sbw(16),
                                                    Column(
                                                      mainAxisAlignment:
                                                          MainAxisAlignment
                                                              .center,
                                                      children: [
                                                        Text(
                                                          '${upcomingMatchData.team2?.teamSName}',
                                                          style: TextThemeFile
                                                              .white10PoppinsRegular(
                                                                  context),
                                                        ),
                                                        Text(
                                                            team2PlayerCount
                                                                .toString(),
                                                            style: TextThemeFile
                                                                .white16BoldPoppins(
                                                                    context)),
                                                      ],
                                                    )
                                                  ],
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding:
                                        const EdgeInsets.fromLTRB(0, 4, 16, 8),
                                    decoration: const BoxDecoration(
                                        color: white,
                                        borderRadius: BorderRadius.only(
                                            bottomRight: Radius.circular(8),
                                            bottomLeft: Radius.circular(8))),
                                    child: Column(
                                      children: [
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Row(
                                              children: [
                                                if (guruTeamData.teams?[index]
                                                        .guruSelectCount
                                                        .toString() !=
                                                    '0')
                                                  Container(
                                                      padding:
                                                          const EdgeInsets
                                                              .fromLTRB(
                                                              16, 3, 0, 3),
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      decoration:
                                                          const BoxDecoration(
                                                        gradient: LinearGradient(
                                                            begin: Alignment
                                                                .centerRight,
                                                            end: Alignment
                                                                .topLeft,
                                                            colors: [
                                                              white,
                                                              greenGradient1Color
                                                            ],
                                                            stops: [
                                                              0.6,
                                                              1
                                                            ]),
                                                      ),
                                                      child: RichText(
                                                          text: TextSpan(
                                                              children: [
                                                            TextSpan(
                                                              text: guruTeamData
                                                                  .teams?[index]
                                                                  .guruSelectCount
                                                                  .toString(),
                                                              style: TextThemeFile
                                                                  .black12SemiBoldPoppins(
                                                                      context),
                                                            ),
                                                            const TextSpan(
                                                              text: ' ',
                                                            ),
                                                            TextSpan(
                                                              text:
                                                                  StringConstant
                                                                      .timePick,
                                                              style: TextThemeFile
                                                                  .black12Poppins(
                                                                      context),
                                                            )
                                                          ]))),
                                              ],
                                            ),
                                            CustomButton(
                                              title: LocalizationService()
                                                  .getString('pickTeam',
                                                      StringConstant.pickTeam)
                                                  .toUpperCase(),
                                              onPress: () {
                                                callNextScreen(context,
                                                    AppRoute.createTeamTabPage,
                                                    argument: {
                                                      'matchId':
                                                          upcomingMatchData
                                                              .matchId,
                                                      'contestId': '',
                                                      'teamId': '',
                                                      'amount': 0,
                                                      'upcomingmatchModel':
                                                          upcomingMatchData,
                                                      'mode': 'add',
                                                      'guruTeamId': guruTeamData
                                                          .teams?[index].sId,
                                                      'teamData': guruTeamData
                                                          .teams?[index]
                                                    });
                                              },
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      16, 5, 16, 5),
                                              margin: EdgeInsets.zero,
                                              bgColor: mainColor,
                                              borderRadius: 12,
                                              textStyle: TextThemeFile
                                                  .white12BoldPoppins(context),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                      ),
                    )
            ],
          ),
        ),
      ],
    );
  }
}
