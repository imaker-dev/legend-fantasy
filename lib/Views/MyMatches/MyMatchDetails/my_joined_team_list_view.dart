import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_my_joined_team_card.dart';
import 'package:fantasy_app/Custom/custom_team_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/guru_team_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/myteam_bloc/myteam_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';

class MyJoinedTeamListView extends StatefulWidget {
  final TabController? tabController;
  final String from;
  final UpcomingMatchData upcomingMatchModel;

  const MyJoinedTeamListView(
      {super.key,
      required this.upcomingMatchModel,
      required this.from,
      this.tabController});

  @override
  State<MyJoinedTeamListView> createState() => _MyJoinedTeamListViewState();
}

class _MyJoinedTeamListViewState extends State<MyJoinedTeamListView> {
  MyTeamRepo myteamRepo = MyTeamRepo();

  TeamModel? teamModel;
  GuruTeamModel? guruTeamModel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyteamCubit(myteamRepo),
      child: BlocListener<MyteamCubit, MyteamState>(
        listener: (context, state) {
          if (state is MyteamApiCalling) {
            context
                .read<MyteamCubit>()
                .getMyTeam(widget.upcomingMatchModel.matchId ?? '');
          }
          if (state is MyteamSucess) {
            teamModel = state.teamModel;
            if (teamModel?.data?.isEmpty ?? false) {
              context
                  .read<MyteamCubit>()
                  .getGuruTeam(widget.upcomingMatchModel.matchId ?? '');
            }
          }
          if (state is MyteamGuruTeamSucess) {
            guruTeamModel = state.guruTeamModel;
          }
          if (state is MyteamFailure) {
            showTopSnackBar(context, state.error, errorToast);
            // showToast(state.error, errorToast);
          }
        },
        child: BlocBuilder<MyteamCubit, MyteamState>(
          builder: (context, state) {
            if (state is MyteamInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<MyteamCubit>().callApi();
              context.read<MyteamCubit>().initializeSocketMyTeamPoints(
                  widget.upcomingMatchModel.matchId.toString());
            }
            return (state is MyteamLoading) || (state is MyteamInitial)
                ? CustomLoaderSkeleton(
                    widget: Container(
                      // padding: EdgeInsets.all(4),
                      height: 140,
                      decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8),
                          color: white.withOpacity(0.2)),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 25,
                            decoration: const BoxDecoration(
                                color: devinderColor,
                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(8),
                                    topLeft: Radius.circular(8))),
                          ),
                          sb(2),
                          Container(
                            padding: const EdgeInsets.only(top: 1, bottom: 1),
                            decoration:
                                const BoxDecoration(color: devinderColor),
                          ),
                          Container(
                            margin: const EdgeInsets.only(
                                left: 16, right: 16, top: 4, bottom: 4),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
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
                                      height: 50,
                                      width: 50,
                                      color: devinderColor,
                                    ),
                                    sbw(15),
                                    Container(
                                      height: 50,
                                      width: 50,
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
                            margin: const EdgeInsets.only(left: 16, right: 16),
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
                : (teamModel?.data?.isNotEmpty ?? false)
                    ? Container(
                        margin:
                            const EdgeInsets.only(left: 16, right: 16, top: 0),
                        child: Column(
                          children: [
                            Expanded(
                              child: SingleChildScrollView(
                                child: Column(
                                  children: List.generate(
                                      teamModel?.data?.length ?? 0, (index) {
                                    List<Players> allPlayers =
                                        teamModel?.data?[index].players ?? [];
                                    List<Players> wkList = [];
                                    List<Players> allRounderList = [];
                                    List<Players> batsmanList = [];
                                    List<Players> bowlingList = [];
                                    int team1PlayerCount = 0;
                                    int team2PlayerCount = 0;
                                    double creditCount = 100;
                                    for (var player in allPlayers) {
                                      double playerCredit = double.parse(
                                          player.credits.toString());
                                      if (initialTab == 0) {
                                        switch (player.role) {
                                          case StringConstant.wkRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              team1PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              team2PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            }
                                            wkList.add(player);
                                            break;
                                          case StringConstant.allRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                            break;
                                          case StringConstant.batRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            batsmanList.add(player);
                                            break;
                                          case StringConstant.bowlRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            bowlingList.add(player);
                                            break;
                                          default:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                          //print('Unknown role: ${player.role}');
                                        }
                                      } else if (initialTab == 1) {
                                        switch (player.role) {
                                          case StringConstant.gkRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              team1PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              team2PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            }
                                            wkList.add(player);
                                            break;
                                          case StringConstant.midRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                            break;
                                          case StringConstant.forRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            batsmanList.add(player);
                                            break;
                                          case StringConstant.defRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            bowlingList.add(player);
                                            break;
                                          default:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                          //print('Unknown role: ${player.role}');
                                        }
                                      } else if (initialTab == 2) {
                                        switch (player.role) {
                                          case StringConstant.guardRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              team1PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              team2PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            }
                                            wkList.add(player);
                                            break;
                                          case StringConstant.forRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                            break;
                                          case StringConstant.centerRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            batsmanList.add(player);
                                            break;
                                          default:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                          //print('Unknown role: ${player.role}');
                                        }
                                      } else if (initialTab == 3) {
                                        switch (player.role) {
                                          case StringConstant.oFRole1:
                                          case StringConstant.oFRole2:
                                          case StringConstant.oFRole3:
                                          case StringConstant.oFRole4:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              team1PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              team2PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            }
                                            wkList.add(player);
                                            break;
                                          case StringConstant.pRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                            break;

                                          case StringConstant.iFRole1:
                                          case StringConstant.iFRole2:
                                          case StringConstant.iFRole3:
                                          case StringConstant.iFRole4:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            batsmanList.add(player);
                                            break;
                                          case StringConstant.cRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            bowlingList.add(player);
                                            break;
                                          default:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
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
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              team1PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              team2PlayerCount++;
                                              creditCount =
                                                  creditCount - playerCredit;
                                            }
                                            wkList.add(player);
                                            break;
                                          case StringConstant.allRounderRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                            break;
                                          case StringConstant.riderRole:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            batsmanList.add(player);
                                            break;
                                          default:
                                            if (player.teamId ==
                                                widget.upcomingMatchModel.team1
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team1PlayerCount++;
                                            } else if (player.teamId ==
                                                widget.upcomingMatchModel.team2
                                                    ?.teamId
                                                    .toString()) {
                                              creditCount =
                                                  creditCount - playerCredit;
                                              team2PlayerCount++;
                                            }
                                            allRounderList.add(player);
                                          //print('Unknown role: ${player.role}');
                                        }
                                      }
                                    }

                                    return CustomMyJoinedTeamCard(
                                      userName: teamModel
                                              ?.data?[index].userTeamName ??
                                          '',
                                      team1Name: widget.upcomingMatchModel.team1
                                              ?.teamSName ??
                                          '',
                                      team2Name: widget.upcomingMatchModel.team2
                                              ?.teamSName ??
                                          '',
                                      contestId: '',
                                      points: teamModel
                                              ?.data?[index].totalPoints
                                              .toString() ??
                                          '0',
                                      wkCount: '${wkList.length}',
                                      batCount: '${batsmanList.length}',
                                      arCount: '${allRounderList.length}',
                                      bowlCount: '${bowlingList.length}',
                                      captainName: teamModel?.data?[index]
                                              .captain?.nickName ??
                                          '',
                                      captainImageURL: teamModel
                                              ?.data?[index].captain?.image ??
                                          ImagePathConstant.networkImage2,
                                      viceCaptainName: teamModel?.data?[index]
                                              .viceCaptain?.nickName ??
                                          '',
                                      viceCaptainImageUrl: teamModel
                                              ?.data?[index]
                                              .viceCaptain
                                              ?.image ??
                                          ImagePathConstant.networkImage2,
                                      shareClick: () {
                                        shareTeam(
                                            userTeamName?.toUpperCase() ?? '',
                                            "${widget.upcomingMatchModel.team1?.teamName ?? ''} VS  ${widget.upcomingMatchModel.team2?.teamName ?? ''}",
                                            teamModel?.data?[index].sId ?? '');
                                      },
                                      editClick: () {
                                        callNextScreen(
                                            context, AppRoute.createTeamTabPage,
                                            argument: {
                                              'matchId': teamModel
                                                  ?.data?[index].matchId,
                                              'contestId': '',
                                              'teamId':
                                                  teamModel?.data?[index].sId,
                                              'amount': 0,
                                              'upcomingmatchModel':
                                                  widget.upcomingMatchModel,
                                              'mode': 'edit'
                                            });
                                      },
                                      editVisible: (widget.from ==
                                              StringConstant.upcoming)
                                          ? true
                                          : false,
                                      team1Count: team1PlayerCount.toString(),
                                      team2Count: team2PlayerCount.toString(),
                                      onTap: () async {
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
                                              creditCount:
                                                  creditCount.toString(),
                                              contestId: '',
                                              playerList: teamModel
                                                      ?.data?[index].players ??
                                                  [],
                                              upcomingMatchModel:
                                                  widget.upcomingMatchModel,
                                              userName: userTeamName ?? '',
                                              wkList: wkList,
                                              batterList: batsmanList,
                                              bowlerList: bowlingList,
                                              allRoundList: allRounderList,
                                              captainId: teamModel?.data?[index]
                                                      .captain?.playerId ??
                                                  '',
                                              viceCaptainId: teamModel
                                                      ?.data?[index]
                                                      .viceCaptain
                                                      ?.playerId ??
                                                  '',
                                              showPoints: (widget.from ==
                                                      StringConstant.upcoming)
                                                  ? false
                                                  : true,
                                              teamId:
                                                  teamModel?.data?[index].sId ??
                                                      '',
                                              backupPlayer: teamModel
                                                      ?.data?[index].backups ??
                                                  [],
                                              teamName: teamModel?.data?[index]
                                                      .userTeamName ??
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
                                                          ?.data?[index]
                                                          .matchId,
                                                      'contestId': '',
                                                      'teamId': teamModel
                                                          ?.data?[index].sId,
                                                      'amount': 0,
                                                      'upcomingmatchModel': widget
                                                          .upcomingMatchModel,
                                                      'mode': 'edit'
                                                    });
                                              },
                                              sportTab: initialTab,
                                              shareTap: () {
                                                shareTeam(
                                                    userTeamName
                                                            ?.toUpperCase() ??
                                                        '',
                                                    "${widget.upcomingMatchModel.team1?.teamName ?? ''} VS  ${widget.upcomingMatchModel.team2?.teamName ?? ''}",
                                                    teamModel?.data?[index]
                                                            .sId ??
                                                        '');
                                              },
                                            );
                                          },
                                        );
                                      },
                                      teamId: teamModel?.data?[index].sId ?? '',
                                      captainId: teamModel?.data?[index].captain
                                              ?.playerId ??
                                          '',
                                      viceCaptainId: teamModel?.data?[index]
                                              .viceCaptain?.playerId ??
                                          '',
                                      backupTap: () {
                                        callNextScreen(
                                            context, AppRoute.addBackup,
                                            argument: {
                                              'upcomingMatchData':
                                                  widget.upcomingMatchModel,
                                              'teamId':
                                                  teamModel?.data?[index].sId ??
                                                      ''
                                            });
                                      },
                                    );
                                  }),
                                ),
                              ),
                            ),
                            if (widget.from == StringConstant.upcoming)
                              Container(
                                margin: const EdgeInsets.only(top: 12),
                                padding:
                                    const EdgeInsets.fromLTRB(16, 8, 16, 8),
                                width: deviceWidth(context),
                                //decoration: const BoxDecoration(color: white),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    InkWell(
                                      onTap: () async {
                                        callNextScreen(
                                            context, AppRoute.createTeamTabPage,
                                            argument: {
                                              'matchId': widget
                                                  .upcomingMatchModel.matchId,
                                              'contestId': '',
                                              'teamId': '',
                                              'amount': 0,
                                              'upcomingmatchModel':
                                                  widget.upcomingMatchModel,
                                              'mode': 'add'
                                            });
                                      },
                                      child: Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            16, 8, 16, 8),
                                        decoration: const BoxDecoration(
                                            color: black,
                                            borderRadius: BorderRadius.only(
                                                topRight: Radius.circular(25),
                                                topLeft: Radius.circular(25),
                                                bottomLeft: Radius.circular(25),
                                                bottomRight:
                                                    Radius.circular(25))),
                                        child: Row(
                                          children: [
                                            Container(
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(25),
                                                  border: Border.all(
                                                      color: white, width: 2)),
                                              child: const Icon(
                                                Icons.add,
                                                color: white,
                                                size: 15,
                                              ),
                                            ),
                                            sbw(8),
                                            Text(
                                              LocalizationService()
                                                  .getString('createTeam',
                                                      StringConstant.createTeam)
                                                  .toUpperCase(),
                                              style: TextThemeFile
                                                  .white12w600Poppins(context),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              )
                            /*Container(
                              margin: const EdgeInsets.only(
                                  top: 27, bottom: 27),
                              decoration: BoxDecoration(
                                  color: winnerCardBg,
                                  borderRadius: BorderRadius.circular(8)),
                              child: ListTile(
                                title: Text(
                                  StringConstant.makeMoreTeamUsingGuru,
                                  style: TextThemeFile.orange12Poppins(
                                      context),
                                ),
                                leading: SizedBox(
                                    height: getHeight(30, context),
                                    width: getWidth(30, context),
                                    child: Image.asset(ImagePathConstant
                                        .guruGoldMedalImage)),
                                trailing: const Icon(
                                  Icons.arrow_forward_ios,
                                  color: guruTagLineFontColor,
                                  size: 15,
                                ),
                              ),
                            )*/
                          ],
                        ),
                      )
                    : Container(
                        alignment: Alignment.center,
                        decoration: const BoxDecoration(color: white),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Expanded(
                              child: Column(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Image.asset(
                                    ImagePathConstant.noTeamSelectImage,
                                    fit: BoxFit.fill,
                                  ),
                                  Container(
                                      margin: const EdgeInsets.only(
                                          left: 16,
                                          right: 16,
                                          top: 16,
                                          bottom: 22),
                                      child: Text(
                                        LocalizationService().getString(
                                            'noCreateTeamDescription',
                                            StringConstant
                                                .noCreateTeamDescription),
                                        textAlign: TextAlign.center,
                                        style:
                                            TextThemeFile.activeText10Poppins(
                                                context),
                                      )),
                                  Container(
                                    margin: const EdgeInsets.only(bottom: 40),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        CustomButton(
                                          title: LocalizationService()
                                              .getString('createTeam',
                                                  StringConstant.createTeam)
                                              .toUpperCase(),
                                          onPress: () {
                                            callNextScreen(context,
                                                AppRoute.createTeamTabPage,
                                                argument: {
                                                  'matchId': widget
                                                      .upcomingMatchModel
                                                      .matchId,
                                                  'contestId': '',
                                                  'teamId': '',
                                                  'amount': 0,
                                                  'upcomingmatchModel':
                                                      widget.upcomingMatchModel,
                                                  'mode': 'add'
                                                });
                                            /*callNextScreen(
                                            context,
                                            const CreateTeamTabView(
                                                matchId: '121',
                                                contestId: '121',
                                                teamId: ''));*/
                                          },
                                          padding: const EdgeInsets.fromLTRB(
                                              24, 8, 24, 8),
                                          margin: EdgeInsets.zero,
                                          bgColor: green,
                                          //height: getHeight(40, context),
                                          //width: getWidth(deviceWidth(context) * 0.4, context),
                                          borderRadius: 68,
                                          textStyle:
                                              TextThemeFile.white12w600Poppins(
                                                  context),
                                        ),
                                        /*sbw(16),
                                  CustomButton(
                                    title: '',
                                    titleWidget: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.center,
                                      children: [
                                        SizedBox(
                                            height: getHeight(25, context),
                                            width: getWidth(25, context),
                                            child: SvgPicture.asset(
                                              ImagePathConstant.lineUpImage,
                                              color: black,
                                            )),
                                        sbw(5),
                                        Text(
                                          StringConstant.lineUp
                                              .toUpperCase(),
                                          style: TextThemeFile.black12Bold(
                                              context),
                                        )
                                      ],
                                    ),
                                    onPress: () {},
                                    padding: const EdgeInsets.fromLTRB(
                                        16, 0, 16, 0),
                                    margin: EdgeInsets.zero,
                                    bgColor: transparent,
                                    height: getHeight(40, context),
                                    // width: getWidth(deviceWidth(context) * 0.35, context),
                                    borderRadius: 68,
                                    textStyle:
                                        TextThemeFile.white12MediumPoppins(
                                            context),
                                    borderColor: blackBg,
                                    borderWith: 0.8,
                                  )*/
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            if (guruTeamModel?.data?.isNotEmpty ?? false)
                              Container(
                                padding: const EdgeInsets.only(bottom: 16),
                                decoration:
                                    BoxDecoration(color: inviteBackground),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Container(
                                      padding: const EdgeInsets.all(16),
                                      child: Row(
                                        children: [
                                          Expanded(
                                              child: Text(
                                            LocalizationService().getString(
                                                'pickUpFromGuruTeam',
                                                StringConstant
                                                    .pickUpFromGuruTeam),
                                            style:
                                                TextThemeFile.black16SemiBold(
                                                    context),
                                          )),
                                          InkWell(
                                              onTap: () {
                                                widget.tabController
                                                    ?.animateTo(3);
                                              },
                                              child: Text(
                                                LocalizationService().getString(
                                                    'viewAll',
                                                    StringConstant.viewAll),
                                                style: TextThemeFile
                                                    .activeText14MediumPoppins(
                                                        context),
                                              )),
                                          sbw(3),
                                          const Icon(
                                            Icons.arrow_forward_ios,
                                            color: blackBg,
                                            size: 12,
                                          )
                                        ],
                                      ),
                                    ),
                                    SingleChildScrollView(
                                      padding: const EdgeInsets.only(
                                          left: 16, right: 16),
                                      scrollDirection: Axis.horizontal,
                                      child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: List.generate(
                                              guruTeamModel?.data?.length ?? 0,
                                              (index) {
                                            List<Players> allPlayers =
                                                guruTeamModel?.data?[index]
                                                        .teams?.first.players ??
                                                    [];
                                            List<Players> wkList = [];
                                            List<Players> allRounderList = [];
                                            List<Players> batsmanList = [];
                                            List<Players> bowlingList = [];
                                            int team1PlayerCount = 0;
                                            int team2PlayerCount = 0;
                                            double creditCount = 100;
                                            for (var player in allPlayers) {
                                              double playerCredit =
                                                  double.parse(player.credits
                                                      .toString());
                                              if (initialTab == 0) {
                                                switch (player.role) {
                                                  case StringConstant.wkRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                    break;
                                                  case StringConstant.batRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                  //print('Unknown role: ${player.role}');
                                                }
                                              } else if (initialTab == 1) {
                                                switch (player.role) {
                                                  case StringConstant.gkRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                    break;
                                                  case StringConstant.forRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                  //print('Unknown role: ${player.role}');
                                                }
                                              } else if (initialTab == 2) {
                                                switch (player.role) {
                                                  case StringConstant.guardRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      team2PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    }
                                                    wkList.add(player);
                                                    break;
                                                  case StringConstant.forRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                    break;
                                                  case StringConstant
                                                        .centerRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                  // print('Unknown role: ${player.role}');
                                                }
                                              } else if (initialTab == 3) {
                                                switch (player.role) {
                                                  case StringConstant.oFRole1:
                                                  case StringConstant.oFRole2:
                                                  case StringConstant.oFRole3:
                                                  case StringConstant.oFRole4:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      team2PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    }
                                                    wkList.add(player);
                                                    break;
                                                  case StringConstant.pRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                    break;

                                                  case StringConstant.iFRole1:
                                                  case StringConstant.iFRole2:
                                                  case StringConstant.iFRole3:
                                                  case StringConstant.iFRole4:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    batsmanList.add(player);
                                                    break;
                                                  case StringConstant.cRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    batsmanList.add(player);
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      team1PlayerCount++;
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                    break;
                                                  case StringConstant.riderRole:
                                                    if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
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
                                                        widget
                                                            .upcomingMatchModel
                                                            .team1
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team1PlayerCount++;
                                                    } else if (player.teamId ==
                                                        widget
                                                            .upcomingMatchModel
                                                            .team2
                                                            ?.teamId
                                                            .toString()) {
                                                      creditCount =
                                                          creditCount -
                                                              playerCredit;
                                                      team2PlayerCount++;
                                                    }
                                                    allRounderList.add(player);
                                                }
                                              }
                                            }
                                            return Container(
                                              margin: const EdgeInsets.only(
                                                  right: 16),
                                              padding: const EdgeInsets.only(
                                                  left: 8,
                                                  right: 8,
                                                  bottom: 8,
                                                  top: 8),
                                              width: deviceWidth(context) * 0.8,
                                              decoration: BoxDecoration(
                                                color: white,
                                                borderRadius:
                                                    BorderRadius.circular(8),
                                                border: Border.all(
                                                    color: arrowBackground,
                                                    width: 1),
                                              ),
                                              child: Column(
                                                children: [
                                                  Row(
                                                    children: [
                                                      Container(
                                                        height: 35,
                                                        width: 35,
                                                        decoration: BoxDecoration(
                                                            color: white,
                                                            shape:
                                                                BoxShape.circle,
                                                            border: Border.all(
                                                                color:
                                                                    myMatchCardBg,
                                                                width: 2)),
                                                        child: CircleAvatar(
                                                          radius: 25,
                                                          backgroundImage:
                                                              NetworkImage(
                                                            guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .profilePhoto ??
                                                                ImagePathConstant
                                                                    .networkImage2,
                                                          ),
                                                        ),
                                                      ),
                                                      sbw(3),
                                                      Expanded(
                                                        child: Column(
                                                          mainAxisAlignment:
                                                              MainAxisAlignment
                                                                  .center,
                                                          crossAxisAlignment:
                                                              CrossAxisAlignment
                                                                  .start,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Text(
                                                                    guruTeamModel
                                                                            ?.data?[
                                                                                index]
                                                                            .name ??
                                                                        '',
                                                                    style: TextThemeFile
                                                                        .black14SemiBoldPoppins(
                                                                            context)),
                                                                sbw(5),
                                                                SizedBox(
                                                                    height: getHeight(
                                                                        20,
                                                                        context),
                                                                    width: getWidth(
                                                                        20,
                                                                        context),
                                                                    child: Image
                                                                        .asset(
                                                                      ImagePathConstant
                                                                          .userVerifiedImage,
                                                                      fit: BoxFit
                                                                          .contain,
                                                                    ))
                                                              ],
                                                            ),
                                                            sb(6),
                                                          ],
                                                        ),
                                                      ),
                                                      if (guruTeamModel
                                                              ?.data?[index]
                                                              .guruPoints !=
                                                          '0')
                                                        Row(
                                                          children: [
                                                            SizedBox(
                                                                height: 20,
                                                                width: 20,
                                                                child:
                                                                    Image.asset(
                                                                  ImagePathConstant
                                                                      .guruGoldMedalImage,
                                                                  fit: BoxFit
                                                                      .contain,
                                                                )),
                                                            sbw(5),
                                                            Text(
                                                                guruTeamModel
                                                                        ?.data?[
                                                                            index]
                                                                        .guruPoints
                                                                        .toString() ??
                                                                    '',
                                                                style: TextThemeFile
                                                                    .black16BoldPoppins(
                                                                        context))
                                                          ],
                                                        )
                                                    ],
                                                  ),
                                                  sb(8),
                                                  InkWell(
                                                    onTap: () {
                                                      showModalBottomSheet(
                                                        backgroundColor:
                                                            transparent,
                                                        context: context,
                                                        isScrollControlled:
                                                            true,
                                                        useSafeArea: true,
                                                        constraints:
                                                            const BoxConstraints(
                                                                maxWidth: double
                                                                    .infinity),
                                                        builder: (BuildContext
                                                            context) {
                                                          return CreateTeamBottomSheet(
                                                            team1SelectPlayerCount:
                                                                team1PlayerCount
                                                                    .toString(),
                                                            team2SelectPlayerCount:
                                                                team2PlayerCount
                                                                    .toString(),
                                                            creditCount:
                                                                creditCount
                                                                    .toString(),
                                                            contestId: '',
                                                            playerList: guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .teams
                                                                    ?.first
                                                                    .players ??
                                                                [],
                                                            upcomingMatchModel:
                                                                widget
                                                                    .upcomingMatchModel,
                                                            userName:
                                                                guruTeamModel
                                                                        ?.data?[
                                                                            index]
                                                                        .name ??
                                                                    '',
                                                            wkList: wkList,
                                                            batterList:
                                                                batsmanList,
                                                            bowlerList:
                                                                bowlingList,
                                                            allRoundList:
                                                                allRounderList,
                                                            captainId: guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .teams
                                                                    ?.first
                                                                    .captain
                                                                    ?.playerId ??
                                                                '',
                                                            viceCaptainId: guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .teams
                                                                    ?.first
                                                                    .viceCaptain
                                                                    ?.playerId ??
                                                                '',
                                                            showPoints: (widget
                                                                        .from ==
                                                                    StringConstant
                                                                        .upcoming)
                                                                ? false
                                                                : true,
                                                            teamId: '',
                                                            backupPlayer:
                                                                guruTeamModel
                                                                        ?.data?[
                                                                            index]
                                                                        .teams
                                                                        ?.first
                                                                        .backups ??
                                                                    [],
                                                            teamName: guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .teams
                                                                    ?.first
                                                                    .userTeamName ??
                                                                '',
                                                            totalPoints: '0',
                                                            guruPoints:
                                                                guruTeamModel
                                                                    ?.data?[
                                                                        index]
                                                                    .guruPoints,
                                                            editTap: () {
                                                              pop(context);
                                                            },
                                                            sportTab:
                                                                initialTab,
                                                          );
                                                        },
                                                      );
                                                    },
                                                    child: Container(
                                                      decoration: BoxDecoration(
                                                          boxShadow: [
                                                            BoxShadow(
                                                                color: transparent
                                                                    .withOpacity(
                                                                        0.15),
                                                                blurRadius: 6.0,
                                                                offset:
                                                                    const Offset(
                                                                        0, 2)),
                                                          ]),
                                                      child: Column(
                                                        children: [
                                                          Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 8,
                                                                    bottom: 8,
                                                                    left: 16,
                                                                    right: 16),
                                                            decoration:
                                                                BoxDecoration(
                                                                    borderRadius: const BorderRadius
                                                                        .only(
                                                                        topLeft:
                                                                            Radius.circular(
                                                                                8),
                                                                        topRight:
                                                                            Radius.circular(8)),
                                                                    image: DecorationImage(
                                                                        image: AssetImage(
                                                                          (initialTab == 2)
                                                                              ? ImagePathConstant.basketballTeamCardBackgroundImage
                                                                              : (initialTab == 4)
                                                                                  ? ImagePathConstant.kabaddiTeamCardBackgroundImage
                                                                                  : ImagePathConstant.teamCardBackgroundImage,
                                                                        ),
                                                                        fit: BoxFit.fill)),
                                                            child: Column(
                                                              children: [
                                                                Row(
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .spaceBetween,
                                                                  children: [
                                                                    Row(
                                                                        mainAxisAlignment:
                                                                            MainAxisAlignment
                                                                                .center,
                                                                        crossAxisAlignment:
                                                                            CrossAxisAlignment.center,
                                                                        children: [
                                                                          CustomTeamCaptainCard(
                                                                            roundBgColor:
                                                                                blackBg,
                                                                            roundBorderColor:
                                                                                white,
                                                                            captainTypeLetter: (initialTab == 2)
                                                                                ? StringConstant.pp
                                                                                : StringConstant.c,
                                                                            playerName:
                                                                                guruTeamModel?.data?[index].teams?.first.captain?.nickName ?? '',
                                                                            playerNameCardBgColor:
                                                                                blackBg,
                                                                            playerImageUrl:
                                                                                ImagePathConstant.networkImage2,
                                                                            playerNameFontColor:
                                                                                white,
                                                                            playerNameFontSize:
                                                                                ResponsiveUtil.textSize(context, 12),
                                                                            playerNameFontWeight:
                                                                                FontWeight.w500,
                                                                            captainTypeLetterColor:
                                                                                white,
                                                                            playerCardHeight:
                                                                                35,
                                                                            playerPoints:
                                                                                '',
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
                                                                            //         playerList: guruTeamModel?.data?[index].teams?.first.players ?? [],
                                                                            //         upcomingMatchModel:
                                                                            //         widget.upcomingMatchModel,
                                                                            //         userName: guruTeamModel?.data?[index].name ?? '',
                                                                            //         wkList: wkList,
                                                                            //         batterList: batsmanList,
                                                                            //         bowlerList: bowlingList,
                                                                            //         allRoundList: allRounderList, captainId: guruTeamModel?.data?[index].teams?.first.captain?.playerId ??'',
                                                                            //         viceCaptainId: guruTeamModel?.data?[index].teams?.first.viceCaptain?.playerId ??'',
                                                                            //         showPoints: (widget.from == StringConstant.upcoming)?false:true,
                                                                            //         teamId: '',
                                                                            //         backupPlayer: guruTeamModel?.data?[index].teams?.first.backups??[],
                                                                            //         teamName:guruTeamModel?.data?[index].teams?.first.userTeamName??'',
                                                                            //         totalPoints:'0' ,
                                                                            //         editTap: (){
                                                                            //           pop(context);
                                                                            //         }, sportTab: initialTab,
                                                                            //       );
                                                                            //     },
                                                                            //   );
                                                                            // },
                                                                            credit:
                                                                                '',
                                                                          ),
                                                                          sbw(10),
                                                                          CustomTeamCaptainCard(
                                                                            roundBgColor:
                                                                                blackBg,
                                                                            roundBorderColor:
                                                                                white,
                                                                            captainTypeLetter: (initialTab == 2)
                                                                                ? StringConstant.sp
                                                                                : StringConstant.vc,
                                                                            playerName:
                                                                                guruTeamModel?.data?[index].teams?.first.viceCaptain?.nickName ?? '',
                                                                            playerNameCardBgColor:
                                                                                white,
                                                                            playerImageUrl:
                                                                                ImagePathConstant.networkImage2,
                                                                            playerNameFontColor:
                                                                                blackBg,
                                                                            playerNameFontSize:
                                                                                ResponsiveUtil.textSize(context, 12),
                                                                            playerNameFontWeight:
                                                                                FontWeight.w500,
                                                                            captainTypeLetterColor:
                                                                                white,
                                                                            playerCardHeight:
                                                                                35,
                                                                            playerPoints:
                                                                                '',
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
                                                                            //         playerList: guruTeamModel?.data?[index].teams?.first.players ?? [],
                                                                            //         upcomingMatchModel:
                                                                            //         widget.upcomingMatchModel,
                                                                            //         userName: guruTeamModel?.data?[index].name ?? '',
                                                                            //         wkList: wkList,
                                                                            //         batterList: batsmanList,
                                                                            //         bowlerList: bowlingList,
                                                                            //         allRoundList: allRounderList, captainId: guruTeamModel?.data?[index].teams?.first.captain?.playerId ??'',
                                                                            //         viceCaptainId: guruTeamModel?.data?[index].teams?.first.viceCaptain?.playerId ??'',
                                                                            //         showPoints: (widget.from == StringConstant.upcoming)?false:true,
                                                                            //         teamId: '',
                                                                            //         backupPlayer: guruTeamModel?.data?[index].teams?.first.backups??[],
                                                                            //         teamName:guruTeamModel?.data?[index].teams?.first.userTeamName??'',
                                                                            //         totalPoints:'0' ,
                                                                            //         editTap: (){
                                                                            //           pop(context);
                                                                            //         }, sportTab: initialTab,
                                                                            //       );
                                                                            //     },
                                                                            //   );
                                                                            // },
                                                                            credit:
                                                                                '',
                                                                          ),
                                                                        ]),
                                                                    Column(
                                                                      mainAxisAlignment:
                                                                          MainAxisAlignment
                                                                              .center,
                                                                      crossAxisAlignment:
                                                                          CrossAxisAlignment
                                                                              .center,
                                                                      children: [
                                                                        Row(
                                                                          mainAxisAlignment:
                                                                              MainAxisAlignment.spaceBetween,
                                                                          children: [
                                                                            Column(
                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                              children: [
                                                                                Text('${widget.upcomingMatchModel.team1?.teamSName}', style: TextThemeFile.white10PoppinsRegular(context)),
                                                                                Text(
                                                                                  team1PlayerCount.toString(),
                                                                                  style: TextThemeFile.white16BoldPoppins(context),
                                                                                ),
                                                                              ],
                                                                            ),
                                                                            sbw(16),
                                                                            Column(
                                                                              mainAxisAlignment: MainAxisAlignment.center,
                                                                              children: [
                                                                                Text(
                                                                                  '${widget.upcomingMatchModel.team2?.teamSName}',
                                                                                  style: TextThemeFile.white10PoppinsRegular(context),
                                                                                ),
                                                                                Text(team2PlayerCount.toString(), style: TextThemeFile.white16BoldPoppins(context)),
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
                                                                const EdgeInsets
                                                                    .fromLTRB(0,
                                                                    4, 16, 8),
                                                            decoration: const BoxDecoration(
                                                                color: white,
                                                                borderRadius: BorderRadius.only(
                                                                    bottomRight:
                                                                        Radius.circular(
                                                                            8),
                                                                    bottomLeft:
                                                                        Radius.circular(
                                                                            8))),
                                                            child: Row(
                                                              children: [
                                                                Expanded(
                                                                    child:
                                                                        Column(
                                                                  children: [
                                                                    if (guruTeamModel
                                                                            ?.data?[
                                                                                index]
                                                                            .teams
                                                                            ?.first
                                                                            .guruSelectCount
                                                                            .toString() !=
                                                                        '0')
                                                                      Container(
                                                                          //margin: const EdgeInsets.only(top: 2),
                                                                          padding: const EdgeInsets
                                                                              .fromLTRB(
                                                                              16,
                                                                              3,
                                                                              0,
                                                                              3),
                                                                          alignment: Alignment
                                                                              .centerLeft,
                                                                          decoration:
                                                                              const BoxDecoration(
                                                                            gradient:
                                                                                LinearGradient(begin: Alignment.centerRight, end: Alignment.topLeft, colors: [
                                                                              white,
                                                                              greenGradient1Color
                                                                            ], stops: [
                                                                              0.6,
                                                                              1
                                                                            ]),
                                                                          ),
                                                                          child: RichText(
                                                                              text: TextSpan(children: [
                                                                            TextSpan(
                                                                              text: guruTeamModel?.data?[index].teams?.first.guruSelectCount.toString(),
                                                                              style: TextThemeFile.black12SemiBoldPoppins(context),
                                                                            ),
                                                                            const TextSpan(
                                                                              text: ' ',
                                                                            ),
                                                                            TextSpan(
                                                                              text: StringConstant.timePick,
                                                                              style: TextThemeFile.black12Poppins(context),
                                                                            )
                                                                          ]))),
                                                                  ],
                                                                )),
                                                                CustomButton(
                                                                  title: LocalizationService()
                                                                      .getString(
                                                                          'pickTeam',
                                                                          StringConstant
                                                                              .pickTeam)
                                                                      .toUpperCase(),
                                                                  onPress: () {
                                                                    callNextScreen(
                                                                        context,
                                                                        AppRoute
                                                                            .createTeamTabPage,
                                                                        argument: {
                                                                          'matchId': widget
                                                                              .upcomingMatchModel
                                                                              .matchId,
                                                                          'contestId':
                                                                              '',
                                                                          'teamId':
                                                                              '',
                                                                          'amount':
                                                                              0,
                                                                          'upcomingmatchModel':
                                                                              widget.upcomingMatchModel,
                                                                          'mode':
                                                                              'add',
                                                                          'guruTeamId': guruTeamModel
                                                                              ?.data?[index]
                                                                              .teams
                                                                              ?.first
                                                                              .sId,
                                                                          'teamData': guruTeamModel
                                                                              ?.data?[index]
                                                                              .teams
                                                                              ?.first
                                                                        });
                                                                  },
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .fromLTRB(
                                                                          16,
                                                                          5,
                                                                          16,
                                                                          5),
                                                                  margin:
                                                                      EdgeInsets
                                                                          .zero,
                                                                  bgColor:
                                                                      mainColor,
                                                                  borderRadius:
                                                                      12,
                                                                  textStyle: TextThemeFile
                                                                      .white12BoldPoppins(
                                                                          context),
                                                                )
                                                              ],
                                                            ),
                                                          )
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                            );
                                          })),
                                    )
                                  ],
                                ),
                              )
                          ],
                        ),
                      );
          },
        ),
      ),
    );
  }

  void shareTeam(String teamName, String matchDetails, String teamId) {
    String message = '''
    ${LocalizationService().getString('checkOutTeam', '🏏 Check out my team on Legend11! 🏆')}  
${LocalizationService().getString('teamName', '📋 Team Name:')} $teamName  
${LocalizationService().getString('matchDetails', '🔥 Match:')} $matchDetails  

${LocalizationService().getString('teamPlayers', '💪 Team Players:')} ${ApiConstant.teamShareDeepLink + teamId}

${LocalizationService().getString('challengeShare', 'Think you have what it takes to be the next champion? Join Legend11 now and prove your skills! 🚀')}  

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink} 
${LocalizationService().getString('useReferralCode', 'Don\'t forget to use my referral code for a bonus! 🎉')} 
''';

    Share.share(message,
        subject: LocalizationService()
            .getString('subjectFantasy', 'My Fantasy Team on Legend11'));
  }
  // Future<void> shareTeam(String teamName) async {
  //   await FlutterShare.share(
  //     title: 'Share My Team',
  //     text: 'Here is my Team code: $userTeamName$teamName',
  //     chooserTitle: '',
  //   );
  // }
}
