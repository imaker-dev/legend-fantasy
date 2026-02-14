import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_create_team_player_card.dart';
import 'package:fantasy_app/Custom/custom_create_team_player_credit_card.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/Views/CreateTeam/line_up.dart';
import 'package:fantasy_app/Views/CreateTeam/select_captain_view.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';
import 'package:fantasy_app/main.dart';

class CreateTeam extends StatefulWidget {
  final String contestId;
  final String teamId;
  final String? guruTeamId;
  final TeamData? teamData;
  final int amount;
  final UpcomingMatchData upcomingMatchData;
  final String mode;
  final bool? isFromPrivateContest;

  const CreateTeam(
      {super.key,
      required this.contestId,
      required this.teamId,
      required this.amount,
      required this.upcomingMatchData,
      required this.mode,
      this.isFromPrivateContest,
      this.guruTeamId,
      this.teamData});

  @override
  State<CreateTeam> createState() => _CreateTeamState();
}

class _CreateTeamState extends State<CreateTeam> with TickerProviderStateMixin {
  late TabController tabController;

  int playerCount = 0;
  int team1PlayerCount = 0;
  int team2PlayerCount = 0;

  double creditCount = 100;
  List<Players> selectedPlayer = [];
  List<Players> selectedWkPlayer = [];
  List<Players> selectedBatPlayer = [];
  List<Players> selectedBolPlayer = [];
  List<Players> selectedArPlayer = [];
  List<Players> allRounder = [];
  List<Players> wicketKeeper = [];
  List<Players> batsman = [];
  List<Players> bowler = [];
  List<Players> benchAllRounder = [];
  List<Players> benchWicketKeeper = [];
  List<Players> benchBatsman = [];
  List<Players> benchBowler = [];
  List<Players> unannAllRounder = [];
  List<Players> unannWicketKeeper = [];
  List<Players> unannBatsman = [];
  List<Players> unannBowler = [];
  int allRounderCount = 0;
  int wicketKeeperCount = 0;
  int batsmanCount = 0;
  int bowlerCount = 0;
  int remainingAllRounderCount = 1;
  int remainingWicketKeeperCount = 1;
  int remainingBatsmanCount = 1;
  int remainingBowlerCount = 1;
  List<Players> currentTabPlayer = [];
  List<Players> benchCurrentTabPlayer = [];
  List<Players> unAnnounceCurrentTabPlayer = [];
  bool creditsFilterClick = true;
  bool pointsFilterClick = true;
  CreateTeamRepo createTeamRepo = CreateTeamRepo();
  PlayerModel? playerModel;
  Players captain = Players();
  Players viceCaptain = Players();

  int selectedValue = 3;
  int tabLength = 4;
  String selectedText = LocalizationService()
      .getString('points', StringConstant.points)
      .toUpperCase();

  TeamData teamData = TeamData();
  AnimationController? _controller;
  Animation<double>? _vibrateAnimation;
  bool _limitReached = false;
  List<List<Players>> allTabsAnnouncePlayer = [];
  List<List<Players>> allTabsUnAnnouncePlayer = [];
  List<List<Players>> allTabsBenchPlayer = [];

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    if (initialTab == 0 || initialTab == 1 || initialTab == 3) {
      tabLength = 4;
    } else if (initialTab == 2 || initialTab == 4) {
      tabLength = 3;
    } else {
      tabLength = 0;
    }
    tabController = TabController(vsync: this, length: tabLength);
    tabController.addListener(_handleTabSelection);

    _controller = AnimationController(
      duration: const Duration(milliseconds: 500),
      // Short duration for quick vibration
      vsync: this,
    );

    _vibrateAnimation = Tween<double>(begin: -10.0, end: 10.0)
        .chain(CurveTween(curve: Curves.elasticIn)) // Vibrate effect
        .animate(_controller!);

