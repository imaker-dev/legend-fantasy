import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_create_team_player_card.dart';
import 'package:fantasy_app/Custom/custom_create_team_player_credit_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/Views/CreateTeam/line_up.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';
import 'package:fantasy_app/main.dart';

class CreateTeamTabView extends StatefulWidget {
  final String contestId;
  final String teamId;
  final String? guruTeamId;
  final int amount;
  final UpcomingMatchData upcomingMatchData;
  final String mode;

  const CreateTeamTabView(
      {super.key,
      required this.contestId,
      required this.teamId,
      required this.amount,
      required this.mode,
      required this.upcomingMatchData,
      this.guruTeamId});

  @override
  State<CreateTeamTabView> createState() => _CreateTeamTabViewState();
}

class _CreateTeamTabViewState extends State<CreateTeamTabView>
    with TickerProviderStateMixin {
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
  String selectedText = 'POINTS';

  TeamData teamData = TeamData();
  AnimationController? _controller;
  Animation<double>? _vibrateAnimation;
  bool _limitReached = false;

  @override
  void initState() {
    super.initState();
    if (initialTab == 0 || initialTab == 1 || initialTab == 3) {
      tabLength = 4;
    } else if (initialTab == 2) {
      tabLength = 3;
    }
    tabController = TabController(vsync: this, length: tabLength);
    tabController.addListener(_handleTabSelection);

    _controller = AnimationController(
      duration: const Duration(
          milliseconds: 500), // Short duration for quick vibration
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
    setState(() {
      if (tabController.index == 0) {
        currentTabPlayer = wicketKeeper;
        benchCurrentTabPlayer = benchWicketKeeper;
        unAnnounceCurrentTabPlayer = unannWicketKeeper;
      } else if (tabController.index == 1) {
        currentTabPlayer = batsman;
        benchCurrentTabPlayer = benchBatsman;
        unAnnounceCurrentTabPlayer = unannBatsman;
      } else if (tabController.index == 2) {
        currentTabPlayer = allRounder;
        benchCurrentTabPlayer = benchAllRounder;
        unAnnounceCurrentTabPlayer = unannAllRounder;
      } else if (tabController.index == 3) {
        currentTabPlayer = bowler;
        benchCurrentTabPlayer = benchBowler;
        unAnnounceCurrentTabPlayer = unannBowler;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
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
              GestureDetector(
                onTap: () {},
                child: SvgPicture.asset(
                  height: 30,
                  width: 30,
                  ImagePathConstant.question,
                  color: white,
                ),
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
              if (tabController.index == 0) {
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
              }

              if (widget.teamId.isNotEmpty) {
                context.read<CreateTeamCubit>().getTeamUsingId(
                      widget.teamId,
                    );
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
                        initialTab == 3)) {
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

                  if (tabController.index == 0) {
                    wicketKeeperCount = wicketKeeperCount + 1;
                    remainingWicketKeeperCount = 0;
                    selectedWkPlayer.add(state.players);
                  } else if (tabController.index == 1) {
                    batsmanCount = batsmanCount + 1;
                    remainingBatsmanCount = 0;
                    selectedBatPlayer.add(state.players);
                  } else if (tabController.index == 2) {
                    allRounderCount = allRounderCount + 1;
                    remainingAllRounderCount = 0;
                    selectedArPlayer.add(state.players);
                  } else if (tabController.index == 3) {
                    bowlerCount = bowlerCount + 1;
                    remainingBowlerCount = 0;
                    selectedBolPlayer.add(state.players);
                  }
                }
              }
            }
            if (state is CreateTeamRemovePlayer) {
              if (selectedPlayer.length > 0) {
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
                //selectedPlayer.remove(state.players);
                if (tabController.index == 0) {
                  wicketKeeperCount = wicketKeeperCount - 1;
                  remainingWicketKeeperCount = wicketKeeperCount == 0 ? 1 : 0;
                  selectedWkPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (tabController.index == 1) {
                  batsmanCount = batsmanCount - 1;
                  remainingBatsmanCount = batsmanCount == 0 ? 1 : 0;
                  selectedBatPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (tabController.index == 2) {
                  allRounderCount = allRounderCount - 1;
                  remainingAllRounderCount = allRounderCount == 0 ? 1 : 0;
                  selectedArPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                } else if (tabController.index == 3) {
                  bowlerCount = bowlerCount - 1;
                  remainingBowlerCount = bowlerCount == 0 ? 1 : 0;
                  selectedBolPlayer.removeWhere((selected) =>
                      selected.playerId == state.players.playerId);
                }
              }
            }
          },
          child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
            //buildWhen: (prev,current) => (current is CreateTeamApiSucess),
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
                                      ? 'Maximum of 10 players From one team'
                                      : initialTab == 1
                                          ? 'Maximum of 7 players From one team'
                                          : initialTab == 2
                                              ? 'Maximum of 5 players From one team'
                                              : initialTab == 3
                                                  ? 'Maximum of 6 players From one team'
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
                                            StringConstant.guruStats,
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
                                        StringConstant.guruStatsTagLine,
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
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                    child: Row(
                      children: [
                        Expanded(
                            child: Text(
                          'Select Players',
                          style: TextThemeFile.black12Bold(context),
                        )),
                        InkWell(
                          overlayColor: WidgetStateProperty.all(transparent),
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
                        Expanded(
                            flex: 4,
                            child: Text(
                              StringConstant.selectedBy.toUpperCase(),
                              style: TextThemeFile.activeText12Poppins(context),
                            )),
                        Expanded(
                          flex: 2,
                          child: InkWell(
                            onTap: () {
                              pointsFilterClick = !pointsFilterClick;
                              setState(() {});
                            },
                            child: Row(
                              children: [
                                Text(
                                  selectedText,
                                  style: TextThemeFile.activeText12Poppins(
                                      context),
                                ),
                                sbw(3),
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
                        Expanded(
                          flex: 2,
                          child: InkWell(
                            onTap: () {
                              creditsFilterClick = !creditsFilterClick;
                              setState(() {});
                            },
                            child: Row(
                              children: [
                                Text(
                                  StringConstant.credits.toUpperCase(),
                                  style: TextThemeFile.activeText12Poppins(
                                      context),
                                ),
                                sbw(3),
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
                          (state is CreateTeamInitial) /*||true*/
                      ? Expanded(
                          child: CustomLoaderSkeleton(
                              padding: EdgeInsets.zero,
                              separatorBuilderHeight: 0,
                              widget: Container(
                                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                                height: 80,
                                decoration: BoxDecoration(
                                    //borderRadius: BorderRadius.circular(16),
                                    border: const Border(
                                        bottom: BorderSide(
                                            color: devinderColor, width: 1)),
                                    color: arrowBackground.withOpacity(0.2)),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  mainAxisAlignment: MainAxisAlignment.center,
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
                                            margin: const EdgeInsets.only(
                                                left: 8, top: 0, bottom: 0),
                                            child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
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
                                                      height:
                                                          getHeight(8, context),
                                                      width:
                                                          getWidth(8, context),
                                                      margin: const EdgeInsets
                                                          .fromLTRB(4, 0, 4, 0),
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
                                                          const EdgeInsets.only(
                                                              right: 4),
                                                      decoration:
                                                          const BoxDecoration(
                                                        color: activeText,
                                                      ),
                                                    ),
                                                    Container(
                                                      height: 10,
                                                      width: 40,
                                                      color: devinderColor,
                                                    ),
                                                  ],
                                                ),
                                                Container(
                                                  margin: const EdgeInsets.only(
                                                      top: 5),
                                                  width: 50,
                                                  height: 15,
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          6, 2, 6, 2),
                                                  decoration: BoxDecoration(
                                                      color: devinderColor,
                                                      borderRadius:
                                                          BorderRadius.circular(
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
                                                .activeText14Poppins(context),
                                          ),
                                        ),
                                        Expanded(
                                          flex: 1,
                                          child: Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text('0',
                                                  style: TextThemeFile
                                                      .black14RegularPoppins(
                                                          context)),
                                              Container(
                                                height: 24,
                                                width: 24,
                                                alignment: Alignment.center,
                                                decoration: BoxDecoration(
                                                    color: green,
                                                    borderRadius:
                                                        BorderRadius.circular(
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
                            if (currentTabPlayer.isNotEmpty &&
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
                                    padding:
                                        const EdgeInsets.fromLTRB(40, 2, 40, 2),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: const BoxDecoration(
                                        color: darkGreen,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(8),
                                            bottomRight: Radius.circular(8))),
                                    child: Text(
                                      'Announced',
                                      style:
                                          TextThemeFile.white14Poppins(context),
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
                              itemCount: currentTabPlayer.length,
                              itemBuilder: (context, index) {
                                return InkWell(
                                  onTap: () {
                                    if (playerDisable(
                                        currentTabPlayer[index])) {
                                      _triggerLimitReachedAnimation();
                                    }
                                  },
                                  child: CustomCreateTeamPlayerCard(
                                    playerId:
                                        '${currentTabPlayer[index].playerId ?? 0}',
                                    playerName:
                                        currentTabPlayer[index].name ?? '',
                                    playerCredit:
                                        '${currentTabPlayer[index].credits}',
                                    playerPoint:
                                        currentTabPlayer[index].points ?? '',
                                    playerSelectedPr: currentTabPlayer[index]
                                            .selectionPercentage ??
                                        '',
                                    isPlayLastMatch: true,
                                    playerImageUrl:
                                        currentTabPlayer[index].image ??
                                            ImagePathConstant.networkImage2,
                                    cardBgColor: lightRed,
                                    addToTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .addPlayer(currentTabPlayer[index]);
                                    },
                                    removeFromTeam: (playerId) {
                                      context
                                          .read<CreateTeamCubit>()
                                          .removePlayer(
                                              currentTabPlayer[index]);
                                    },
                                    isPlayerInTeam: selectedPlayer.any(
                                        (player) =>
                                            player.playerId ==
                                            currentTabPlayer[index].playerId),
                                    length: selectedPlayer.length,
                                    teamName: widget
                                                .upcomingMatchData.team1?.teamId
                                                .toString() ==
                                            currentTabPlayer[index].teamId
                                        ? widget.upcomingMatchData.team1
                                                ?.teamSName ??
                                            ''
                                        : widget.upcomingMatchData.team2
                                                ?.teamSName ??
                                            '',
                                    matchId:
                                        widget.upcomingMatchData.matchId ?? '',
                                    infoTap: () {
                                      callNextScreen(
                                          context, AppRoute.playerInfo,
                                          argument: {
                                            'player': currentTabPlayer[index],
                                            'matchId': widget
                                                .upcomingMatchData.matchId,
                                            'playerFullInfo': true,
                                            'teamId': '',
                                            'sportId': initialTab
                                          });
                                    },
                                    disablePlayer:
                                        playerDisable(currentTabPlayer[index]),
                                    /* selectedPlayer.any(
                                        (player) =>
                                    player.playerId ==
                                        currentTabPlayer[index].playerId) ?false:(wicketKeeperCount>0 && tabController.index==0 && initialTab==1)?true:false,*/
                                    playerTypeColor: green,
                                  ),
                                );
                              },
                            ),
                            if (benchCurrentTabPlayer.isNotEmpty) ...[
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
                                    padding:
                                        const EdgeInsets.fromLTRB(40, 2, 40, 2),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: const BoxDecoration(
                                        color: splashBgColor,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(8),
                                            bottomRight: Radius.circular(8))),
                                    child: Text(
                                      'Substitute',
                                      style:
                                          TextThemeFile.white14Poppins(context),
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
                                itemCount: benchCurrentTabPlayer.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      if (playerDisable(
                                          benchCurrentTabPlayer[index])) {
                                        _triggerLimitReachedAnimation();
                                      }
                                    },
                                    child: CustomCreateTeamPlayerCard(
                                      playerId:
                                          '${benchCurrentTabPlayer[index].playerId ?? 0}',
                                      playerName:
                                          benchCurrentTabPlayer[index].name ??
                                              '',
                                      playerCredit:
                                          '${benchCurrentTabPlayer[index].credits}',
                                      playerPoint:
                                          benchCurrentTabPlayer[index].points ??
                                              '',
                                      playerSelectedPr:
                                          benchCurrentTabPlayer[index]
                                                  .selectionPercentage ??
                                              '',
                                      isPlayLastMatch: true,
                                      playerImageUrl:
                                          benchCurrentTabPlayer[index].image ??
                                              ImagePathConstant.networkImage2,
                                      cardBgColor: lightRed,
                                      addToTeam: (playerId) {
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(
                                                benchCurrentTabPlayer[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(
                                                benchCurrentTabPlayer[index]);
                                      },
                                      isPlayerInTeam: selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              benchCurrentTabPlayer[index]
                                                  .playerId),
                                      length: selectedPlayer.length,
                                      teamName: widget.upcomingMatchData.team1
                                                  ?.teamId
                                                  .toString() ==
                                              benchCurrentTabPlayer[index]
                                                  .teamId
                                          ? widget.upcomingMatchData.team1
                                                  ?.teamSName ??
                                              ''
                                          : widget.upcomingMatchData.team2
                                                  ?.teamSName ??
                                              '',
                                      matchId:
                                          widget.upcomingMatchData.matchId ??
                                              '',
                                      infoTap: () {
                                        callNextScreen(
                                            context, AppRoute.playerInfo,
                                            argument: {
                                              'player':
                                                  benchCurrentTabPlayer[index],
                                              'matchId': widget
                                                  .upcomingMatchData.matchId,
                                              'playerFullInfo': true,
                                              'teamId': '',
                                              'sportId': initialTab
                                            });
                                      },
                                      disablePlayer: playerDisable(
                                          benchCurrentTabPlayer[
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
                            if (unAnnounceCurrentTabPlayer.isNotEmpty) ...[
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
                                    padding:
                                        const EdgeInsets.fromLTRB(40, 2, 40, 2),
                                    margin: const EdgeInsets.only(bottom: 12),
                                    decoration: const BoxDecoration(
                                        color: lightred,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(8),
                                            bottomRight: Radius.circular(8))),
                                    child: Text(
                                      'Unannounced',
                                      style:
                                          TextThemeFile.white14Poppins(context),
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
                                itemCount: unAnnounceCurrentTabPlayer.length,
                                itemBuilder: (context, index) {
                                  return InkWell(
                                    onTap: () {
                                      if (playerDisable(
                                          unAnnounceCurrentTabPlayer[index])) {
                                        _triggerLimitReachedAnimation();
                                      }
                                    },
                                    child: CustomCreateTeamPlayerCard(
                                      playerId:
                                          '${unAnnounceCurrentTabPlayer[index].playerId ?? 0}',
                                      playerName:
                                          unAnnounceCurrentTabPlayer[index]
                                                  .name ??
                                              '',
                                      playerCredit:
                                          '${unAnnounceCurrentTabPlayer[index].credits}',
                                      playerPoint:
                                          unAnnounceCurrentTabPlayer[index]
                                                  .points ??
                                              '',
                                      playerSelectedPr:
                                          unAnnounceCurrentTabPlayer[index]
                                                  .selectionPercentage ??
                                              '',
                                      isPlayLastMatch: true,
                                      playerImageUrl:
                                          unAnnounceCurrentTabPlayer[index]
                                                  .image ??
                                              ImagePathConstant.networkImage2,
                                      cardBgColor: lightRed,
                                      addToTeam: (playerId) {
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(
                                                unAnnounceCurrentTabPlayer[
                                                    index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(
                                                unAnnounceCurrentTabPlayer[
                                                    index]);
                                      },
                                      isPlayerInTeam: selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              unAnnounceCurrentTabPlayer[index]
                                                  .playerId),
                                      length: selectedPlayer.length,
                                      teamName: widget.upcomingMatchData.team1
                                                  ?.teamId
                                                  .toString() ==
                                              unAnnounceCurrentTabPlayer[index]
                                                  .teamId
                                          ? widget.upcomingMatchData.team1
                                                  ?.teamSName ??
                                              ''
                                          : widget.upcomingMatchData.team2
                                                  ?.teamSName ??
                                              '',
                                      matchId:
                                          widget.upcomingMatchData.matchId ??
                                              '',
                                      infoTap: () {
                                        callNextScreen(
                                            context, AppRoute.playerInfo,
                                            argument: {
                                              'player':
                                                  unAnnounceCurrentTabPlayer[
                                                      index],
                                              'matchId': widget
                                                  .upcomingMatchData.matchId,
                                              'playerFullInfo': true,
                                              'teamId': '',
                                              'sportId': initialTab
                                            });
                                      },
                                      disablePlayer: playerDisable(
                                          unAnnounceCurrentTabPlayer[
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
                        ))),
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
                                        StringConstant.preview.toUpperCase(),
                                        style: TextThemeFile
                                            .whiteSemiBold12Poppins(context),
                                      )
                                    ],
                                  ),
                                ),
                              ),
                              (playerModel?.data?[0].isLinuUpDeclare ?? false)
                                  ? (initialTab == 0)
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
                                                  color: white,
                                                ),
                                                sbw(8),
                                                Text(
                                                  StringConstant.lineUp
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
                            StringConstant.next.toUpperCase(),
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
                                        StringConstant.baseballTeamMember)) {
                              callNextScreen(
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
                                    'isLineUpDeclare':
                                        playerModel?.data?[0].isLinuUpDeclare ??
                                            false,
                                    'guruTeamId': widget.guruTeamId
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
                                          StringConstant.baseballTeamMember))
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
                        StringConstant.applyFilter,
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
                  title: "In this match",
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
                  title: "In this tour",
                  color: fieldBoxBg,
                  titleTextStyle: TextThemeFile.black12SemiBoldPoppins(context),
                ),
              ),
              divider(),
              ...List.generate(6, (index) {
                return Column(
                  children: [
                    RadioListTile<int>(
                      contentPadding: const EdgeInsets.fromLTRB(16, 0, 10, 0),
                      title: Row(
                        children: [
                          Text(getOptionName(index + 2),
                              style:
                                  TextThemeFile.black14MediumPoppins(context)),
                          index + 2 == 4 || index + 2 == 5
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
    const suffixes = [
      '% C BY',
      '% VC BY',
      'POINTS',
      'AVG POINTS',
      '',
      '',
      '% DT',
      'MATCHES',
    ];
    return suffixes[index];
  }

  String getOptionName(int index) {
    const options = [
      '% Captain By',
      '% Vice Captain By',
      'Total Points',
      'Average Points',
      'Runs',
      'Wicket',
      '% Legend Team',
      'Number of Matches Played',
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
    }

    return playerIsDisable;
  }
}
