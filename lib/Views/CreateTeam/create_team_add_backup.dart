import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_backup_player_card.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_select_backup_player_card.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';
import 'package:fantasy_app/main.dart';

//ignore:must_be_immutable
class CreateTeamAddBackup extends StatelessWidget {
  final UpcomingMatchData upcomingMatchData;
  final String teamId;

  CreateTeamAddBackup(
      {super.key, required this.upcomingMatchData, required this.teamId});

  List<Players> selectedBackupPlayer = [];
  List<Players> teamSelectedPlayer = [];
  List<Players> announcePlayer = [];
  List<Players> benchPlayer = [];
  List<Players> unAnnouncePlayer = [];
  List<Players> backupAnnouncePlayer = [];
  List<Players> backupBenchPlayer = [];
  List<Players> backupUnAnnouncePlayer = [];
  CreateTeamRepo createTeamRepo = CreateTeamRepo();
  Players captain = Players();
  Players viceCaptain = Players();
  PlayerModel? playerModel;
  String teamName = "";

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: GradientAppBar(
            title: '',
            titleWidget: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                sb(8),
                RichText(
                    text: TextSpan(children: [
                  TextSpan(
                    text: LocalizationService()
                        .getString('addBackups', StringConstant.addBackups)
                        .toUpperCase(),
                    style: TextThemeFile.white18BoldKunnari(context),
                  ),
                ])),
                sb(2),
                Row(
                  children: [
                    CustomTimer(
                        startDate: upcomingMatchData.startDate ?? '0',
                        textStyle: TextThemeFile.white12NormalPoppins(context)),
                    /*Text(
                      ' left',
                      style: TextThemeFile.white12NormalPoppins(context),
                    )*/
                  ],
                ),
              ],
            ),
            actions: [
              if (webViewData['addBackupInfo'] != '') ...[
                InkWell(
                  overlayColor: WidgetStateProperty.all(transparent),
                  onTap: () {
                    callNextScreen(context, AppRoute.webView,
                        argument: {'screenName': '17'});
                  },
                  child: const Icon(
                    Icons.info_outline,
                    color: white,
                  ),
                ),
                sbw(10),
                Text(
                  'Rules',
                  style: TextThemeFile.white12NormalPoppins(context),
                ),
                sbw(16)
              ]
            ],
          )),
      body: BlocProvider(
        create: (context) => CreateTeamCubit(createTeamRepo),
        child: BlocListener<CreateTeamCubit, CreateTeamState>(
          listener: (context, state) {
            if (state is CreateTeamApiCall) {
              context
                  .read<CreateTeamCubit>()
                  .getMatchPlayers(upcomingMatchData.matchId ?? '');
            }
            if (state is CreateTeamApiSucess) {
              playerModel = state.playerModel;
              announcePlayer.addAll(state.batsman);
              announcePlayer.addAll(state.bowler);
              announcePlayer.addAll(state.wicketKeeper);
              announcePlayer.addAll(state.allRounder);
              benchPlayer.addAll(state.benchBatsman);
              benchPlayer.addAll(state.benchBowler);
              benchPlayer.addAll(state.benchWicketKeeper);
              benchPlayer.addAll(state.benchAllRounder);
              unAnnouncePlayer.addAll(state.unannBatsman);
              unAnnouncePlayer.addAll(state.unannBowler);
              unAnnouncePlayer.addAll(state.unannWicketKeeper);
              unAnnouncePlayer.addAll(state.unannAllRounder);
              if (teamId.isNotEmpty) {
                context.read<CreateTeamCubit>().getTeamUsingId(
                      teamId,
                    );
              }
            }
            if (state is CreateTeamGetTeam) {
              teamName = state.teamModel.data?.first.userTeamName ?? '';
              teamSelectedPlayer = state.teamModel.data?.first.players ?? [];
              selectedBackupPlayer = (state.teamModel.data?.first.backups ?? [])
                  .where((player) => !teamSelectedPlayer
                      .any((team) => team.playerId == player.playerId))
                  .toList();
              captain = state.teamModel.data?.first.captain ?? captain;
              viceCaptain =
                  state.teamModel.data?.first.viceCaptain ?? viceCaptain;

              if (playerModel?.data?[0].isLinuUpDeclare ?? false) {
                backupAnnouncePlayer = announcePlayer.where((player) {
                  return !teamSelectedPlayer
                      .any((select) => select.playerId == player.playerId);
                }).toList();
                backupBenchPlayer = benchPlayer.where((player) {
                  return !teamSelectedPlayer
                      .any((select) => select.playerId == player.playerId);
                }).toList();
                backupUnAnnouncePlayer = unAnnouncePlayer.where((player) {
                  return !teamSelectedPlayer
                      .any((select) => select.playerId == player.playerId);
                }).toList();
              } else {
                backupAnnouncePlayer = announcePlayer.where((player) {
                  return !teamSelectedPlayer
                      .any((select) => select.playerId == player.playerId);
                }).toList();
              }
            }
            if (state is CreateTeamApiFailure) {
              showTopSnackBar(context, state.error, errorToast);
              // showToast(state.error, errorToast);
            }
            if (state is CreateTeamAddPlayer) {
              selectedBackupPlayer.add(state.players);
            }
            if (state is CreateTeamRemovePlayer) {
              selectedBackupPlayer.removeWhere(
                  (selected) => selected.playerId == state.players.playerId);
            }
            //AppPreference.setString(StringConstant.balance, state.commonModel.balance.toString());
            if (state is CreateTeamNavigate) {
              showTopSnackBar(
                  context, state.commonModel.message ?? '', sucessToast);
              // showToast(state.commonModel.message ?? '', sucessToast);

              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (context) => ContestTabView(
                            index: 2,
                            upcomingMatchModel: upcomingMatchData,
                            isOpenJoinContest: false,
                          )),
                  (Route<dynamic> route) => route.isFirst);
            }
          },
          child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
            builder: (context, state) {
              if (state is CreateTeamInitial) {
                DeveloperModeChecker.checkAndShowDialog(context);
                DeveloperModeChecker.closeDialog(context);
                context.read<CreateTeamCubit>().callAPI();
              }
              return (state is CreateTeamApiLoading)
                  ? showProgressBar()
                  : Column(
                      children: [
                        Container(
                          padding: const EdgeInsets.fromLTRB(22, 20, 22, 15),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                                end: Alignment.centerRight,
                                colors: [
                                  dashboardGradient1,
                                  dashboardGradient2
                                ],
                                stops: [
                                  0.2,
                                  1.0
                                ]),
                          ),
                          child: Column(
                            children: [
                              Text(
                                LocalizationService().getString(
                                    'backUpDescription',
                                    StringConstant.backUpDescription),
                                textAlign: TextAlign.center,
                                style:
                                    TextThemeFile.white12NormalPoppins(context),
                              ),
                              Container(
                                height: deviceHeight(context) * 0.12,
                                margin: const EdgeInsets.only(top: 13),
                                child: Row(
                                    children: List.generate(4, (index) {
                                  String role = "";
                                  String teamname = "";
                                  if (selectedBackupPlayer.length >=
                                      index + 1) {
                                    if (initialTab == 0) {
                                      switch (
                                          selectedBackupPlayer[index].role) {
                                        case StringConstant.wkRole:
                                          role = 'WK';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.allRole:
                                          role = 'AR';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.batRole:
                                          role = 'BAT';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.bowlRole:
                                          role = 'BOW';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        default:
                                          role = "AR";
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                      }
                                    } else if (initialTab == 1) {
                                      switch (
                                          selectedBackupPlayer[index].role) {
                                        case StringConstant.gkRole:
                                          role = 'GK';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.midRole:
                                          role = 'MID';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.forRole:
                                          role = 'ST';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.defRole:
                                          role = 'DEF';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        default:
                                          role = 'MID';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                        //print('Unknown role: ${selectedBackupPlayer[index].role}');
                                      }
                                    } else if (initialTab == 4) {
                                      switch (
                                          selectedBackupPlayer[index].role) {
                                        case StringConstant.defenderRole1:
                                        case StringConstant.defenderRole2:
                                        case StringConstant.defenderRole3:
                                        case StringConstant.defenderRole4:
                                        case StringConstant.defenderRole5:
                                          role = 'DEF';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.allRounderRole:
                                          role = 'ALL';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;
                                        case StringConstant.riderRole:
                                          role = 'RAI';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                          break;

                                        default:
                                          role = 'ALL';
                                          if (upcomingMatchData.team1?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team1?.teamSName ??
                                                '';
                                          } else if (upcomingMatchData
                                                  .team2?.teamId
                                                  .toString() ==
                                              selectedBackupPlayer[index]
                                                  .teamId) {
                                            teamname = upcomingMatchData
                                                    .team2?.teamSName ??
                                                '';
                                          }
                                        //print('Unknown role: ${selectedBackupPlayer[index].role}');
                                      }
                                    }
                                  }

                                  return selectedBackupPlayer.length >=
                                          index + 1
                                      ? CustomSelectBackupPlayerCard(
                                          backupPlayerCount: '${index + 1}',
                                          removePlayer: () {
                                            context
                                                .read<CreateTeamCubit>()
                                                .removePlayer(
                                                    selectedBackupPlayer[
                                                        index]);
                                          },
                                          playerName:
                                              selectedBackupPlayer[index]
                                                      .name ??
                                                  '',
                                          teamName: teamname,
                                          role: role,
                                          imageUrl: selectedBackupPlayer[index]
                                                  .image ??
                                              ImagePathConstant.networkImage2,
                                        )
                                      : CustomUnSelectBackupPlayerCard(
                                          backupPlayerCount: '${index + 1}');
                                })),
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    top: 20, left: 10, right: 10),
                                padding: const EdgeInsets.fromLTRB(0, 4, 0, 4),
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                    gradient: LinearGradient(colors: [
                                  backupOrderGradient.withOpacity(0.2),
                                  backupOrderGradient.withOpacity(0.7),
                                  backupOrderGradient.withOpacity(0.7),
                                  backupOrderGradient.withOpacity(0.1),
                                ])),
                                child: RichText(
                                    text: TextSpan(children: [
                                  TextSpan(
                                      text: LocalizationService().getString(
                                          'priorityOrder',
                                          StringConstant.priorityOrder),
                                      style: TextThemeFile.white12w600Poppins(
                                          context)),
                                  TextSpan(
                                      text: LocalizationService().getString(
                                          'listB2B', StringConstant.listB2B),
                                      style: TextThemeFile.white12NormalPoppins(
                                          context)),
                                ])),
                              )
                            ],
                          ),
                        ),
                        Container(
                          decoration: const BoxDecoration(color: white),
                          padding: const EdgeInsets.only(
                              top: 11, left: 16, right: 16, bottom: 11),
                          child: Row(
                            children: [
                              Expanded(
                                  flex: 3,
                                  child: Text(
                                    LocalizationService()
                                        .getString('selectedBy',
                                            StringConstant.selectedBy)
                                        .toUpperCase(),
                                    style: TextThemeFile.activeText12Poppins(
                                        context),
                                  )),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    /* pointsFilterClick = !pointsFilterClick;
                              setState(() {});*/
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        LocalizationService().getString(
                                            'points', StringConstant.points),
                                        style:
                                            TextThemeFile.activeText12Poppins(
                                                context),
                                      ),
                                      /*sbw(3),
                                Icon(
                                  pointsFilterClick
                                      ? Icons.arrow_downward
                                      : Icons.arrow_upward,
                                  color: activeText,
                                  size: 12,
                                )*/
                                    ],
                                  ),
                                ),
                              ),
                              Expanded(
                                flex: 1,
                                child: InkWell(
                                  onTap: () {
                                    /* creditsFilterClick = !creditsFilterClick;
                              setState(() {});*/
                                  },
                                  child: Row(
                                    children: [
                                      Text(
                                        LocalizationService()
                                            .getString('credits',
                                                StringConstant.credits)
                                            .toUpperCase(),
                                        style:
                                            TextThemeFile.activeText12Poppins(
                                                context),
                                      ),
                                      /* sbw(3),
                                const Icon(
                                  creditsFilterClick
                                      ? Icons.arrow_downward
                                      : Icons.arrow_upward,
                                  color: activeText,
                                  size: 12,
                                )*/
                                    ],
                                  ),
                                ),
                              )
                            ],
                          ),
                        ),
                        Expanded(
                            child: SingleChildScrollView(
                          child: Column(
                            children: [
                              //announce
                              if (backupUnAnnouncePlayer.isNotEmpty &&
                                  (playerModel?.data?[0].isLinuUpDeclare ??
                                      false))
                                Row(
                                  //   mainAxisAlignment: MainAxisAlignment.start,
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerLeft,
                                              colors: [darkGreen, darkGreen2],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          40, 2, 40, 2),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: const BoxDecoration(
                                          color: darkGreen,
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text(
                                        LocalizationService().getString(
                                            'announced',
                                            StringConstant.announced),
                                        style: TextThemeFile.white14Poppins(
                                            context),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerRight,
                                              colors: [darkGreen, darkGreen2],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: backupAnnouncePlayer.length,
                                itemBuilder: (context, index) {
                                  String role = "";
                                  if (initialTab == 0) {
                                    switch (backupAnnouncePlayer[index].role) {
                                      case StringConstant.wkRole:
                                        role = 'WK';
                                        break;
                                      case StringConstant.allRole:
                                        role = 'AR';
                                        break;
                                      case StringConstant.batRole:
                                        role = 'BAT';
                                        break;
                                      case StringConstant.bowlRole:
                                        role = 'BOW';
                                        break;
                                      default:
                                        role = "AR";
                                    }
                                  } else if (initialTab == 1) {
                                    switch (backupAnnouncePlayer[index].role) {
                                      case StringConstant.gkRole:
                                        role = 'GK';
                                        break;
                                      case StringConstant.midRole:
                                        role = 'MID';
                                        break;
                                      case StringConstant.forRole:
                                        role = 'ST';
                                        break;
                                      case StringConstant.defRole:
                                        role = 'DEF';
                                        break;
                                      default:
                                        role = "MID";
                                    }
                                  } else if (initialTab == 4) {
                                    switch (backupAnnouncePlayer[index].role) {
                                      case StringConstant.defenderRole1:
                                      case StringConstant.defenderRole2:
                                      case StringConstant.defenderRole3:
                                      case StringConstant.defenderRole4:
                                      case StringConstant.defenderRole5:
                                        role = 'DEF';
                                        break;
                                      case StringConstant.allRounderRole:
                                        role = 'ALL';
                                        break;
                                      case StringConstant.riderRole:
                                        role = 'RAI';
                                        break;
                                      default:
                                        role = "ALL";
                                    }
                                  }

                                  return CustomBackupPlayerCard(
                                    playerId:
                                        backupAnnouncePlayer[index].playerId ??
                                            '',
                                    playerName:
                                        backupAnnouncePlayer[index].name ?? '',
                                    playerCredit: backupAnnouncePlayer[index]
                                        .credits
                                        .toString(),
                                    playerPoint:
                                        backupAnnouncePlayer[index].points ??
                                            '0',
                                    playerSelectedPr:
                                        backupAnnouncePlayer[index]
                                                .selectionPercentage ??
                                            '0',
                                    isPlayLastMatch: true,
                                    playerImageUrl:
                                        backupAnnouncePlayer[index].image ??
                                            ImagePathConstant.networkImage2,
                                    cardBgColor: white,
                                    addToTeam: (playerId) {
                                      context.read<CreateTeamCubit>().addPlayer(
                                          backupAnnouncePlayer[index]);
                                    },
                                    removeFromTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .removePlayer(
                                              backupAnnouncePlayer[index]);
                                    },
                                    isPlayerInTeam: selectedBackupPlayer.any(
                                        (player) =>
                                            player.playerId ==
                                            backupAnnouncePlayer[index]
                                                .playerId),
                                    teamName: upcomingMatchData.team1?.teamId
                                                .toString() ==
                                            backupAnnouncePlayer[index].teamId
                                        ? upcomingMatchData.team1?.teamSName ??
                                            ''
                                        : upcomingMatchData.team2?.teamSName ??
                                            '',
                                    length: selectedBackupPlayer.length,
                                    matchId: upcomingMatchData.matchId ?? "",
                                    infoTap: () {
                                      callNextScreen(
                                          context, AppRoute.playerInfo,
                                          argument: {
                                            'player':
                                                backupAnnouncePlayer[index],
                                            'matchId':
                                                upcomingMatchData.matchId,
                                            'playerFullInfo': true,
                                            'teamId': '',
                                            'sportId': initialTab
                                          });
                                    },
                                    role: role,
                                    playerDotColor: green,
                                  );
                                },
                              ),
                              //bench
                              if (backupBenchPlayer.isNotEmpty)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerLeft,
                                              colors: [
                                                splashBgColor,
                                                achievementGradient4
                                              ],
                                              stops: [
                                                0.2,
                                                10
                                              ]),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          40, 2, 40, 2),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: const BoxDecoration(
                                          color: splashBgColor,
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text(
                                        LocalizationService().getString(
                                            'substitute',
                                            StringConstant.substitute),
                                        style: TextThemeFile.white14Poppins(
                                            context),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerRight,
                                              colors: [
                                                splashBgColor,
                                                achievementGradient4
                                              ],
                                              stops: [
                                                0.2,
                                                10
                                              ]),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: backupBenchPlayer.length,
                                itemBuilder: (context, index) {
                                  String role = "";
                                  if (initialTab == 0) {
                                    switch (backupBenchPlayer[index].role) {
                                      case StringConstant.wkRole:
                                        role = 'WK';
                                        break;
                                      case StringConstant.allRole:
                                        role = 'AR';
                                        break;
                                      case StringConstant.batRole:
                                        role = 'BAT';
                                        break;
                                      case StringConstant.bowlRole:
                                        role = 'BOW';
                                        break;
                                      default:
                                        role = "AR";
                                    }
                                  } else if (initialTab == 1) {
                                    switch (backupBenchPlayer[index].role) {
                                      case StringConstant.gkRole:
                                        role = 'GK';
                                        break;
                                      case StringConstant.midRole:
                                        role = 'MID';
                                        break;
                                      case StringConstant.forRole:
                                        role = 'ST';
                                        break;
                                      case StringConstant.defRole:
                                        role = 'DEF';
                                        break;
                                      default:
                                        role = "MID";
                                    }
                                  } else if (initialTab == 0) {
                                    switch (backupBenchPlayer[index].role) {
                                      case StringConstant.defenderRole1:
                                      case StringConstant.defenderRole2:
                                      case StringConstant.defenderRole3:
                                      case StringConstant.defenderRole4:
                                      case StringConstant.defenderRole5:
                                        role = 'DEF';
                                        break;
                                      case StringConstant.allRole:
                                        role = 'ALL';
                                        break;
                                      case StringConstant.riderRole:
                                        role = 'RAI';
                                        break;
                                      default:
                                        role = "ALL";
                                    }
                                  }

                                  return CustomBackupPlayerCard(
                                    playerId:
                                        backupBenchPlayer[index].playerId ?? '',
                                    playerName:
                                        backupBenchPlayer[index].name ?? '',
                                    playerCredit: backupBenchPlayer[index]
                                        .credits
                                        .toString(),
                                    playerPoint:
                                        backupBenchPlayer[index].points ?? '0',
                                    playerSelectedPr: backupBenchPlayer[index]
                                            .selectionPercentage ??
                                        '0',
                                    isPlayLastMatch: true,
                                    playerImageUrl:
                                        backupBenchPlayer[index].image ??
                                            ImagePathConstant.networkImage2,
                                    cardBgColor: white,
                                    addToTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .addPlayer(backupBenchPlayer[index]);
                                    },
                                    removeFromTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .removePlayer(
                                              backupBenchPlayer[index]);
                                    },
                                    isPlayerInTeam: selectedBackupPlayer.any(
                                        (player) =>
                                            player.playerId ==
                                            backupBenchPlayer[index].playerId),
                                    teamName: upcomingMatchData.team1?.teamId
                                                .toString() ==
                                            backupBenchPlayer[index].teamId
                                        ? upcomingMatchData.team1?.teamSName ??
                                            ''
                                        : upcomingMatchData.team2?.teamSName ??
                                            '',
                                    length: selectedBackupPlayer.length,
                                    matchId: upcomingMatchData.matchId ?? "",
                                    infoTap: () {
                                      callNextScreen(
                                          context, AppRoute.playerInfo,
                                          argument: {
                                            'player': backupBenchPlayer[index],
                                            'matchId':
                                                upcomingMatchData.matchId,
                                            'playerFullInfo': true,
                                            'teamId': '',
                                            'sportId': initialTab
                                          });
                                    },
                                    role: role,
                                    playerDotColor: splashBgColor,
                                  );
                                },
                              ),
                              //unAnnounce
                              if (backupUnAnnouncePlayer.isNotEmpty)
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerLeft,
                                              colors: [lightred, lightred1],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding: const EdgeInsets.fromLTRB(
                                          40, 2, 40, 2),
                                      margin: const EdgeInsets.only(bottom: 12),
                                      decoration: const BoxDecoration(
                                          color: lightred,
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text(
                                        LocalizationService().getString(
                                            'unAnnounced',
                                            StringConstant.unAnnounced),
                                        style: TextThemeFile.white14Poppins(
                                            context),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerRight,
                                              colors: [lightred, lightred1],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: backupUnAnnouncePlayer.length,
                                itemBuilder: (context, index) {
                                  String role = "";
                                  if (initialTab == 0) {
                                    switch (
                                        backupUnAnnouncePlayer[index].role) {
                                      case StringConstant.wkRole:
                                        role = 'WK';
                                        break;
                                      case StringConstant.allRole:
                                        role = 'AR';
                                        break;
                                      case StringConstant.batRole:
                                        role = 'BAT';
                                        break;
                                      case StringConstant.bowlRole:
                                        role = 'BOW';
                                        break;
                                      default:
                                        role = "AR";
                                    }
                                  } else if (initialTab == 1) {
                                    switch (
                                        backupUnAnnouncePlayer[index].role) {
                                      case StringConstant.gkRole:
                                        role = 'GK';
                                        break;
                                      case StringConstant.midRole:
                                        role = 'MID';
                                        break;
                                      case StringConstant.forRole:
                                        role = 'ST';
                                        break;
                                      case StringConstant.defRole:
                                        role = 'DEF';
                                        break;
                                      default:
                                        role = "MID";
                                    }
                                  } else if (initialTab == 0) {
                                    switch (
                                        backupUnAnnouncePlayer[index].role) {
                                      case StringConstant.defenderRole1:
                                      case StringConstant.defenderRole2:
                                      case StringConstant.defenderRole3:
                                      case StringConstant.defenderRole4:
                                      case StringConstant.defenderRole5:
                                        role = 'DEF';
                                        break;
                                      case StringConstant.allRounderRole:
                                        role = 'ALL';
                                        break;
                                      case StringConstant.riderRole:
                                        role = 'RAI';
                                        break;
                                      default:
                                        role = "ALL";
                                    }
                                  }

                                  return CustomBackupPlayerCard(
                                    playerId: backupUnAnnouncePlayer[index]
                                            .playerId ??
                                        '',
                                    playerName:
                                        backupUnAnnouncePlayer[index].name ??
                                            '',
                                    playerCredit: backupUnAnnouncePlayer[index]
                                        .credits
                                        .toString(),
                                    playerPoint:
                                        backupUnAnnouncePlayer[index].points ??
                                            '0',
                                    playerSelectedPr:
                                        backupUnAnnouncePlayer[index]
                                                .selectionPercentage ??
                                            '0',
                                    isPlayLastMatch: true,
                                    playerImageUrl:
                                        backupUnAnnouncePlayer[index].image ??
                                            ImagePathConstant.networkImage2,
                                    cardBgColor: white,
                                    addToTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .addPlayer(backupBenchPlayer[index]);
                                    },
                                    removeFromTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .removePlayer(
                                              backupUnAnnouncePlayer[index]);
                                    },
                                    isPlayerInTeam: selectedBackupPlayer.any(
                                        (player) =>
                                            player.playerId ==
                                            backupUnAnnouncePlayer[index]
                                                .playerId),
                                    teamName: upcomingMatchData.team1?.teamId
                                                .toString() ==
                                            backupUnAnnouncePlayer[index].teamId
                                        ? upcomingMatchData.team1?.teamSName ??
                                            ''
                                        : upcomingMatchData.team2?.teamSName ??
                                            '',
                                    length: selectedBackupPlayer.length,
                                    matchId: upcomingMatchData.matchId ?? "",
                                    infoTap: () {
                                      callNextScreen(
                                          context, AppRoute.playerInfo,
                                          argument: {
                                            'player':
                                                backupUnAnnouncePlayer[index],
                                            'matchId':
                                                upcomingMatchData.matchId,
                                            'playerFullInfo': true,
                                            'teamId': '',
                                            'sportId': initialTab
                                          });
                                    },
                                    role: role,
                                    playerDotColor: lightred,
                                  );
                                },
                              ),
                            ],
                          ),
                        )),
                        Container(
                          padding: const EdgeInsets.only(
                              right: 16, left: 16, top: 8, bottom: 8),
                          decoration: const BoxDecoration(color: white),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Container(
                                decoration: BoxDecoration(
                                    color: blackBg,
                                    borderRadius: BorderRadius.circular(40)),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () async {
                                        showModalBottomSheet(
                                          backgroundColor: transparent,
                                          context: context,
                                          isScrollControlled: true,
                                          useSafeArea: true,
                                          constraints: const BoxConstraints(
                                              maxWidth: double.infinity),
                                          builder: (BuildContext context) {
                                            List<Players> wkList = [];
                                            List<Players> allrounderList = [];
                                            List<Players> batsmanList = [];
                                            List<Players> bowlingList = [];
                                            int team1PlayerCount = 0;
                                            int team2PlayerCount = 0;
                                            double creditCount = 100;
                                            for (var player
                                                in teamSelectedPlayer) {
                                              double playerCredit =
                                                  double.parse(player.credits
                                                      .toString());
                                              if (initialTab == 0) {
                                                switch (player.role) {
                                                  case StringConstant.wkRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      team2PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    }
                                                    wkList.add(player);
                                                    break;
                                                  case StringConstant.allRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                    break;
                                                  case StringConstant.batRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    batsmanList.add(player);
                                                    break;
                                                  case StringConstant.bowlRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    bowlingList.add(player);
                                                    break;
                                                  default:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                  //print('Unknown role: ${player.role}');
                                                }
                                              } else if (initialTab == 1) {
                                                switch (player.role) {
                                                  case StringConstant.gkRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      team2PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    }
                                                    wkList.add(player);
                                                    break;
                                                  case StringConstant.midRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                    break;
                                                  case StringConstant.forRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    batsmanList.add(player);
                                                    break;
                                                  case StringConstant.defRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    bowlingList.add(player);
                                                    break;
                                                  default:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                  //print('Unknown role: ${player.role}');
                                                }
                                              } else if (initialTab == 4) {
                                                switch (player.role) {
                                                  case StringConstant
                                                        .defenderRole1:
                                                  case StringConstant
                                                        .defenderRole2:
                                                  case StringConstant
                                                        .defenderRole3:
                                                  case StringConstant
                                                        .defenderRole4:
                                                  case StringConstant
                                                        .defenderRole5:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      team2PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    }
                                                    wkList.add(player);
                                                    break;
                                                  case StringConstant
                                                        .allRounderRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                    break;
                                                  case StringConstant.riderRole:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    batsmanList.add(player);
                                                    break;

                                                  default:
                                                    if (player.teamId ==
                                                        upcomingMatchData
                                                            .team1?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        upcomingMatchData
                                                            .team2?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allrounderList.add(player);
                                                  //print('Unknown role: ${player.role}');
                                                }
                                              }
                                            }
                                            return CreateTeamBottomSheet(
                                              team1SelectPlayerCount:
                                                  team1PlayerCount.toString(),
                                              team2SelectPlayerCount:
                                                  team2PlayerCount.toString(),
                                              creditCount:
                                                  creditCount.toString(),
                                              contestId: '',
                                              playerList: teamSelectedPlayer,
                                              upcomingMatchModel:
                                                  upcomingMatchData,
                                              userName: userName ?? "",
                                              wkList: wkList,
                                              bowlerList: bowlingList,
                                              batterList: batsmanList,
                                              allRoundList: allrounderList,
                                              captainId: captain.playerId ?? '',
                                              viceCaptainId:
                                                  viceCaptain.playerId ?? '',
                                              showPoints: false,
                                              teamId: '',
                                              backupPlayer:
                                                  selectedBackupPlayer,
                                              teamName: teamName,
                                              sportTab: initialTab,
                                            );
                                          },
                                        );
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.all(12),
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: white40, width: 1),
                                            color: blackBg,
                                            borderRadius:
                                                BorderRadius.circular(40)),
                                        child: Row(
                                          children: [
                                            Icon(
                                              Icons.remove_red_eye_outlined,
                                              color: white,
                                              size: getIconSize(20, context),
                                            ),
                                            sbw(8),
                                            Text(
                                              LocalizationService()
                                                  .getString('preview',
                                                      StringConstant.preview)
                                                  .toUpperCase(),
                                              style: TextThemeFile
                                                  .whiteSemiBold12Poppins(
                                                      context),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              CustomButton(
                                title: '',
                                titleWidget: Text(
                                  LocalizationService()
                                      .getString('next', StringConstant.next)
                                      .toUpperCase(),
                                  style: TextThemeFile.whiteSemiBold12Poppins(
                                      context),
                                ),
                                onPress: () {
                                  if (selectedBackupPlayer.isNotEmpty) {
                                    Map<String, dynamic> formData = {
                                      "backups": selectedBackupPlayer
                                    };
                                    context
                                        .read<CreateTeamCubit>()
                                        .updateTeam(formData, teamId);
                                  }
                                },
                                padding:
                                    const EdgeInsets.fromLTRB(16, 12, 16, 12),
                                margin: EdgeInsets.zero,
                                bgColor: selectedBackupPlayer.isNotEmpty
                                    ? green
                                    : blackBg.withOpacity(0.5),
                                borderRadius: 45,
                                textStyle:
                                    TextThemeFile.white14Poppins(context),
                              )
                            ],
                          ),
                        )
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}
