import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_select_team_card.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/myteam_bloc/myteam_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class SwitchTeamView extends StatelessWidget {
  final UpcomingMatchData upcomingMatchData;
  final String contestId;
  final TeamData currentTeamData;

  SwitchTeamView(
      {super.key,
      required this.upcomingMatchData,
      required this.contestId,
      required this.currentTeamData});

  String selectTeam = '-';
  TeamModel? teamModel;
  String? selectTeamId;
  MyTeamRepo myteamRepo = MyTeamRepo();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyteamCubit(myteamRepo),
      child: BlocListener<MyteamCubit, MyteamState>(
        listener: (context, state) {
          if (state is MyteamApiCalling) {
            context
                .read<MyteamCubit>()
                .getMyTeam(upcomingMatchData.matchId ?? '');
          }
          if (state is MyteamSucess) {
            state.teamModel.data?.sort((a,b){
              bool aHasContest = a.contestId?.contains(contestId)??false;
              bool bHasContest = b.contestId?.contains(contestId)??false;
              if (aHasContest && !bHasContest) {
                return 1; // Move 'a' to the bottom
              } else if (!aHasContest && bHasContest) {
                return -1; // Move 'b' to the bottom
              } else {
                return 0; // No change
              }

            });
            teamModel=state.teamModel;
            // teamModel = state.teamModel;

          }
          if (state is MyteamSelectTeam) {
            selectTeamId = state.selectId;
            TeamData t = teamModel?.data?.firstWhere(
                  (team) => team.sId == selectTeamId,
                ) ??
                TeamData();
            selectTeam = t.userTeamName ?? '';
          }
          if(state is MyTeamJoinContestSucess){
            showTopSnackBar(context, state.commonModel.message??'', sucessToast);
            pop(context, data: 'switch_sucess');
          }
        },
        child: BlocBuilder<MyteamCubit, MyteamState>(
          builder: (context, state) {
            if (state is MyteamInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<MyteamCubit>().callApi();
            }
            return Scaffold(
              backgroundColor: bodyBg,
              appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title: '',
                    titleWidget: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Switch Team',
                          style: TextThemeFile.white18BoldKunnari(context),
                        ),
                        CustomTimer(
                            startDate: upcomingMatchData.startDate ?? '0',
                            textStyle:
                                TextThemeFile.white14BoldKunnari(context)),
                      ],
                    ),
                  )),
              body: Stack(
                children: [
                  Column(
                    children: [
                      Container(
                        decoration: const BoxDecoration(
                            color: white,
                            border:
                                Border(bottom: BorderSide(color: white, width: 4))),
                        child: Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.fromLTRB(16, 8, 0, 8),
                              child: Text(
                                'Choose a team to replace ${currentTeamData.userTeamName}',
                                style: TextThemeFile.black12Poppins(context),
                              ),
                            )
                          ],
                        ),
                      ),
                      Expanded(
                          child: SingleChildScrollView(
                        child: Column(
                          children:
                              List.generate(teamModel?.data?.length ?? 0, (index) {
                            List<Players> allPlayers =
                                teamModel?.data?[index].players ?? [];
                            List<Players> wkList = [];
                            List<Players> allrounderList = [];
                            List<Players> batsmanList = [];
                            List<Players> bowlingList = [];
                            int team1PlayerCount = 0;
                            int team2PlayerCount = 0;
                            //int joincout = 0;
                            double creditCount = 100;
                            bool alreadyJoined = teamModel?.data?[index].contestId
                                    ?.contains(contestId) ?? false;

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
                                      team1PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    } else if (player.teamId ==
                                        upcomingMatchData.team2?.teamId
                                            .toString()) {
                                      team2PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    }
                                    allrounderList.add(player);
                                    break;
                                  case StringConstant.batRole:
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
                                    batsmanList.add(player);
                                    break;
                                  case StringConstant.bowlRole:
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
                                    bowlingList.add(player);
                                    break;
                                  default:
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
                                    allrounderList.add(player);
                                  //print('Unknown role: ${player.role}');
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
                                      team1PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    } else if (player.teamId ==
                                        upcomingMatchData.team2?.teamId
                                            .toString()) {
                                      team2PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    }
                                    allrounderList.add(player);
                                    break;
                                  case StringConstant.forRole:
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
                                    batsmanList.add(player);
                                    break;
                                  case StringConstant.defRole:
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
                                    bowlingList.add(player);
                                    break;
                                  default:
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
                                    allrounderList.add(player);
                                  //print('Unknown role: ${player.role}');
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
                                      team1PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    } else if (player.teamId ==
                                        upcomingMatchData.team2?.teamId
                                            .toString()) {
                                      team2PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    }
                                    allrounderList.add(player);
                                    break;
                                  case StringConstant.centerRole:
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
                                    batsmanList.add(player);
                                    break;
                                  default:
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
                                    allrounderList.add(player);
                                  //print('Unknown role: ${player.role}');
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
                                      team1PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    } else if (player.teamId ==
                                        upcomingMatchData.team2?.teamId
                                            .toString()) {
                                      team2PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    }
                                    allrounderList.add(player);
                                    break;
                                  case StringConstant.iFRole1:
                                  case StringConstant.iFRole2:
                                  case StringConstant.iFRole3:
                                  case StringConstant.iFRole4:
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
                                    batsmanList.add(player);
                                    break;
                                  case StringConstant.cRole:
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
                                    bowlingList.add(player);
                                    break;
                                  default:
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
                                    batsmanList.add(player);
                                  //print('Unknown role: ${player.role}');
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
                                      team1PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    } else if (player.teamId ==
                                        upcomingMatchData.team2?.teamId
                                            .toString()) {
                                      team2PlayerCount++;
                                      creditCount = creditCount - playerCredit;
                                    }
                                    allrounderList.add(player);
                                    break;
                                  case StringConstant.riderRole:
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
                                    batsmanList.add(player);
                                    break;
                                  default:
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
                                    allrounderList.add(player);
                                  //print('Unknown role: ${player.role}');
                                }
                              }
                            }
                            return CustomSelectTeamCard(
                              index: index,
                              selectTeam: (teamId) {
                                context.read<MyteamCubit>().selectTeam(teamId);
                              },
                              length: 1,
                              teamData: teamModel?.data?[index] ?? TeamData(),
                              upcomingMatchData: upcomingMatchData,
                              team1PlayerCount: team1PlayerCount.toString(),
                              team2PlayerCount: team2PlayerCount.toString(),
                              wkCount: wkList.length,
                              arCount: allrounderList.length,
                              bowlCount: bowlingList.length,
                              batCount: batsmanList.length,
                              alreadyJoined: alreadyJoined,
                              alreadyJoinedText: 'Already Added',
                              isMultipleTeam: false,
                              radioValue: selectTeamId ?? '',
                              checkBoxValue: false,
                              selectTeamList: [selectTeamId ?? ''],
                              alreadyJoinedCount: 1,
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
                                          teamModel?.data?[index].players ?? [],
                                      upcomingMatchModel: upcomingMatchData,
                                      userName: userName ?? '',
                                      wkList: wkList,
                                      batterList: batsmanList,
                                      bowlerList: bowlingList,
                                      allRoundList: allrounderList,
                                      captainId: teamModel
                                              ?.data?[index].captain?.playerId ??
                                          '',
                                      viceCaptainId: teamModel?.data?[index]
                                              .viceCaptain?.playerId ??
                                          '',
                                      showPoints: false,
                                      teamId: '',
                                      backupPlayer:
                                          teamModel?.data?[index].backups ?? [],
                                      teamName:
                                          teamModel?.data?[index].userTeamName ??
                                              '',
                                      totalPoints: teamModel
                                              ?.data?[index].totalPoints
                                              .toString() ??
                                          '0',
                                      editTap: () {
                                        pop(context);
                                        callNextScreen(
                                            context, AppRoute.createTeamTabPage,
                                            argument: {
                                              'matchId':
                                                  teamModel?.data?[index].matchId,
                                              'contestId': '',
                                              'teamId': teamModel?.data?[index].sId,
                                              'amount': 0,
                                              'upcomingmatchModel':
                                                  upcomingMatchData,
                                              'mode': 'edit'
                                            });
                                      },
                                      sportTab: initialTab,
                                    );
                                  },
                                );
                              },
                            );
                          }),
                        ),
                      )),
                      Container(
                        padding:
                            const EdgeInsets.only(left: 16, right: 16, top: 8, bottom: 8),
                        decoration: const BoxDecoration(color: white),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              children: [
                                Column(
                                  children: [
                                    Text(
                                      'Current',
                                      style:
                                          TextThemeFile.activeText12MediumPoppins(
                                              context),
                                    ),
                                    sb(5),
                                    Text(
                                      currentTeamData.userTeamName ?? '',
                                      style: TextThemeFile.black14SemiBoldPoppins(
                                          context),
                                    )
                                  ],
                                ),
                                sbw(10),
                                const Icon(
                                  Icons.swap_horiz_outlined,
                                  color: activeText,
                                  size: 18,
                                ),
                                sbw(10),
                                Column(
                                  children: [
                                    Text(
                                      'Switch to',
                                      style:
                                          TextThemeFile.activeText12MediumPoppins(
                                              context),
                                    ),
                                    sb(5),
                                    Text(
                                      selectTeam,
                                      style: TextThemeFile.black14SemiBoldPoppins(
                                          context),
                                    )
                                  ],
                                ),
                              ],
                            ),
                            CustomButton(
                                title: 'Switch Team'.toUpperCase(),
                                onPress: () {
                                  if(selectTeamId != null && state is! MyteamLoading){
                                    context.read<MyteamCubit>().switchTeam(contestId,currentTeamData.sId??'',selectTeamId??'');
                                  }
                                },
                                padding: const EdgeInsets.only(
                                    left: 16, right: 16, top: 8, bottom: 8),
                                bgColor: selectTeam != '-'
                                    ? green
                                    : activeText.withOpacity(0.2),
                                borderRadius: 6,
                                textStyle: selectTeam != '-'
                                    ? TextThemeFile.white14SemiBoldPoppins(context)
                                    : TextThemeFile.activeText14SemiBold(context))
                          ],
                        ),
                      )
                    ],
                  ),
                  if(state is MyteamLoading)showProgressBar()
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