    // Loop the vibration (forward and reverse)
    _controller!.addStatusListener((status) {
      if (status == AnimationStatus.completed) {
        _controller!.reverse();
      } else if (status == AnimationStatus.dismissed) {
        _controller!.forward();
      }
    });
  }

  void _triggerLimitReachedAnimation() {
    if (!_limitReached) {
      setState(() {
        _limitReached = true; // Show the animation
      });

      // Start the vibration animation
      _controller!.forward();

      // Disable the animation after 2 seconds
      Timer(const Duration(seconds: 2), () {
        _controller!.stop(); // Stop the animation after 2 seconds
        setState(() {
          _limitReached =
              false; // Hide the tagline after stopping the animation
        });
      });
    }
  }

  void _handleTabSelection() {
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    //print('guru team id ${widget.guruTeamId}');
    return Scaffold(
      backgroundColor: white,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: GradientAppBar(
            title: '',
            titleWidget: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  StringConstant.createTeam,
                  style: TextThemeFile.white18BoldKunnari(context),
                ),
                CustomTimer(
                    isShowDeadlineBottomSheet: true,
                    startDate: widget.upcomingMatchData.startDate ?? '0',
                    textStyle: TextThemeFile.white14BoldKunnari(context)),
                /*Text(
                  calculateTimeUntilMatchStart(
                      int.parse(widget.upcomingMatchData.startDate ?? '0')),
                  style: TextThemeFile.white14BoldKunnari(context),
                ),*/
                sb(3)
              ],
            ),
            actions: [
              if (webViewData['createTeamHelp'] != '')
                GestureDetector(
                  onTap: () {
                    callNextScreen(context, AppRoute.webView,
                        argument: {'screenName': '15'});
                  },
                  child: SvgPicture.asset(
                      height: 30,
                      width: 30,
                      ImagePathConstant.question,
                      colorFilter:
                          const ColorFilter.mode(white, BlendMode.srcIn)),
                ),
              sbw(8)
            ],
          )),
      body: BlocProvider(
        create: (context) => CreateTeamCubit(createTeamRepo),
        child: BlocListener<CreateTeamCubit, CreateTeamState>(
          listener: (context, state) {
            if (state is CreateTeamApiCall) {
              context
                  .read<CreateTeamCubit>()
                  .getMatchPlayers(widget.upcomingMatchData.matchId ?? '');
              // context.read<CreateTeamCubit>().getMatchPlayers('103294');
            }
            if (state is CreateTeamApiSucess) {
              playerModel = state.playerModel;
              benchAllRounder = state.benchAllRounder;
              allRounder = state.allRounder;
              wicketKeeper = state.wicketKeeper;
              benchWicketKeeper = state.benchWicketKeeper;
              batsman = state.batsman;
              benchBatsman = state.benchBatsman;
              bowler = state.bowler;
              benchBowler = state.benchBowler;

              unannAllRounder = state.unannAllRounder;
              unannBatsman = state.unannBatsman;
              unannBowler = state.unannBowler;
              unannWicketKeeper = state.unannWicketKeeper;
              /*if (tabController.index == 0) {
                currentTabPlayer = state.wicketKeeper;
                benchCurrentTabPlayer = state.benchWicketKeeper;
                unAnnounceCurrentTabPlayer = state.unannWicketKeeper;
              } else if (tabController.index == 1) {
                currentTabPlayer = state.batsman;
                benchCurrentTabPlayer = state.benchBatsman;
                unAnnounceCurrentTabPlayer = state.unannBatsman;
              } else if (tabController.index == 2) {
                currentTabPlayer = state.allRounder;
                benchCurrentTabPlayer = state.benchAllRounder;
                unAnnounceCurrentTabPlayer = state.unannAllRounder;
              } else if (tabController.index == 3) {
                currentTabPlayer = state.bowler;
                benchCurrentTabPlayer = state.benchBowler;
                unAnnounceCurrentTabPlayer = state.unannBowler;
              }*/
              if (initialTab == 0 ||
                  initialTab == 1 ||
                  initialTab == 2 ||
                  initialTab == 3 ||
                  initialTab == 4) {
                allTabsAnnouncePlayer.add(wicketKeeper);
                allTabsAnnouncePlayer.add(batsman);
                allTabsAnnouncePlayer.add(allRounder);
                allTabsAnnouncePlayer.add(bowler);
                allTabsUnAnnouncePlayer.add(unannWicketKeeper);
                allTabsUnAnnouncePlayer.add(unannBatsman);
                allTabsUnAnnouncePlayer.add(unannAllRounder);
                allTabsUnAnnouncePlayer.add(unannBowler);
                allTabsBenchPlayer.add(benchWicketKeeper);
                allTabsBenchPlayer.add(benchBatsman);
                allTabsBenchPlayer.add(benchAllRounder);
                allTabsBenchPlayer.add(benchBowler);
              } else {
                //print('Unknown Sports');
              }

              if (widget.teamId.isNotEmpty) {
                context.read<CreateTeamCubit>().getTeamUsingId(
                      widget.teamId,
                    );
              }
              if (widget.guruTeamId?.isNotEmpty ?? false) {
                for (var player in widget.teamData?.players ?? []) {
                  if (initialTab == 0) {
                    switch (player.role) {
                      case StringConstant.wkRole:
                        selectedWkPlayer.add(player);
                        wicketKeeperCount = wicketKeeperCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.allRole:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.batRole:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.bowlRole:
                        bowlerCount = bowlerCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      default:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 1) {
                    switch (player.role) {
                      case StringConstant.gkRole:
                        selectedWkPlayer.add(player);
                        wicketKeeperCount = wicketKeeperCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.midRole:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.forRole:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.defRole:
                        selectedBolPlayer.add(player);
                        bowlerCount = bowlerCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      default:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 2) {
                    switch (player.role) {
                      case StringConstant.guardRole:
                        selectedWkPlayer.add(player);
                        wicketKeeperCount = wicketKeeperCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.forRole:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.centerRole:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      default:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 3) {
                    switch (player.role) {
                      case StringConstant.oFRole1:
                      case StringConstant.oFRole2:
                      case StringConstant.oFRole3:
                      case StringConstant.oFRole4:
                        selectedWkPlayer.add(player);
                        wicketKeeperCount = wicketKeeperCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.pRole:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.iFRole1:
                      case StringConstant.iFRole2:
                      case StringConstant.iFRole3:
                      case StringConstant.iFRole4:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.cRole:
                        selectedBolPlayer.add(player);
                        bowlerCount = bowlerCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      default:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  } else if (initialTab == 4) {
                    switch (player.role) {
                      case StringConstant.defenderRole1:
                      case StringConstant.defenderRole2:
                      case StringConstant.defenderRole3:
                      case StringConstant.defenderRole4:
                      case StringConstant.defenderRole5:
                        selectedWkPlayer.add(player);
                        wicketKeeperCount = wicketKeeperCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.allRounderRole:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      case StringConstant.riderRole:
                        selectedBatPlayer.add(player);
                        batsmanCount = batsmanCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                        break;
                      default:
                        selectedArPlayer.add(player);
                        allRounderCount = allRounderCount + 1;
                        if (player.teamId ==
                            widget.upcomingMatchData.team1?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team1PlayerCount++;
                        } else if (player.teamId ==
                            widget.upcomingMatchData.team2?.teamId.toString()) {
                          creditCount =
                              creditCount - player.credits!.toDouble();
                          team2PlayerCount++;
                        }
                      //print('Unknown role: ${player.role}');
                    }
                  }
                }
                selectedPlayer = widget.teamData?.players ?? [];
              }
            }

            if (state is CreateTeamGetTeam) {
              teamData = state.teamModel.data?.first ?? TeamData();

              selectedPlayer = state.teamModel.data?.first.players ?? [];
              captain = state.teamModel.data?.first.captain ?? captain;
              viceCaptain =
                  state.teamModel.data?.first.viceCaptain ?? viceCaptain;
              wicketKeeperCount = state.wkCount;
              bowlerCount = state.bowlerCount;
              allRounderCount = state.allRounderCount;
              batsmanCount = state.battersCount;
              if (wicketKeeperCount > 0) {
                remainingWicketKeeperCount = 0;
              }
              if (bowlerCount > 0) {
                remainingBowlerCount = 0;
              }
              if (batsmanCount > 0) {
                remainingBatsmanCount = 0;
              }
              if (allRounderCount > 0) {
                remainingAllRounderCount = 0;
              }
              for (var player in selectedPlayer) {
                if (player.teamId ==
                    widget.upcomingMatchData.team1?.teamId.toString()) {
                  creditCount = creditCount - player.credits!.toDouble();
                  team1PlayerCount++;
                } else if (player.teamId ==
                    widget.upcomingMatchData.team2?.teamId.toString()) {
                  creditCount = creditCount - player.credits!.toDouble();
                  team2PlayerCount++;
                }
              }
              for (var player in selectedPlayer) {
                if (initialTab == 0) {
                  switch (player.role) {
                    case StringConstant.wkRole:
                      selectedWkPlayer.add(player);
                      break;
                    case StringConstant.allRole:
                      selectedArPlayer.add(player);
                      break;
                    case StringConstant.batRole:
                      selectedBatPlayer.add(player);
                      break;
                    case StringConstant.bowlRole:
                      selectedBolPlayer.add(player);
                      break;
                    default:
                      selectedArPlayer.add(player);
                    //print('Unknown role: ${player.role}');
                  }
                } else if (initialTab == 1) {
                  switch (player.role) {
                    case StringConstant.gkRole:
                      selectedWkPlayer.add(player);
                      break;
                    case StringConstant.midRole:
                      selectedArPlayer.add(player);
                      break;
                    case StringConstant.forRole:
                      selectedBatPlayer.add(player);
                      break;
                    case StringConstant.defRole:
                      selectedBolPlayer.add(player);
                      break;
                    default:
                      selectedArPlayer.add(player);
                    //print('Unknown role: ${player.role}');
                  }
                } else if (initialTab == 2) {
                  switch (player.role) {
                    case StringConstant.guardRole:
                      selectedWkPlayer.add(player);
                      break;
                    case StringConstant.forRole:
                      selectedArPlayer.add(player);
                      break;
                    case StringConstant.centerRole:
                      selectedBatPlayer.add(player);
                      break;
                    default:
                      selectedArPlayer.add(player);
                    //print('Unknown role: ${player.role}');
                  }
                } else if (initialTab == 3) {
                  switch (player.role) {
                    case StringConstant.oFRole1:
                    case StringConstant.oFRole2:
                    case StringConstant.oFRole3:
                    case StringConstant.oFRole4:
                      selectedWkPlayer.add(player);
                      break;
                    case StringConstant.pRole:
                      selectedArPlayer.add(player);
                      break;
                    case StringConstant.iFRole1:
                    case StringConstant.iFRole2:
                    case StringConstant.iFRole3:
                    case StringConstant.iFRole4:
                      selectedBatPlayer.add(player);
                      break;
                    case StringConstant.cRole:
                      selectedBolPlayer.add(player);
                      break;
                    default:
                      selectedBatPlayer.add(player);
                    //print('Unknown role: ${player.role}');
                  }
                } else if (initialTab == 4) {
                  switch (player.role) {
                    case StringConstant.defenderRole1:
                    case StringConstant.defenderRole2:
                    case StringConstant.defenderRole3:
                    case StringConstant.defenderRole4:
                    case StringConstant.defenderRole5:
                      selectedWkPlayer.add(player);
                      break;
                    case StringConstant.allRounderRole:
                      selectedArPlayer.add(player);
                      break;
                    case StringConstant.riderRole:
                      selectedBatPlayer.add(player);
                      break;
                    default:
                      selectedArPlayer.add(player);
                    //print('Unknown role: ${player.role}');
                  }
                }
              }
            }
            if (state is CreateTeamApiFailure) {
              showTopSnackBar(context, state.error, errorToast);
              // showToast(state.error, errorToast);
            }
            if (state is CreateTeamAddPlayer) {
              if (!(selectedPlayer.any(
                  (player) => player.playerId == state.players.playerId))) {
                if ((selectedPlayer.length < StringConstant.cricketTeamMember &&
                        (initialTab == 0 || initialTab == 1)) ||
                    (selectedPlayer.length <
                            StringConstant.basketballTeamMember &&
                        initialTab == 2) ||
                    (selectedPlayer.length <
                            StringConstant.baseballTeamMember &&
                        initialTab == 3) ||
                    (selectedPlayer.length < StringConstant.kabaddiTeamMember &&
                        initialTab == 4)) {
                  selectedPlayer.add(state.players);
                  creditCount = creditCount - state.players.credits!.toDouble();
                  if (widget.upcomingMatchData.team1?.teamId.toString() ==
                      state.players.teamId) {
                    team1PlayerCount = team1PlayerCount + 1;
                  } else if (widget.upcomingMatchData.team2?.teamId
                          .toString() ==
                      state.players.teamId) {
                    team2PlayerCount = team2PlayerCount + 1;
                  }

                  /*if (tabController.index == 0) {
                    wicketKeeperCount = wicketKeeperCount + 1;
                    remainingWicketKeeperCount=0;
                    selectedWkPlayer.add(state.players);
                  } else if (tabController.index == 1) {
                    batsmanCount = batsmanCount + 1;
                    remainingBatsmanCount=0;
                    selectedBatPlayer.add(state.players);
                  } else if (tabController.index == 2) {
                    allRounderCount = allRounderCount + 1;
                    remainingAllRounderCount=0;
                    selectedArPlayer.add(state.players);
                  } else if (tabController.index == 3) {
                    bowlerCount = bowlerCount + 1;
                    remainingBowlerCount=0;
                    selectedBolPlayer.add(state.players);
                  }*/
                  if (state.players.role == StringConstant.wkRole ||
                      state.players.role == StringConstant.gkRole ||
                      state.players.role == StringConstant.guardRole ||
                      state.players.role == StringConstant.oFRole1 ||
                      state.players.role == StringConstant.oFRole2 ||
                      state.players.role == StringConstant.oFRole3 ||
                      state.players.role == StringConstant.oFRole4 ||
                      state.players.role == StringConstant.defenderRole1 ||
                      state.players.role == StringConstant.defenderRole2 ||
                      state.players.role == StringConstant.defenderRole3 ||
                      state.players.role == StringConstant.defenderRole4 ||
                      state.players.role == StringConstant.defenderRole5) {
                    wicketKeeperCount = wicketKeeperCount + 1;
                    remainingWicketKeeperCount = 0;
                    selectedWkPlayer.add(state.players);
                  } else if (state.players.role == StringConstant.allRole ||
                      state.players.role == StringConstant.midRole ||
                      (initialTab == 2 &&
                          state.players.role == StringConstant.forRole) ||
                      state.players.role == StringConstant.pRole ||
                      state.players.role == StringConstant.allRounderRole) {
                    allRounderCount = allRounderCount + 1;
                    remainingAllRounderCount = 0;
                    selectedArPlayer.add(state.players);
                  } else if (state.players.role == StringConstant.batRole ||
                      (initialTab == 1 &&
                          state.players.role == StringConstant.forRole) ||
                      state.players.role == StringConstant.centerRole ||
                      state.players.role == StringConstant.iFRole1 ||
                      state.players.role == StringConstant.iFRole2 ||
                      state.players.role == StringConstant.iFRole3 ||
                      state.players.role == StringConstant.iFRole4 ||
                      state.players.role == StringConstant.riderRole) {
                    batsmanCount = batsmanCount + 1;
                    remainingBatsmanCount = 0;
                    selectedBatPlayer.add(state.players);
                  } else if (state.players.role == StringConstant.bowlRole ||
                      state.players.role == StringConstant.defRole ||
                      state.players.role == StringConstant.cRole) {
                    bowlerCount = bowlerCount + 1;
                    remainingBowlerCount = 0;
                    selectedBolPlayer.add(state.players);
                  }
                }
              }
            }
            if (state is CreateTeamRemovePlayer) {
              if (selectedPlayer.isNotEmpty) {
                selectedPlayer.removeWhere(
                    (selected) => selected.playerId == state.players.playerId);
                creditCount = creditCount + state.players.credits!.toDouble();
                if (widget.upcomingMatchData.team1?.teamId.toString() ==
                    state.players.teamId) {
                  if (team1PlayerCount >= 0)
                    team1PlayerCount = team1PlayerCount - 1;
                } else if (widget.upcomingMatchData.team2?.teamId.toString() ==
                    state.players.teamId) {
                  if (team2PlayerCount >= 0)
                    team2PlayerCount = team2PlayerCount - 1;
                }
                /*if (tabController.index == 0) {
                  wicketKeeperCount = wicketKeeperCount - 1;
                  remainingWicketKeeperCount=wicketKeeperCount==0?1:0;
                  selectedWkPlayer.removeWhere(
                          (selected) => selected.playerId == state.players.playerId);
                } else if (tabController.index == 1) {
                  batsmanCount = batsmanCount - 1;
                  remainingBatsmanCount=batsmanCount==0?1:0;
                  selectedBatPlayer.removeWhere(
                          (selected) => selected.playerId == state.players.playerId);
                } else if (tabController.index == 2) {
                  allRounderCount = allRounderCount - 1;
                  remainingAllRounderCount=allRounderCount==0?1:0;
                  selectedArPlayer.removeWhere(
                          (selected) => selected.playerId == state.players.playerId);
                } else if (tabController.index == 3) {
                  bowlerCount = bowlerCount - 1;
                  remainingBowlerCount=bowlerCount==0?1:0;
                  selectedBolPlayer.removeWhere(
                          (selected) => selected.playerId == state.players.playerId);
                }*/
                if (state.players.role == StringConstant.wkRole ||
                    state.players.role == StringConstant.gkRole ||
                    state.players.role == StringConstant.guardRole ||
                    state.players.role == StringConstant.oFRole1 ||
                    state.players.role == StringConstant.oFRole2 ||
                    state.players.role == StringConstant.oFRole3 ||
                    state.players.role == StringConstant.oFRole4 ||
                    state.players.role == StringConstant.defenderRole1 ||
                    state.players.role == StringConstant.defenderRole2 ||
                    state.players.role == StringConstant.defenderRole3 ||
                    state.players.role == StringConstant.defenderRole4 ||
                    state.players.role == StringConstant.defenderRole5) {
                  wicketKeeperCount = wicketKeeperCount - 1;
                  remainingWicketKeeperCount = wicketKeeperCount == 0 ? 1 : 0;
                  selectedWkPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (state.players.role == StringConstant.allRole ||
                    state.players.role == StringConstant.midRole ||
                    (initialTab == 2 &&
                        state.players.role == StringConstant.forRole) ||
                    state.players.role == StringConstant.pRole ||
                    state.players.role == StringConstant.allRounderRole) {
                  allRounderCount = allRounderCount - 1;
                  remainingAllRounderCount = allRounderCount == 0 ? 1 : 0;
                  selectedArPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (state.players.role == StringConstant.batRole ||
                    (initialTab == 1 &&
                        state.players.role == StringConstant.forRole) ||
                    state.players.role == StringConstant.centerRole ||
                    state.players.role == StringConstant.iFRole1 ||
                    state.players.role == StringConstant.iFRole2 ||
                    state.players.role == StringConstant.iFRole3 ||
                    state.players.role == StringConstant.iFRole4 ||
                    state.players.role == StringConstant.riderRole) {
                  batsmanCount = batsmanCount - 1;
                  remainingBatsmanCount = batsmanCount == 0 ? 1 : 0;
                  selectedBatPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (state.players.role == StringConstant.bowlRole ||
                    state.players.role == StringConstant.defRole ||
                    state.players.role == StringConstant.cRole) {
                  bowlerCount = bowlerCount - 1;
                  remainingBowlerCount = bowlerCount == 0 ? 1 : 0;
                  selectedBolPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                }
              }
            }
          },
          child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
            builder: (context, state) {
              if (state is CreateTeamInitial) {
                context.read<CreateTeamCubit>().callAPI();
              }
              return Column(
                children: [
                  Container(
                    width: MediaQuery.of(context).size.width,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          end: Alignment.centerRight,
                          colors: [dashboardGradient1, dashboardGradient2],
                          stops: [0.2, 1.0]),
                    ),
                    child: Column(
                      children: [
                        sb(2),
                        AnimatedBuilder(
                            animation: _controller!,
                            builder: (context, child) {
                              return Transform.translate(
                                offset:
                                    Offset(_vibrateAnimation!.value + 10, 0),
                                child: Text(
                                  textAlign: TextAlign.center,
                                  initialTab == 0
                                      ? LocalizationService().getString(
                                          'max10Player',
                                          StringConstant.max10Player)
                                      : initialTab == 1
                                          ? LocalizationService().getString(
                                              'max7Player',
                                              StringConstant.max7Player)
                                          : initialTab == 2
                                              ? LocalizationService().getString(
                                                  'max5Player',
                                                  StringConstant.max5Player)
                                              : initialTab == 3 ||
                                                      initialTab == 4
                                                  ? LocalizationService()
                                                      .getString(
                                                          'max6Player',
                                                          StringConstant
                                                              .max6Player)
                                                  : '',
                                  style: TextThemeFile.white12Poppins(context),
                                ),
                              );
                            }),
                        Container(
                          margin: const EdgeInsets.only(
                              top: 8, right: 16, left: 16, bottom: 8),
                          child: CustomCreateTeamPlayerCreditCard(
                              teamCardHeightWidth: 35,
                              playerCount: selectedPlayer.length.toString(),
                              team1ImageUrl:
                                  widget.upcomingMatchData.team1Image ??
                                      ImagePathConstant.teamDummyImage,
                              team2ImageUrl:
                                  widget.upcomingMatchData.team2Image ??
                                      ImagePathConstant.teamDummyImage,
                              team1Name:
                                  widget.upcomingMatchData.team1?.teamSName ??
                                      '',
                              team2Name:
                                  widget.upcomingMatchData.team2?.teamSName ??
                                      '',
                              teamNameFontColor: white.withOpacity(0.5),
                              playersTitleFontColor: white.withOpacity(0.5),
                              creditTitleFontColor: white.withOpacity(0.5),
                              team1SelectPlayerCount:
                                  team1PlayerCount.toString(),
                              team2SelectPlayerCount:
                                  team2PlayerCount.toString(),
                              creditCount: creditCount.toString()),
                        ),
                        Container(
                          alignment: Alignment.center,
                          margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                          child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: List.generate(
                                  (initialTab == 0 || initialTab == 1)
                                      ? StringConstant.cricketTeamMember
                                      : (initialTab == 2)
                                          ? StringConstant.basketballTeamMember
                                          : (initialTab == 3)
                                              ? StringConstant
                                                  .baseballTeamMember
                                              : (initialTab == 4)
                                                  ? StringConstant
                                                      .kabaddiTeamMember
                                                  : 0, (index) {
                                return Container(
                                  height: 24,
                                  width: 24,
                                  margin: const EdgeInsets.fromLTRB(0, 0, 4, 5),
                                  alignment: Alignment.center,
                                  decoration: BoxDecoration(
                                      color: selectedPlayer.length >= index + 1
                                          ? green
                                          : arrowBackground,
                                      borderRadius: BorderRadius.circular(20)),
                                  child: Text('${index + 1}',
                                      style: selectedPlayer.length >= index + 1
                                          ? TextThemeFile.white12Poppins(
                                              context)
                                          : TextThemeFile.activeText12Poppins(
                                              context)),
                                );
                              })),
                        ),
                        (initialTab == 0)
                            ? Container(
                                color: blackBg,
                                padding: const EdgeInsets.only(right: 10),
                                child: Row(
                                  children: [
                                    Container(
                                      decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.centerRight,
                                              end: Alignment.topLeft,
                                              colors: [
                                                dashboardGradient1,
                                                dashboardGradient2
                                              ],
                                              stops: [
                                                0.2,
                                                1.0
                                              ]),
                                          borderRadius: BorderRadius.only(
                                              topRight: Radius.circular(15),
                                              bottomRight: Radius.circular(15)),
                                          border: Border(
                                              right: BorderSide(
                                                  color: white, width: 1))),
                                      padding: const EdgeInsets.only(
                                          right: 16,
                                          left: 16,
                                          top: 8,
                                          bottom: 8),
                                      child: Row(
                                        children: [
                                          Text(
                                            LocalizationService().getString(
                                                'guruStats',
                                                StringConstant.guruStats),
                                            style: TextThemeFile
                                                .white12BoldPoppins(context),
                                          ),
                                          sbw(5),
                                          const Icon(
                                            Icons.arrow_forward_ios_rounded,
                                            color: white,
                                            size: 15,
                                          )
                                        ],
                                      ),
                                    ),
                                    sbw(8),
                                    Expanded(
                                        child: SingleChildScrollView(
                                      scrollDirection: Axis.horizontal,
                                      child: Text(
                                        LocalizationService().getString(
                                            'guruStatsTagLine',
                                            StringConstant.guruStatsTagLine),
                                        style: TextThemeFile.white12Poppins(
                                            context),
                                      ),
                                    ))
                                  ],
                                ),
                              )
                            : Container()
                      ],
                    ),
                  ),
                  SizedBox(
                    height: deviceHeight(context) * 0.05,
                    child: TabBar(
                      tabs: [
                        if (initialTab == 0) ...[
                          Tab(
                            text: wicketKeeperCount > 0
                                ? '${StringConstant.wk} [$wicketKeeperCount]'
                                : StringConstant.wk, /*selected wk count*/
                          ),
                          Tab(
                            text: batsmanCount > 0
                                ? '${StringConstant.bat} [$batsmanCount]'
                                : StringConstant.bat, /*selected wk count*/
                          ),
                          Tab(
                            text: allRounderCount > 0
                                ? '${StringConstant.ar} [$allRounderCount]'
                                : StringConstant.ar, /*selected wk count*/
                          ),
                          Tab(
                            text: bowlerCount > 0
                                ? '${StringConstant.bowl} [$bowlerCount]'
                                : StringConstant.bowl, /*selected wk count*/
                          ),
                        ] else if (initialTab == 1) ...[
                          Tab(
                            text: wicketKeeperCount > 0
                                ? '${StringConstant.gk} [$wicketKeeperCount]'
                                : StringConstant.gk, /*selected wk count*/
                          ),
                          Tab(
                            text: batsmanCount > 0
                                ? '${StringConstant.forward} [$batsmanCount]'
                                : StringConstant.forward, /*selected wk count*/
                          ),
                          Tab(
                            text: allRounderCount > 0
                                ? '${StringConstant.midfielder} [$allRounderCount]'
                                : StringConstant
                                    .midfielder, /*selected wk count*/
                          ),
                          Tab(
                            text: bowlerCount > 0
                                ? '${StringConstant.defender} [$bowlerCount]'
                                : StringConstant.defender, /*selected wk count*/
                          ),
                        ] else if (initialTab == 2) ...[
                          Tab(
                            text: wicketKeeperCount > 0
                                ? '${StringConstant.guard} [$wicketKeeperCount]'
                                : StringConstant.guard, /*selected wk count*/
                          ),
                          Tab(
                            text: batsmanCount > 0
                                ? '${StringConstant.center} [$batsmanCount]'
                                : StringConstant.center, /*selected wk count*/
                          ),
                          Tab(
                            text: allRounderCount > 0
                                ? '${StringConstant.forwardBasketball} [$allRounderCount]'
                                : StringConstant
                                    .forwardBasketball, /*selected wk count*/
                          ),
                        ] else if (initialTab == 3) ...[
                          Tab(
                            text: wicketKeeperCount > 0
                                ? '${StringConstant.ofShortName} [$wicketKeeperCount]'
                                : StringConstant
                                    .ofShortName, /*selected wk count*/
                          ),
                          Tab(
                            text: batsmanCount > 0
                                ? '${StringConstant.ifShortName} [$batsmanCount]'
                                : StringConstant
                                    .ifShortName, /*selected wk count*/
                          ),
                          Tab(
                            text: allRounderCount > 0
                                ? '${StringConstant.pShortName} [$allRounderCount]'
                                : StringConstant
                                    .pShortName, /*selected wk count*/
                          ),
                          Tab(
                            text: bowlerCount > 0
                                ? '${StringConstant.center} [$bowlerCount]'
                                : StringConstant.center, /*selected wk count*/
                          ),
                        ] else if (initialTab == 4) ...[
                          Tab(
                            text: wicketKeeperCount > 0
                                ? '${StringConstant.defender} [$wicketKeeperCount]'
                                : StringConstant
                                    .defender, /*selected defender count*/
                          ),
                          Tab(
                            text: batsmanCount > 0
                                ? '${StringConstant.riderSortName} [$batsmanCount]'
                                : StringConstant
                                    .riderSortName, /*selected rider count*/
                          ),
                          Tab(
                            text: allRounderCount > 0
                                ? '${StringConstant.allRounderSortName} [$allRounderCount]'
                                : StringConstant
                                    .allRounderSortName, /*selected allrounder count*/
                          ),
                        ]
                      ],

                      isScrollable: false,
                      indicatorColor: mainColor,
                      labelColor: mainColor,
                      unselectedLabelColor: activeText,
                      indicatorWeight: 2,
                      indicatorPadding:
                          const EdgeInsets.only(left: 16, right: 16),
                      indicatorSize: TabBarIndicatorSize.tab,
                      indicator: const UnderlineTabIndicator(
                          borderSide:
                              BorderSide(color: splashBgColor, width: 3),
                          borderRadius: BorderRadius.only(
                              topLeft: Radius.circular(30),
                              topRight: Radius.circular(30))),
                      physics: const BouncingScrollPhysics(),
                      controller: tabController,
                      labelStyle: TextThemeFile.tabBarStyle(context),
                      labelPadding: EdgeInsets.zero,
                      overlayColor: WidgetStateProperty.all(transparent),
                      //bgColor: white
                    ),
                  ),
                  Expanded(
                      child: TabBarView(
                    controller: tabController,
                    children: List.generate(tabLength, (tIndex) {
                      return Column(
                        children: [
                          Container(
                            margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            child: Row(
                              children: [
                                Expanded(
                                    child: Text(
                                  LocalizationService().getString(
                                      'selectPlayers',
                                      StringConstant.selectPlayers),
                                  style: TextThemeFile.black12Bold(context),
                                )),
                                if (initialTab == 0)
                                  InkWell(
                                    overlayColor:
                                        WidgetStateProperty.all(transparent),
                                    child: Icon(
                                      Icons.filter_alt_outlined,
                                      color: activeText,
                                      size: getIconSize(25, context),
                                    ),
                                    onTap: () {
                                      bottomSheetFilter();
                                    },
                                  )
                              ],
                            ),
                          ),
                          Container(
                            decoration: const BoxDecoration(color: white),
                            padding: const EdgeInsets.only(
                                top: 11, left: 10, right: 0, bottom: 11),
                            child: Row(
                              children: [
                                Expanded(flex: 2, child: Container()),
                                Expanded(
                                    flex: 5,
                                    child: Text(
                                      LocalizationService()
                                          .getString('selectedBy',
                                              StringConstant.selectedBy)
                                          .toUpperCase(),
                                      style: TextThemeFile
                                          .activeText12NormalPoppins(context),
                                    )),
                                Expanded(
                                  flex: 4,
                                  child: InkWell(
                                    onTap: () {
                                      //pointsFilterClick = !pointsFilterClick;
                                      setState(() {
                                        if (initialTab != 0) {
                                          if (pointsFilterClick) {
                                            pointsFilterClick =
                                                !pointsFilterClick;
                                            allTabsAnnouncePlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        a.points ?? '0')
                                                    .compareTo(double.parse(
                                                        b.points ?? '0')));
                                            allTabsUnAnnouncePlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        a.points ?? '0')
                                                    .compareTo(double.parse(
                                                        b.points ?? '0')));
                                            allTabsBenchPlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        a.points ?? '0')
                                                    .compareTo(double.parse(
                                                        b.points ?? '0')));
                                          } else {
                                            pointsFilterClick =
                                                !pointsFilterClick;
                                            allTabsAnnouncePlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        b.points ?? '0')
                                                    .compareTo(double.parse(
                                                        a.points ?? '0')));
                                            allTabsUnAnnouncePlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        b.points ?? '0')
                                                    .compareTo(double.parse(
                                                        a.points ?? '0')));
                                            allTabsBenchPlayer[
                                                    tabController.index]
                                                .sort((a, b) => double.parse(
                                                        b.points ?? '0')
                                                    .compareTo(double.parse(
                                                        a.points ?? '0')));
                                          }
                                        } else {
                                          if (selectedValue == 1) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          b.asCaptain ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          b.asCaptain ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          b.asCaptain ?? '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          a.asCaptain ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          a.asCaptain ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asCaptain ?? '0')
                                                      .compareTo(double.parse(
                                                          a.asCaptain ?? '0')));
                                            }
                                          } else if (selectedValue == 2) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.asViceCaptain ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.asViceCaptain ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.asViceCaptain ??
                                                              '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.asViceCaptain ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.asViceCaptain ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.asViceCaptain ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.asViceCaptain ??
                                                              '0')));
                                            }
                                          } else if (selectedValue == 3) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.points ?? '0')
                                                      .compareTo(double.parse(
                                                          b.points ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.points ?? '0')
                                                      .compareTo(double.parse(
                                                          b.points ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.points ?? '0')
                                                      .compareTo(double.parse(
                                                          b.points ?? '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.points ?? '0')
                                                      .compareTo(double.parse(
                                                          a.points ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.points ?? '0')
                                                      .compareTo(double.parse(
                                                          a.points ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.points ?? '0')
                                                      .compareTo(double.parse(
                                                          a.points ?? '0')));
                                            }
                                          } else if (selectedValue == 4) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.averagePoints ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.averagePoints ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.averagePoints ??
                                                              '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.averagePoints ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.averagePoints ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.averagePoints ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.averagePoints ??
                                                              '0')));
                                            }
                                          } else if (selectedValue == 5) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalRuns ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalRuns ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalRuns ?? '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalRuns ?? '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalRuns ?? '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalRuns ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalRuns ?? '0')));
                                            }
                                          } else if (selectedValue == 6) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalWickets ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalWickets ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          b.totalWickets ??
                                                              '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalWickets ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalWickets ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.totalWickets ?? '0')
                                                      .compareTo(double.parse(
                                                          a.totalWickets ??
                                                              '0')));
                                            }
                                          } else if (selectedValue == 7) {
                                            if (pointsFilterClick) {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.matchesPlayed ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.matchesPlayed ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          a.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          b.matchesPlayed ??
                                                              '0')));
                                            } else {
                                              pointsFilterClick =
                                                  !pointsFilterClick;
                                              allTabsAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.matchesPlayed ??
                                                              '0')));
                                              allTabsUnAnnouncePlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.matchesPlayed ??
                                                              '0')));
                                              allTabsBenchPlayer[
                                                      tabController.index]
                                                  .sort((a, b) => double.parse(
                                                          b.matchesPlayed ??
                                                              '0')
                                                      .compareTo(double.parse(
                                                          a.matchesPlayed ??
                                                              '0')));
                                            }
                                          }
                                        }
                                      });
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.end,
                                      children: [
                                        Text(
                                          selectedText,
                                          style: TextThemeFile
                                              .activeText12NormalPoppins(
                                                  context),
                                        ),
                                        sbw(2),
                                        Icon(
                                          pointsFilterClick
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          color: activeText,
                                          size: 12,
                                        )
                                      ],
                                    ),
                                  ),
                                ),
                                sbw(5),
                                Expanded(
                                  flex: 4,
                                  child: InkWell(
                                    onTap: () {
                                      //creditsFilterClick = !creditsFilterClick;
                                      setState(() {
                                        if (creditsFilterClick) {
                                          creditsFilterClick =
                                              !creditsFilterClick;
                                          allTabsAnnouncePlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      a.credits.toString())
                                                  .compareTo(double.parse(
                                                      b.credits.toString())));
                                          allTabsUnAnnouncePlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      a.credits.toString())
                                                  .compareTo(double.parse(
                                                      b.credits.toString())));
                                          allTabsBenchPlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      a.credits.toString())
                                                  .compareTo(double.parse(
                                                      b.credits.toString())));
                                        } else {
                                          creditsFilterClick =
                                              !creditsFilterClick;
                                          allTabsAnnouncePlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      b.credits.toString())
                                                  .compareTo(double.parse(
                                                      a.credits.toString())));
                                          allTabsUnAnnouncePlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      b.credits.toString())
                                                  .compareTo(double.parse(
                                                      a.credits.toString())));
                                          allTabsBenchPlayer[
                                                  tabController.index]
                                              .sort((a, b) => double.parse(
                                                      b.credits.toString())
                                                  .compareTo(double.parse(
                                                      a.credits.toString())));
                                        }
                                      });
                                    },
                                    child: Row(
                                      children: [
                                        Text(
                                          LocalizationService()
                                              .getString('credits',
                                                  StringConstant.credits)
                                              .toUpperCase(),
                                          style: TextThemeFile
                                              .activeText12NormalPoppins(
                                                  context),
                                        ),
                                        sbw(2),
                                        Icon(
                                          creditsFilterClick
                                              ? Icons.arrow_downward
                                              : Icons.arrow_upward,
                                          color: activeText,
                                          size: 12,
                                        )
                                      ],
                                    ),
                                  ),
                                )
                              ],
                            ),
                          ),
                          (state is CreateTeamApiLoading) ||
                                  (state is CreateTeamInitial)
                              ? Expanded(
                                  child: CustomLoaderSkeleton(
                                      padding: EdgeInsets.zero,
                                      separatorBuilderHeight: 0,
                                      widget: Container(
                                        padding: const EdgeInsets.fromLTRB(
                                            8, 8, 16, 8),
                                        height: 80,
                                        decoration: BoxDecoration(
                                            //borderRadius: BorderRadius.circular(16),
                                            border: const Border(
                                                bottom: BorderSide(
                                                    color: devinderColor,
                                                    width: 1)),
                                            color: arrowBackground
                                                .withOpacity(0.2)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            Row(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              mainAxisAlignment:
                                                  MainAxisAlignment.center,
                                              children: [
                                                const Icon(
                                                  Icons.info_outline,
                                                  color: black,
                                                  size: 22,
                                                ),
                                                Container(
                                                  height: 60,
                                                  width: 60,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      border: Border.all(
                                                          color: activeText,
                                                          width: 1.5)),
                                                  child: const ClipOval(
                                                    child: SizedBox(
                                                      height: 20,
                                                      width: 20,
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 2,
                                                  child: Container(
                                                    margin:
                                                        const EdgeInsets.only(
                                                            left: 8,
                                                            top: 0,
                                                            bottom: 0),
                                                    child: Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: 10,
                                                          width: 80,
                                                          color: devinderColor,
                                                        ),
                                                        sb(4),
                                                        Row(
                                                          children: [
                                                            Container(
                                                              height: getHeight(
                                                                  8, context),
                                                              width: getWidth(
                                                                  8, context),
                                                              margin:
                                                                  const EdgeInsets
                                                                      .fromLTRB(
                                                                      4,
                                                                      0,
                                                                      4,
                                                                      0),
                                                              decoration: BoxDecoration(
                                                                  color: green,
                                                                  borderRadius:
                                                                      BorderRadius
                                                                          .circular(
                                                                              15)),
                                                            ),
                                                            Container(
                                                              width: 1.5,
                                                              height: 10,
                                                              margin:
                                                                  const EdgeInsets
                                                                      .only(
                                                                      right: 4),
                                                              decoration:
                                                                  const BoxDecoration(
                                                                color:
                                                                    activeText,
                                                              ),
                                                            ),
                                                            Container(
                                                              height: 10,
                                                              width: 40,
                                                              color:
                                                                  devinderColor,
                                                            ),
                                                          ],
                                                        ),
                                                        Container(
                                                          margin:
                                                              const EdgeInsets
                                                                  .only(top: 5),
                                                          width: 50,
                                                          height: 15,
                                                          padding:
                                                              const EdgeInsets
                                                                  .fromLTRB(
                                                                  6, 2, 6, 2),
                                                          decoration: BoxDecoration(
                                                              color:
                                                                  devinderColor,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          5)),
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Text(
                                                    '0',
                                                    textAlign: TextAlign.center,
                                                    style: TextThemeFile
                                                        .activeText14Poppins(
                                                            context),
                                                  ),
                                                ),
                                                Expanded(
                                                  flex: 1,
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .spaceEvenly,
                                                    children: [
                                                      Text('0',
                                                          style: TextThemeFile
                                                              .black14RegularPoppins(
                                                                  context)),
                                                      Container(
                                                        height: 24,
                                                        width: 24,
                                                        alignment:
                                                            Alignment.center,
                                                        decoration: BoxDecoration(
                                                            color: green,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        15)),
                                                      )
                                                    ],
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ],
                                        ),
                                      ),
                                      listLength: 7),
                                )
                              : Expanded(
                                  child: SingleChildScrollView(
                                      child: Column(
                                    children: [
                                      if (allTabsAnnouncePlayer[tIndex]
                                              .isNotEmpty &&
                                          (playerModel
                                                  ?.data?[0].isLinuUpDeclare ??
                                              false))
                                        Row(
                                          //   mainAxisAlignment: MainAxisAlignment.start,
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                height: 1,
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: Alignment.center,
                                                      end: Alignment.centerLeft,
                                                      colors: [
                                                        darkGreen,
                                                        darkGreen2
                                                      ],
                                                      stops: [
                                                        0.2,
                                                        10
                                                      ]),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      40, 2, 40, 2),
                                              margin: const EdgeInsets.only(
                                                  bottom: 12),
                                              decoration: const BoxDecoration(
                                                  color: darkGreen,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8))),
                                              child: Text(
                                                LocalizationService().getString(
                                                    'announced',
                                                    StringConstant.announced),
                                                style: TextThemeFile
                                                    .white14Poppins(context),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                height: 1,
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: Alignment.center,
                                                      end:
                                                          Alignment.centerRight,
                                                      colors: [
                                                        darkGreen,
                                                        darkGreen2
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
                                        physics:
                                            const NeverScrollableScrollPhysics(),
                                        itemCount: allTabsAnnouncePlayer[tIndex]
                                            .length,
                                        itemBuilder: (context, index) {
                                          String pointsValue = '0';
                                          if (selectedValue == 1) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                            [index]
                                                        .asCaptain ??
                                                    '0';
                                          } else if (selectedValue == 2) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                            [index]
                                                        .asViceCaptain ??
                                                    '0';
                                          } else if (selectedValue == 3) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                            [index]
                                                        .points ??
                                                    '0';
                                          } else if (selectedValue == 4) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                        [index]
                                                    .averagePoints
                                                    .toString();
                                          } else if (selectedValue == 5) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                        [index]
                                                    .totalRuns
                                                    .toString();
                                          } else if (selectedValue == 6) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                        [index]
                                                    .totalWickets
                                                    .toString();
                                          } else if (selectedValue == 7) {
                                            pointsValue =
                                                allTabsAnnouncePlayer[tIndex]
                                                        [index]
                                                    .matchesPlayed
                                                    .toString();
                                          }
                                          return InkWell(
                                            onTap: () {
                                              if (playerDisable(
                                                  allTabsAnnouncePlayer[tIndex]
                                                      [index])) {
                                                _triggerLimitReachedAnimation();
                                              }
                                            },
                                            child: CustomCreateTeamPlayerCard(
                                              playerId:
                                                  '${allTabsAnnouncePlayer[tIndex][index].playerId ?? 0}',
                                              playerName:
                                                  allTabsAnnouncePlayer[tIndex]
                                                              [index]
                                                          .name ??
                                                      '',
                                              playerCredit:
                                                  '${allTabsAnnouncePlayer[tIndex][index].credits}',
                                              playerPoint: pointsValue,
                                              playerSelectedPr:
                                                  allTabsAnnouncePlayer[tIndex]
                                                              [index]
                                                          .selectionPercentage ??
                                                      '',
                                              isPlayLastMatch: true,
                                              playerImageUrl:
                                                  allTabsAnnouncePlayer[tIndex]
                                                              [index]
                                                          .image ??
                                                      ImagePathConstant
                                                          .networkImage2,
                                              cardBgColor: lightRed,
                                              addToTeam: (playerId) {
                                                if (!playerDisable(
                                                    allTabsAnnouncePlayer[
                                                        tIndex][index])) {
                                                  context
                                                      .read<CreateTeamCubit>()
                                                      .addPlayer(
                                                          allTabsAnnouncePlayer[
                                                              tIndex][index]);
                                                }
                                              },
                                              removeFromTeam: (playerId) {
                                                context
                                                    .read<CreateTeamCubit>()
                                                    .removePlayer(
                                                        allTabsAnnouncePlayer[
                                                            tIndex][index]);
                                              },
                                              isPlayerInTeam:
                                                  selectedPlayer.any((player) =>
                                                      player.playerId ==
                                                      allTabsAnnouncePlayer[
                                                              tIndex][index]
                                                          .playerId),
                                              length: selectedPlayer.length,
                                              teamName: widget.upcomingMatchData
                                                          .team1?.teamId
                                                          .toString() ==
                                                      allTabsAnnouncePlayer[
                                                              tIndex][index]
                                                          .teamId
                                                  ? widget.upcomingMatchData
                                                          .team1?.teamSName ??
                                                      ''
                                                  : widget.upcomingMatchData
                                                          .team2?.teamSName ??
                                                      '',
                                              matchId: widget.upcomingMatchData
                                                      .matchId ??
                                                  '',
                                              infoTap: () {
                                                callNextScreen(context,
                                                    AppRoute.playerInfo,
                                                    argument: {
                                                      'player':
                                                          allTabsAnnouncePlayer[
                                                              tIndex][index],
                                                      'matchId': widget
                                                          .upcomingMatchData
                                                          .matchId,
                                                      'playerFullInfo': true,
                                                      'teamId': '',
                                                      'sportId': initialTab
                                                    });
                                              },
                                              disablePlayer: playerDisable(
                                                  allTabsAnnouncePlayer[tIndex]
                                                      [index]),
                                              /* selectedPlayer.any(
                                          (player) =>
                                      player.playerId ==
                                          currentTabPlayer[index].playerId) ?false:(wicketKeeperCount>0 && tabController.index==0 && initialTab==1)?true:false,*/
                                              playerTypeColor: green,
                                            ),
                                          );
                                        },
                                      ),
                                      if (allTabsBenchPlayer[tIndex]
                                          .isNotEmpty) ...[
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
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
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      40, 2, 40, 2),
                                              margin: const EdgeInsets.only(
                                                  bottom: 12),
                                              decoration: const BoxDecoration(
                                                  color: splashBgColor,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8))),
                                              child: Text(
                                                LocalizationService().getString(
                                                    'substitute',
                                                    StringConstant.substitute),
                                                style: TextThemeFile
                                                    .white14Poppins(context),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                height: 1,
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: Alignment.center,
                                                      end:
                                                          Alignment.centerRight,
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
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount:
                                              allTabsBenchPlayer[tIndex].length,
                                          itemBuilder: (context, index) {
                                            String pointsValue = '0';
                                            if (selectedValue == 1) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .asCaptain ??
                                                      '0';
                                            } else if (selectedValue == 2) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .asViceCaptain ??
                                                      '0';
                                            } else if (selectedValue == 3) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .points ??
                                                      '0';
                                            } else if (selectedValue == 4) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .averagePoints ??
                                                      '0';
                                            } else if (selectedValue == 5) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .totalRuns ??
                                                      '0';
                                            } else if (selectedValue == 6) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .totalWickets ??
                                                      '0';
                                            } else if (selectedValue == 7) {
                                              pointsValue =
                                                  allTabsBenchPlayer[tIndex]
                                                              [index]
                                                          .matchesPlayed ??
                                                      '0';
                                            }
                                            return InkWell(
                                              onTap: () {
                                                if (playerDisable(
                                                    allTabsBenchPlayer[tIndex]
                                                        [index])) {
                                                  _triggerLimitReachedAnimation();
                                                }
                                              },
                                              child: CustomCreateTeamPlayerCard(
                                                playerId:
                                                    '${allTabsBenchPlayer[tIndex][index].playerId ?? 0}',
                                                playerName:
                                                    allTabsBenchPlayer[tIndex]
                                                                [index]
                                                            .name ??
                                                        '',
                                                playerCredit:
                                                    '${allTabsBenchPlayer[tIndex][index].credits}',
                                                playerPoint: pointsValue,
                                                playerSelectedPr:
                                                    allTabsBenchPlayer[tIndex]
                                                                [index]
                                                            .selectionPercentage ??
                                                        '',
                                                isPlayLastMatch: true,
                                                playerImageUrl:
                                                    allTabsBenchPlayer[tIndex]
                                                                [index]
                                                            .image ??
                                                        ImagePathConstant
                                                            .networkImage2,
                                                cardBgColor: lightRed,
                                                addToTeam: (playerId) {
                                                  if (!playerDisable(
                                                      allTabsBenchPlayer[tIndex]
                                                          [index])) {
                                                    context
                                                        .read<CreateTeamCubit>()
                                                        .addPlayer(
                                                            allTabsBenchPlayer[
                                                                tIndex][index]);
                                                  }
                                                },
                                                removeFromTeam: (playerId) {
                                                  context
                                                      .read<CreateTeamCubit>()
                                                      .removePlayer(
                                                          allTabsBenchPlayer[
                                                              tIndex][index]);
                                                },
                                                isPlayerInTeam: selectedPlayer
                                                    .any((player) =>
                                                        player.playerId ==
                                                        allTabsBenchPlayer[
                                                                tIndex][index]
                                                            .playerId),
                                                length: selectedPlayer.length,
                                                teamName: widget
                                                            .upcomingMatchData
                                                            .team1
                                                            ?.teamId
                                                            .toString() ==
                                                        allTabsBenchPlayer[
                                                                tIndex][index]
                                                            .teamId
                                                    ? widget.upcomingMatchData
                                                            .team1?.teamSName ??
                                                        ''
                                                    : widget.upcomingMatchData
                                                            .team2?.teamSName ??
                                                        '',
                                                matchId: widget
                                                        .upcomingMatchData
                                                        .matchId ??
                                                    '',
                                                infoTap: () {
                                                  callNextScreen(context,
                                                      AppRoute.playerInfo,
                                                      argument: {
                                                        'player':
                                                            allTabsBenchPlayer[
                                                                tIndex][index],
                                                        'matchId': widget
                                                            .upcomingMatchData
                                                            .matchId,
                                                        'playerFullInfo': true,
                                                        'teamId': '',
                                                        'sportId': initialTab
                                                      });
                                                },
                                                disablePlayer: playerDisable(
                                                    allTabsBenchPlayer[tIndex][
                                                        index]) /*selectedPlayer.any(
                                              (player) =>
                                          player.playerId ==
                                              benchCurrentTabPlayer[index].playerId) ?false:(wicketKeeperCount>0 && tabController.index==0 && initialTab==1)?true:false*/
                                                ,
                                                playerTypeColor: splashBgColor,
                                              ),
                                            );
                                          },
                                        ),
                                      ],
                                      if (allTabsUnAnnouncePlayer[tIndex]
                                          .isNotEmpty) ...[
                                        Row(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Expanded(
                                              child: Container(
                                                height: 1,
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: Alignment.center,
                                                      end: Alignment.centerLeft,
                                                      colors: [
                                                        lightred,
                                                        lightred1
                                                      ],
                                                      stops: [
                                                        0.2,
                                                        10
                                                      ]),
                                                ),
                                              ),
                                            ),
                                            Container(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      40, 2, 40, 2),
                                              margin: const EdgeInsets.only(
                                                  bottom: 12),
                                              decoration: const BoxDecoration(
                                                  color: lightred,
                                                  borderRadius:
                                                      BorderRadius.only(
                                                          bottomLeft:
                                                              Radius.circular(
                                                                  8),
                                                          bottomRight:
                                                              Radius.circular(
                                                                  8))),
                                              child: Text(
                                                LocalizationService().getString(
                                                    'unAnnounced',
                                                    StringConstant.unAnnounced),
                                                style: TextThemeFile
                                                    .white14Poppins(context),
                                              ),
                                            ),
                                            Expanded(
                                              child: Container(
                                                height: 1,
                                                decoration: const BoxDecoration(
                                                  gradient: LinearGradient(
                                                      begin: Alignment.center,
                                                      end:
                                                          Alignment.centerRight,
                                                      colors: [
                                                        lightred,
                                                        lightred1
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
                                          physics:
                                              const NeverScrollableScrollPhysics(),
                                          itemCount:
                                              allTabsUnAnnouncePlayer[tIndex]
                                                  .length,
                                          itemBuilder: (context, index) {
                                            String pointsValue = '0';
                                            if (selectedValue == 1) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .asCaptain ??
                                                      '0';
                                            } else if (selectedValue == 2) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .asViceCaptain ??
                                                      '0';
                                            } else if (selectedValue == 3) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .points ??
                                                      '0';
                                            } else if (selectedValue == 4) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .averagePoints ??
                                                      '0';
                                            } else if (selectedValue == 5) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .totalRuns ??
                                                      '0';
                                            } else if (selectedValue == 6) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .totalWickets ??
                                                      '0';
                                            } else if (selectedValue == 7) {
                                              pointsValue =
                                                  allTabsUnAnnouncePlayer[
                                                              tIndex][index]
                                                          .matchesPlayed ??
                                                      '0';
                                            }
                                            return InkWell(
                                              onTap: () {
                                                if (playerDisable(
                                                    allTabsUnAnnouncePlayer[
                                                        tIndex][index])) {
                                                  _triggerLimitReachedAnimation();
                                                }
                                              },
                                              child: CustomCreateTeamPlayerCard(
                                                playerId:
                                                    '${allTabsUnAnnouncePlayer[tIndex][index].playerId ?? 0}',
                                                playerName:
                                                    allTabsUnAnnouncePlayer[
                                                                tIndex][index]
                                                            .name ??
                                                        '',
                                                playerCredit:
                                                    '${allTabsUnAnnouncePlayer[tIndex][index].credits}',
                                                playerPoint: pointsValue,
                                                playerSelectedPr:
                                                    allTabsUnAnnouncePlayer[
                                                                tIndex][index]
                                                            .selectionPercentage ??
                                                        '',
                                                isPlayLastMatch: true,
                                                playerImageUrl:
                                                    allTabsUnAnnouncePlayer[
                                                                tIndex][index]
                                                            .image ??
                                                        ImagePathConstant
                                                            .networkImage2,
                                                cardBgColor: lightRed,
                                                addToTeam: (playerId) {
                                                  if (playerDisable(
                                                      allTabsUnAnnouncePlayer[
                                                          tIndex][index])) {
                                                    context
                                                        .read<CreateTeamCubit>()
                                                        .addPlayer(
                                                            allTabsUnAnnouncePlayer[
                                                                tIndex][index]);
                                                  }
                                                },
                                                removeFromTeam: (playerId) {
                                                  context
                                                      .read<CreateTeamCubit>()
                                                      .removePlayer(
                                                          allTabsUnAnnouncePlayer[
                                                              tIndex][index]);
                                                },
                                                isPlayerInTeam: selectedPlayer
                                                    .any((player) =>
                                                        player.playerId ==
                                                        allTabsUnAnnouncePlayer[
                                                                tIndex][index]
                                                            .playerId),
                                                length: selectedPlayer.length,
                                                teamName: widget
                                                            .upcomingMatchData
                                                            .team1
                                                            ?.teamId
                                                            .toString() ==
                                                        allTabsUnAnnouncePlayer[
                                                                tIndex][index]
                                                            .teamId
                                                    ? widget.upcomingMatchData
                                                            .team1?.teamSName ??
                                                        ''
                                                    : widget.upcomingMatchData
                                                            .team2?.teamSName ??
                                                        '',
                                                matchId: widget
                                                        .upcomingMatchData
                                                        .matchId ??
                                                    '',
                                                infoTap: () {
                                                  callNextScreen(context,
                                                      AppRoute.playerInfo,
                                                      argument: {
                                                        'player':
                                                            allTabsUnAnnouncePlayer[
                                                                tIndex][index],
                                                        'matchId': widget
                                                            .upcomingMatchData
                                                            .matchId,
                                                        'playerFullInfo': true,
                                                        'teamId': '',
                                                        'sportId': initialTab
                                                      });
                                                },
                                                disablePlayer: playerDisable(
                                                    allTabsUnAnnouncePlayer[
                                                            tIndex][
                                                        index]) /*selectedPlayer.any(
                                              (player) =>
                                          player.playerId ==
                                              unAnnounceCurrentTabPlayer[index].playerId)
                                          ? false
                                          : (wicketKeeperCount > 0 && tabController.index==0 && initialTab==1)
                                          ? true
                                          : false*/
                                                ,
                                                playerTypeColor: lightred,
                                              ),
                                            );
                                          },
                                        )
                                      ],
                                    ],
                                  )),
                                )
                        ],
                      );
                    }),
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
                                  if (selectedPlayer.isNotEmpty) {
                                    showModalBottomSheet(
                                      backgroundColor: transparent,
                                      context: context,
                                      useSafeArea: true,
                                      constraints: const BoxConstraints(
                                          maxWidth: double.infinity),
                                      isScrollControlled: true,
                                      builder: (BuildContext context) {
                                        return CreateTeamBottomSheet(
                                          team1SelectPlayerCount:
                                              team1PlayerCount.toString(),
                                          team2SelectPlayerCount:
                                              team2PlayerCount.toString(),
                                          creditCount: creditCount.toString(),
                                          contestId: widget.contestId,
                                          playerList: selectedPlayer,
                                          upcomingMatchModel:
                                              widget.upcomingMatchData,
                                          userName: userName ?? '',
                                          wkList: selectedWkPlayer,
                                          bowlerList: selectedBolPlayer,
                                          batterList: selectedBatPlayer,
                                          allRoundList: selectedArPlayer,
                                          captainId: captain.playerId ?? '',
                                          viceCaptainId:
                                              viceCaptain.playerId ?? '',
                                          showPoints: false,
                                          teamId: '',
                                          backupPlayer: const [],
                                          teamName: teamData.userTeamName ?? '',
                                          sportTab: initialTab,
                                        );
                                      },
                                    );
                                  }
                                },
                                child: Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                      border:
                                          Border.all(color: white40, width: 1),
                                      color: selectedPlayer.isNotEmpty
                                          ? blackBg
                                          : lightGrey,
                                      borderRadius: BorderRadius.circular(40)),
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
                                            .whiteSemiBold12Poppins(context),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              (playerModel?.data?[0].isLinuUpDeclare ?? false)
                                  ? (initialTab == 0 ||
                                          initialTab == 4 ||
                                          initialTab == 1)
                                      ? GestureDetector(
                                          onTap: () {
                                            /*callNextScreen(context, AppRoute.lineUp,
                                            argument: {
                                              'contestId': widget.contestId,
                                              'upcomingMatchModel':
                                                  widget.upcomingMatchData,
                                              'mode': widget.mode,
                                              'teamData': teamData,
                                              'selectedPlayer': selectedPlayer,
                                              'creditCount': creditCount,
                                              'viceCaptain':viceCaptain,
                                              'captain':captain
                                            });*/
                                            Navigator.of(context)
                                                .push(
                                              MaterialPageRoute(
                                                  builder: (context) => LineUp(
                                                      contestId:
                                                          widget.contestId,
                                                      upcomingMatchModel: widget
                                                          .upcomingMatchData,
                                                      mode: widget.mode,
                                                      teamData: teamData,
                                                      selectedPlayer:
                                                          selectedPlayer,
                                                      creditCount: creditCount,
                                                      viceCaptain: viceCaptain,
                                                      captain: captain)),
                                            )
                                                .then((val) {
                                              //getData();
                                              selectedPlayer = val['player'];
                                              batsmanCount = 0;
                                              creditCount = 100;
                                              bowlerCount = 0;
                                              wicketKeeperCount = 0;
                                              allRounderCount = 0;
                                              team1PlayerCount = 0;
                                              team2PlayerCount = 0;
                                              for (var player
                                                  in selectedPlayer) {
                                                if (player.teamId ==
                                                    widget.upcomingMatchData
                                                        .team1?.teamId
                                                        .toString()) {
                                                  creditCount = creditCount -
                                                      player.credits!
                                                          .toDouble();
                                                  team1PlayerCount++;
                                                } else if (player.teamId ==
                                                    widget.upcomingMatchData
                                                        .team2?.teamId
                                                        .toString()) {
                                                  creditCount = creditCount -
                                                      player.credits!
                                                          .toDouble();
                                                  team2PlayerCount++;
                                                }
                                              }

                                              for (var player
                                                  in selectedPlayer) {
                                                if (initialTab == 0) {
                                                  switch (player.role) {
                                                    case StringConstant.wkRole:
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                      break;
                                                    case StringConstant.allRole:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                      break;
                                                    case StringConstant.batRole:
                                                      batsmanCount =
                                                          batsmanCount + 1;
                                                      break;
                                                    case StringConstant
                                                          .bowlRole:
                                                      bowlerCount =
                                                          bowlerCount + 1;
                                                      break;
                                                    default:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                    //print('Unknown role: ${player.role}');
                                                  }
                                                } else if (initialTab == 1) {
                                                  switch (player.role) {
                                                    case StringConstant.gkRole:
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                      break;
                                                    case StringConstant.midRole:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                      break;
                                                    case StringConstant.forRole:
                                                      batsmanCount =
                                                          batsmanCount + 1;
                                                      break;
                                                    case StringConstant.defRole:
                                                      bowlerCount =
                                                          bowlerCount + 1;
                                                      break;
                                                    default:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                    //print('Unknown role: ${player.role}');
                                                  }
                                                } else if (initialTab == 2) {
                                                  switch (player.role) {
                                                    case StringConstant
                                                          .guardRole:
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                      break;
                                                    case StringConstant.forRole:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                      break;
                                                    case StringConstant
                                                          .centerRole:
                                                      batsmanCount =
                                                          batsmanCount + 1;
                                                      break;
                                                    default:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                    //print('Unknown role: ${player.role}');
                                                  }
                                                } else if (initialTab == 3) {
                                                  switch (player.role) {
                                                    case StringConstant.oFRole1:
                                                    case StringConstant.oFRole2:
                                                    case StringConstant.oFRole3:
                                                    case StringConstant.oFRole4:
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                      break;
                                                    case StringConstant.pRole:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                      break;
                                                    case StringConstant.iFRole1:
                                                    case StringConstant.iFRole2:
                                                    case StringConstant.iFRole3:
                                                    case StringConstant.iFRole4:
                                                      batsmanCount =
                                                          batsmanCount + 1;
                                                      break;
                                                    case StringConstant.cRole:
                                                      bowlerCount =
                                                          bowlerCount + 1;
                                                      break;
                                                    default:
                                                      batsmanCount =
                                                          batsmanCount + 1;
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
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                      break;
                                                    case StringConstant
                                                          .allRounderRole:
                                                      allRounderCount =
                                                          allRounderCount + 1;
                                                      break;
                                                    case StringConstant
                                                          .riderRole:
                                                      batsmanCount =
                                                          batsmanCount + 1;
                                                      break;
                                                    default:
                                                      wicketKeeperCount =
                                                          wicketKeeperCount + 1;
                                                    //print('Unknown role: ${player.role}');
                                                  }
                                                }
                                              }
                                              setState(() {});
                                            });
                                          },
                                          child: Padding(
                                            padding: const EdgeInsets.all(8.0),
                                            child: Row(
                                              children: [
                                                SvgPicture.asset(
                                                    ImagePathConstant.lineUp,
                                                    colorFilter:
                                                        const ColorFilter.mode(
                                                            white,
                                                            BlendMode.srcIn)),
                                                sbw(8),
                                                Text(
                                                  LocalizationService()
                                                      .getString('lineUp',
                                                          StringConstant.lineUp)
                                                      .toUpperCase(),
                                                  style: TextThemeFile
                                                      .whiteSemiBold12Poppins(
                                                          context),
                                                ),
                                                sbw(8),
                                              ],
                                            ),
                                          ),
                                        )
                                      : Container()
                                  : Container(),
                            ],
                          ),
                        ),
                        CustomButton(
                          title: '',
                          titleWidget: Text(
                            LocalizationService()
                                .getString('next', StringConstant.next)
                                .toUpperCase(),
                            style:
                                TextThemeFile.whiteSemiBold12Poppins(context),
                          ),
                          onPress: () {
                            if (((initialTab == 0 || initialTab == 1) &&
                                    selectedPlayer.length ==
                                        StringConstant.cricketTeamMember) ||
                                (initialTab == 2 &&
                                    selectedPlayer.length ==
                                        StringConstant.basketballTeamMember) ||
                                (initialTab == 3 &&
                                    selectedPlayer.length ==
                                        StringConstant.baseballTeamMember) ||
                                (initialTab == 4 &&
                                    selectedPlayer.length ==
                                        StringConstant.kabaddiTeamMember)) {
                              /*callNextScreen(
                        context, AppRoute.selectCaptainViewPage,
                        argument: {
                          'matchId': widget.upcomingMatchData.matchId,
                          'teamList': selectedPlayer,
                          'amount': widget.amount,
                          'contestId': widget.contestId,
                          'upcomingMatchModel':
                          widget.upcomingMatchData,
                          'captain': captain,
                          'viceCaptain': viceCaptain,
                          'mode': widget.mode,
                          'teamData': teamData,
                          'isLineUpDeclare': playerModel?.data?[0].isLineUpDeclare ?? false,
                          'isFromPrivateContest':widget.isFromPrivateContest
                        });*/
                              Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                      builder: (context) => SelectCaptainView(
                                            matchId: widget.upcomingMatchData
                                                    .matchId ??
                                                '',
                                            teamList: selectedPlayer,
                                            amount: widget.amount,
                                            contestId: widget.contestId,
                                            upcomingMatchModel:
                                                widget.upcomingMatchData,
                                            mode: widget.mode,
                                            isLineUpDeclare: playerModel
                                                    ?.data?[0]
                                                    .isLinuUpDeclare ??
                                                false,
                                            teamData: teamData,
                                            isFromPrivateContest:
                                                widget.isFromPrivateContest,
                                            guruTeamId: widget.guruTeamId,
                                            captain: teamData.captain,
                                            viceCaptain: teamData.viceCaptain,
                                            guruCaptainId: widget
                                                .teamData?.captain?.playerId,
                                            guruViceCaptainId: widget.teamData
                                                ?.viceCaptain?.playerId,
                                          ))).then((onValue) {
                                if (widget.isFromPrivateContest ?? false) {
                                  if (onValue != null) {
                                    Map<String, dynamic> data = {
                                      'upcomingMatchData':
                                          widget.upcomingMatchData,
                                      'teamIds': onValue
                                    };
                                    Navigator.pop(context, data);
                                  }
                                }
                              });
                            }
                          },
                          padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
                          margin: EdgeInsets.zero,
                          bgColor: (((initialTab == 0 || initialTab == 1) &&
                                      selectedPlayer.length ==
                                          StringConstant.cricketTeamMember) ||
                                  (initialTab == 2 &&
                                      selectedPlayer.length ==
                                          StringConstant
                                              .basketballTeamMember) ||
                                  (initialTab == 3 &&
                                      selectedPlayer.length ==
                                          StringConstant.baseballTeamMember) ||
                                  (initialTab == 4 &&
                                      selectedPlayer.length ==
                                          StringConstant.kabaddiTeamMember))
                              ? green
                              : blackBg.withOpacity(0.5),
                          //  height: getHeight(45, context),

                          borderRadius: 45,
                          textStyle: TextThemeFile.white14Poppins(context),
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

  void bottomSheetFilter() {
    showModalBottomSheet(
      backgroundColor: white,
      isDismissible: true,
      context: context,
      isScrollControlled: true,
      builder: (BuildContext context) {
        return StatefulBuilder(
            builder: (BuildContext context, StateSetter setState) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(12, 10, 30, 0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    InkWell(
                      onTap: () {
                        pop(context);
                      },
                      child: const Icon(
                        Icons.clear,
                        size: 30,
                      ),
                    ),
                    Expanded(
                      child: Text(
                        LocalizationService().getString(
                            'applyFilter', StringConstant.applyFilter),
                        style: TextThemeFile.black12SemiBoldPoppins(context),
                        textAlign: TextAlign.center,
                      ),
                    ),
                    Container(),
                  ],
                ),
              ),
              // Text(
              //   LocalizationService().getString('lineUpAnno', StringConstant.lineUpAnno),
              //   style: TextThemeFile.activeText12Poppins(context),
              // ),
              sb(5),
              divider(),
              Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: CustomListTile(
                  height: 45,
                  title: LocalizationService()
                      .getString('inThisMatch', StringConstant.inThisMatch),
                  color: fieldBoxBg,
                  titleTextStyle: TextThemeFile.black12SemiBoldPoppins(context),
                ),
              ),
              ...List.generate(2, (index) {
                return Column(
                  children: [
                    RadioListTile<int>(
                      contentPadding: const EdgeInsets.fromLTRB(16, 0, 10, 0),
                      title: Row(
                        children: [
                          Text(getOptionName(index),
                              style:
                                  TextThemeFile.black14MediumPoppins(context)),
                          Container(
                            height: getHeight(4, context),
                            width: getWidth(4, context),
                            margin: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                            decoration: BoxDecoration(
                                color: activeText,
                                borderRadius: BorderRadius.circular(15)),
                          ),
                          Text(getSuffix(index),
                              style: TextThemeFile.activeText14MediumPoppins(
                                  context)),
                        ],
                      ),
                      value: index + 1,
                      groupValue: selectedValue,
                      controlAffinity: ListTileControlAffinity.trailing,
                      onChanged: (int? value) {
                        setState(() {
                          selectedValue = value!;
                        });
                        updateSelectedText(value!, index);
                      },
                    ),
                    divider()
                  ],
                );
              }),
              Padding(
                padding: const EdgeInsets.only(left: 6.0),
                child: CustomListTile(
                  height: 45,
                  title: LocalizationService()
                      .getString('inThisTour', StringConstant.inThisTour),
                  color: fieldBoxBg,
                  titleTextStyle: TextThemeFile.black12SemiBoldPoppins(context),
                ),
              ),
              divider(),
              ...List.generate(5, (index) {
                return Column(
                  children: [
                    RadioListTile<int>(
                      contentPadding: const EdgeInsets.fromLTRB(16, 0, 10, 0),
                      title: Row(
                        children: [
                          Text(getOptionName(index + 2),
                              style:
                                  TextThemeFile.black14MediumPoppins(context)),
                          index + 2 == 3 || index + 2 == 4
                              ? Container()
                              : Container(
                                  height: getHeight(4, context),
                                  width: getWidth(4, context),
                                  margin: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                                  decoration: BoxDecoration(
                                      color: activeText,
                                      borderRadius: BorderRadius.circular(15)),
                                ),
                          Text(getSuffix(index + 2),
                              style: TextThemeFile.activeText14MediumPoppins(
                                  context)),
                        ],
                      ),
                      value: index + 3,
                      groupValue: selectedValue,
                      controlAffinity: ListTileControlAffinity.trailing,
                      onChanged: (int? value) {
                        setState(() {
                          selectedValue = value!;
                        });
                        updateSelectedText(value!, index + 2);
                      },
                    ),
                    divider()
                  ],
                );
              }),
            ],
          );
        });
      },
    );
  }

  void updateSelectedText(int value, int index) {
    setState(() {
      selectedValue = value;

      selectedText =
          getSuffix(index).isNotEmpty ? getSuffix(index) : getOptionName(index);
    });
  }

  String getSuffix(int index) {
    final suffixes = [
      LocalizationService()
          .getString('prByC', StringConstant.prByC)
          .toUpperCase(),
      LocalizationService()
          .getString('prByVC', StringConstant.prByVC)
          .toUpperCase(),
      LocalizationService()
          .getString('points', StringConstant.points)
          .toUpperCase(),
      LocalizationService()
          .getString('avgPoints', StringConstant.avgPoints)
          .toUpperCase(),
      '',
      '',
      LocalizationService()
          .getString('matches', StringConstant.matches)
          .toUpperCase(),
    ];
    return suffixes[index];
  }

  String getOptionName(int index) {
    final options = [
      LocalizationService().getString('captainBy', StringConstant.captainBy),
      LocalizationService()
          .getString('viceCaptainBy', StringConstant.viceCaptainBy),
      LocalizationService()
          .getString('totalPoints', StringConstant.totalPoints),
      LocalizationService()
          .getString('averagePoints', StringConstant.averagePoints),
      LocalizationService().getString('runs', StringConstant.runs),
      LocalizationService().getString('wicket', StringConstant.wicket),
      LocalizationService()
          .getString('noMatchesPlayed', StringConstant.noMatchesPlayed),
      // '% Captain By',
      // '% Vice Captain By',
      // 'Total Points',
      // 'Average Points ',
      // 'Runs',
      // 'Wicket',
      // 'Number of Matches Played',
    ];
    return options[index];
  }

  bool playerDisable(Players player) {
    bool playerIsDisable = false;
    if (initialTab == 0) {
      if (selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      } else if ((team1PlayerCount >
                  StringConstant.cricketMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.cricketMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team1?.teamId.toString()) ||
          (team2PlayerCount > StringConstant.cricketMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.cricketMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team2?.teamId.toString())) {
        playerIsDisable = true;
      } else if ((tabController.index == 0 &&
              wicketKeeperCount ==
                  (StringConstant.cricketTeamMember -
                      batsmanCount -
                      remainingBatsmanCount -
                      bowlerCount -
                      remainingBowlerCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 1 &&
              batsmanCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 2 &&
              allRounderCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 3 &&
              bowlerCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      allRounderCount -
                      remainingAllRounderCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else {
        playerIsDisable = false;
      }
    } else if (initialTab == 1) {
      if (selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      } else if ((team1PlayerCount >
                  StringConstant.footballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.footballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team1?.teamId.toString()) ||
          (team2PlayerCount > StringConstant.footballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.footballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team2?.teamId.toString())) {
        playerIsDisable = true;
      } else if (wicketKeeperCount > 0 && tabController.index == 0) {
        playerIsDisable = true;
      } else if ((tabController.index == 1 &&
              batsmanCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 2 &&
              allRounderCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 3 &&
              bowlerCount ==
                  (StringConstant.cricketTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      allRounderCount -
                      remainingAllRounderCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else {
        playerIsDisable = false;
      }
    } else if (initialTab == 2) {
      if (selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      } else if ((team1PlayerCount >
                  StringConstant.basketballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.basketballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team1?.teamId.toString()) ||
          (team2PlayerCount > StringConstant.basketballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.basketballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team2?.teamId.toString())) {
        playerIsDisable = true;
      } else if ((tabController.index == 0 &&
              wicketKeeperCount ==
                  (StringConstant.basketballTeamMember -
                      batsmanCount -
                      remainingBatsmanCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 1 &&
              batsmanCount ==
                  (StringConstant.basketballTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 2 &&
              allRounderCount ==
                  (StringConstant.basketballTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else {
        playerIsDisable = false;
      }
    } else if (initialTab == 3) {
      if (selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      } else if ((team1PlayerCount >
                  StringConstant.baseballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.baseballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team1?.teamId.toString()) ||
          (team2PlayerCount > StringConstant.baseballMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.baseballMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team2?.teamId.toString())) {
        playerIsDisable = true;
      } else if (allRounderCount > 0 && tabController.index == 2) {
        playerIsDisable = true;
      } else if (bowlerCount > 0 && tabController.index == 3) {
        playerIsDisable = true;
      } else if ((tabController.index == 0 &&
              wicketKeeperCount ==
                  (StringConstant.baseballTeamMember -
                      batsmanCount -
                      remainingBatsmanCount -
                      bowlerCount -
                      remainingBowlerCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 1 &&
              batsmanCount ==
                  (StringConstant.baseballTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 2 &&
              allRounderCount ==
                  (StringConstant.baseballTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      bowlerCount -
                      remainingBowlerCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 3 &&
              bowlerCount ==
                  (StringConstant.baseballTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      allRounderCount -
                      remainingAllRounderCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else {
        playerIsDisable = false;
      }
    } else if (initialTab == 4) {
      if (selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      } else if ((team1PlayerCount >
                  StringConstant.kabaddiMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.kabaddiMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team1?.teamId.toString()) ||
          (team2PlayerCount > StringConstant.kabaddiMaxPlayerFromOneTeam &&
              selectedPlayer.length >
                  StringConstant.kabaddiMaxPlayerFromOneTeam &&
              player.teamId ==
                  widget.upcomingMatchData.team2?.teamId.toString())) {
        playerIsDisable = true;
      } else if ((tabController.index == 0 &&
              wicketKeeperCount ==
                  (StringConstant.kabaddiTeamMember -
                      batsmanCount -
                      remainingBatsmanCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 1 &&
              batsmanCount ==
                  (StringConstant.kabaddiTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      allRounderCount -
                      remainingAllRounderCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else if ((tabController.index == 2 &&
              allRounderCount ==
                  (StringConstant.kabaddiTeamMember -
                      wicketKeeperCount -
                      remainingWicketKeeperCount -
                      batsmanCount -
                      remainingBatsmanCount)) ||
          !(creditCount - player.credits.toDouble() >= 0)) {
        playerIsDisable = true;
      } else {
        playerIsDisable = false;
      }
    }

    return playerIsDisable;
  }
}
