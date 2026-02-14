import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_select_team_card.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/myteam_bloc/myteam_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class SelectTeamView extends StatelessWidget {
  final UpcomingMatchData upcomingMatchData;
  final ContestData contestData;
  final bool isMultipleTeam;
  final bool isFromPrivate;

  SelectTeamView(
      {super.key,
      required this.upcomingMatchData,
      required this.contestData,
      required this.isMultipleTeam,
      required this.isFromPrivate});

  MyTeamRepo myteamRepo = MyTeamRepo();
  TeamModel? teamModel;
  String? selectTeamId;
  String selectTeamName = '1';
  List<String> selectedTeamList = [];
  int joinCount = 0;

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
              bool aHasContest = a.contestId?.contains(contestData.sId)??false;
              bool bHasContest = b.contestId?.contains(contestData.sId)??false;
              if (aHasContest && !bHasContest) {
                return 1; // Move 'a' to the bottom
              } else if (!aHasContest && bHasContest) {
                return -1; // Move 'b' to the bottom
              } else {
                return 0; // No change
              }

            });
            teamModel = state.teamModel;
            for (TeamData team in teamModel?.data ?? []) {
              bool isJoin = team.contestId?.contains(contestData.sId) ?? false;
              if (isJoin) {
                joinCount++;
              }
            }
          }
          if (state is MyteamSelectTeam) {
            selectTeamId = state.selectId;
            if (isMultipleTeam) {
              if (selectedTeamList.contains(selectTeamId)) {
                selectedTeamList.remove(state.selectId);
              } else {
                selectedTeamList.add(state.selectId);
              }
            } else {
              selectedTeamList.clear();
              selectedTeamList.add(state.selectId);
            }
          }
          if (state is MyTeamJoinContestSucess) {
            showTopSnackBar(context, 'Contest Join SucessFully', sucessToast);
            AppPreference.setString(
                StringConstant.balance, state.commonModel.balance.toString());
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
                    preferredSize: const Size.fromHeight(70),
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
                              text: StringConstant.selectTeam.toUpperCase(),
                              style: TextThemeFile.white18BoldKunnari(context),
                            ),
                          ])),
                          CustomTimer(
                              startDate: upcomingMatchData.startDate ?? '0',
                              textStyle:
                                  TextThemeFile.white14BoldKunnari(context)),
                        ],
                      ),
                      actions: [
                        if (joinCount != contestData.perUserTeams)
                          InkWell(
                            overlayColor: WidgetStateColor.transparent,
                            onTap: () {
                              callNextScreenThen(
                                  context, AppRoute.createTeamTabPage, (then) {
                                context.read<MyteamCubit>().callApi();
                              }, argument: {
                                'matchId': upcomingMatchData.matchId,
                                'contestId': contestData.sId,
                                'teamId': '',
                                'amount': int.parse(contestData.entryFee ?? ""),
                                'upcomingmatchModel': upcomingMatchData,
                                'mode': 'add',
                                'isFromPrivateContest': isFromPrivate
                              });
                            },
                            child: Row(
                              children: [
                                Container(
                                  margin: const EdgeInsets.only(top: 8),
                                  child: Icon(
                                    Icons.add_circle_outline,
                                    color: white,
                                    size: getIconSize(28, context),
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(left: 5, top: 8),
                                  padding:
                                      const EdgeInsets.fromLTRB(8, 5, 8, 5),
                                  child: Text(
                                    StringConstant.createTeam.toUpperCase(),
                                    style: TextThemeFile.white16BoldKunnari(
                                        context),
                                  ),
                                ),
                                sbw(16)
                              ],
                            ),
                          ),
                      ],
                    )),
                body: (state is MyteamInitial) || (state is MyteamLoading)
                    ? CustomLoaderSkeleton(
                        padding: const EdgeInsets.only(top: 15),
                        widget: Container(
                          // padding: EdgeInsets.all(4),
                          height: 140,
                          alignment: Alignment.centerLeft,
                          margin: const EdgeInsets.only(right: 55),

                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(8),
                              color: white.withOpacity(0.2)),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                margin: const EdgeInsets.only(
                                  left: 16,
                                  top: 0,
                                ),
                                height: 25,
                                decoration: const BoxDecoration(
                                    color: devinderColor,
                                    borderRadius: BorderRadius.only(
                                        topRight: Radius.circular(8),
                                        topLeft: Radius.circular(8))),
                              ),
                              sb(2),
                              Container(
                                margin: const EdgeInsets.only(
                                  left: 16,
                                  top: 0,
                                ),
                                padding:
                                    const EdgeInsets.only(top: 1, bottom: 1),
                                decoration:
                                    const BoxDecoration(color: devinderColor),
                              ),
                              Container(
                                margin: const EdgeInsets.only(
                                    left: 20, right: 20, top: 4, bottom: 4),
                                child: Row(
                                  mainAxisAlignment:
                                      MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(
                                        child: Row(
                                      children: [
                                        Column(
                                          children: [
                                            Container(
                                              height: 20,
                                              width: 40,
                                              color: devinderColor,
                                            ),
                                            sb(10),
                                            Container(
                                              height: 20,
                                              width: 20,
                                              color: devinderColor,
                                            ),
                                          ],
                                        ),
                                        sbw(10),
                                        Column(
                                          children: [
                                            Container(
                                              height: 20,
                                              width: 40,
                                              color: devinderColor,
                                            ),
                                            sb(10),
                                            Container(
                                              height: 20,
                                              width: 20,
                                              color: devinderColor,
                                            ),
                                          ],
                                        ),
                                      ],
                                    )),
                                    Expanded(
                                        child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Container(
                                          height: 40,
                                          width: 40,
                                          color: devinderColor,
                                        ),
                                        sbw(15),
                                        Container(
                                          height: 40,
                                          width: 40,
                                          color: devinderColor,
                                        ),
                                      ],
                                    ))
                                  ],
                                ),
                              ),
                              sb(8),
                              Container(
                                height: 25,
                                margin: const EdgeInsets.only(
                                  left: 16,
                                ),
                                decoration: const BoxDecoration(
                                    color: devinderColor,
                                    borderRadius: BorderRadius.only(
                                        bottomRight: Radius.circular(8),
                                        bottomLeft: Radius.circular(8))),
                              )
                            ],
                          ),
                        ),
                        listLength: 10)
                    : Column(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                                color: white,
                                border: Border(
                                    bottom:
                                        BorderSide(color: white, width: 4))),
                            child: Row(
                              children: [
                                Container(
                                  padding:
                                      const EdgeInsets.fromLTRB(16, 13, 0, 13),
                                  child: Text(
                                    'You can enter with only ${contestData.perUserTeams} team',
                                    style:
                                        TextThemeFile.black12Poppins(context),
                                  ),
                                ),
                                Expanded(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      Container(
                                        width: 1,
                                        alignment: Alignment.center,
                                        padding: const EdgeInsets.fromLTRB(
                                            0, 10, 0, 10),
                                        decoration: BoxDecoration(
                                            border: Border.all(
                                                color: devinderColor)),
                                      ),
                                    ],
                                  ),
                                ),
                                Container(
                                    alignment: Alignment.centerRight,
                                    padding: const EdgeInsets.fromLTRB(
                                        16, 13, 16, 13),
                                    child: RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                          text: 'My Teams: ',
                                          style: TextThemeFile.black12Poppins(
                                              context)),
                                      TextSpan(
                                          text: teamModel?.data?.length
                                              .toString(),
                                          style:
                                              TextThemeFile.black12BoldPoppins(
                                                  context))
                                    ]))),
                              ],
                            ),
                          ),
                          Expanded(
                              child: SingleChildScrollView(
                            child: Column(
                                children: List.generate(
                                    teamModel?.data?.length ?? 0, (index) {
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
                              bool alreadyJoined = teamModel
                                      ?.data?[index].contestId
                                      ?.contains(contestData.sId) ??
                                  false;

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
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.allRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                      break;
                                    case StringConstant.batRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.bowlRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                    //print('Unknown role: ${player.role}');
                                  }
                                }
                                else if (initialTab == 1) {
                                  switch (player.role) {
                                    case StringConstant.gkRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.midRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                      break;
                                    case StringConstant.forRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.defRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                    //print('Unknown role: ${player.role}');
                                  }
                                }
                                else if (initialTab == 2) {
                                  switch (player.role) {
                                    case StringConstant.guardRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.forRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                      break;
                                    case StringConstant.centerRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                    //print('Unknown role: ${player.role}');
                                  }
                                }
                                else if (initialTab == 3) {
                                  switch (player.role) {
                                    case StringConstant.oFRole1:
                                    case StringConstant.oFRole2:
                                    case StringConstant.oFRole3:
                                    case StringConstant.oFRole4:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.pRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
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
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.cRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                    //print('Unknown role: ${player.role}');
                                  }
                                }
                                else if (initialTab == 4) {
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
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.allRounderRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                      break;
                                    case StringConstant.riderRole:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          upcomingMatchData.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          upcomingMatchData.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      allrounderList.add(player);
                                    //print('Unknown role: ${player.role}');
                                  }
                                }
                              }
                              return CustomSelectTeamCard(
                                index: index,
                                selectTeam: (String teamId) {
                                  //print('team id $teamId');
                                  selectTeamName = '${index + 1}';
                                  context
                                      .read<MyteamCubit>()
                                      .selectTeam(teamId);
                                },
                                length: contestData.perUserTeams,
                                teamData: teamModel?.data?[index] ?? TeamData(),
                                upcomingMatchData: upcomingMatchData,
                                team1PlayerCount: team1PlayerCount.toString(),
                                team2PlayerCount: team2PlayerCount.toString(),
                                wkCount: wkList.length,
                                arCount: allrounderList.length,
                                bowlCount: bowlingList.length,
                                batCount: batsmanList.length,
                                alreadyJoined: alreadyJoined,
                                alreadyJoinedText: 'Already Joined',
                                isMultipleTeam: isMultipleTeam,
                                radioValue: selectTeamId ?? '',
                                checkBoxValue: selectedTeamList
                                    .contains(teamModel?.data?[index].sId),
                                selectTeamList: selectedTeamList,
                                alreadyJoinedCount: joinCount,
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
                                            teamModel?.data?[index].players ??
                                                [],
                                        upcomingMatchModel: upcomingMatchData,
                                        userName: userName ?? '',
                                        wkList: wkList,
                                        batterList: batsmanList,
                                        bowlerList: bowlingList,
                                        allRoundList: allrounderList,
                                        captainId: teamModel?.data?[index]
                                                .captain?.playerId ??
                                            '',
                                        viceCaptainId: teamModel?.data?[index]
                                                .viceCaptain?.playerId ??
                                            '',
                                        showPoints: false,
                                        teamId: '',
                                        backupPlayer:
                                            teamModel?.data?[index].backups ??
                                                [],
                                        teamName: teamModel
                                                ?.data?[index].userTeamName ??
                                            '',
                                        totalPoints: teamModel
                                                ?.data?[index].totalPoints
                                                .toString() ??
                                            '0',
                                        editTap: () {
                                          pop(context);
                                          callNextScreen(context,
                                              AppRoute.createTeamTabPage,
                                              argument: {
                                                'matchId': teamModel
                                                    ?.data?[index].matchId,
                                                'contestId': '',
                                                'teamId':
                                                    teamModel?.data?[index].sId,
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
                            })),
                          )),
                          Container(
                            padding: const EdgeInsets.fromLTRB(13, 8, 13, 8),
                            decoration: BoxDecoration(
                                border: Border(
                                    top: BorderSide(
                                        color: arrowBackground, width: 1))),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      'Join With',
                                      style: TextThemeFile.activeText10Poppins(
                                          context),
                                    ),
                                    Text(
                                      (selectTeamId == '' ||
                                              selectTeamId == null)
                                          ? '-'
                                          : isMultipleTeam
                                              ? '${selectedTeamList.length} Team'
                                              : 'Team $selectTeamName',
                                      style: TextThemeFile.black12BoldPoppins(
                                          context),
                                    )
                                  ],
                                )),
                                CustomButton(
                                    title: '',
                                    titleWidget: Text(
                                      'Join',
                                      style: selectedTeamList.isEmpty
                                          ? TextThemeFile.black14SemiBold(
                                              context)
                                          : TextThemeFile.white14Bold(context),
                                    ),
                                    onPress: () async {
                                      if (selectedTeamList.isNotEmpty && state is! MyteamLoading) {
                                        // String? balance =
                                        //     await AppPreference.getString(
                                        //         StringConstant.balance);
                                        // double totalDebitAmount =
                                        //     selectedTeamList.length.toDouble() *
                                        //         double.parse(
                                        //             contestData.entryFee ??
                                        //                 '0');

                                        if (isFromPrivate) {
                                          // if (kDebugMode) {
                                          //   print('here back ');
                                          // }
                                          Map<String, dynamic> data = {
                                            'upcomingMatchData':
                                                upcomingMatchData,
                                            'teamIds': selectedTeamList
                                          };
                                          Navigator.pop(context, data);
                                        } else {
                                          Navigator.of(context)
                                              .pushAndRemoveUntil(
                                                  MaterialPageRoute(
                                                      builder: (context) =>
                                                          ContestTabView(
                                                            index: 0,
                                                            upcomingMatchModel:
                                                                upcomingMatchData,
                                                            isOpenJoinContest:
                                                                true,
                                                            contestId:
                                                                contestData
                                                                        .sId ??
                                                                    '',
                                                            contestEntryAmount:
                                                                contestData
                                                                    .entryFee,
                                                            teamIds:
                                                                selectedTeamList,
                                                          )),
                                                  (Route<dynamic> route) =>
                                                      route.isFirst);
                                        }

                                      }
                                    },
                                    bgColor: selectedTeamList.isEmpty
                                        ? activeText
                                        : green,
                                    borderRadius: 8,
                                    padding:
                                        const EdgeInsets.fromLTRB(12, 8, 12, 8),
                                    textStyle:
                                        TextThemeFile.white14Bold(context))
                              ],
                            ),
                          )
                        ],
                      ));
          },
        ),
      ),
    );
  }
}
