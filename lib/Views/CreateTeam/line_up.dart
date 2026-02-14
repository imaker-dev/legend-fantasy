import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_lineup_left_card.dart';
import 'package:fantasy_app/Custom/custom_lineup_right_card.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/create_team_repo.dart';
import 'package:fantasy_app/bloc_files/create_team_bloc/create_team_cubit.dart';
import 'package:fantasy_app/main.dart';

class LineUp extends StatefulWidget {
  final String contestId;
  final UpcomingMatchData upcomingMatchModel;
  final Players? captain;
  final Players? viceCaptain;
  final String mode;
  final TeamData teamData;
  final double creditCount;
  final List<Players> selectedPlayer;

  const LineUp(
      {super.key,
      required this.contestId,
      required this.upcomingMatchModel,
      this.captain,
      this.viceCaptain,
      required this.mode,
      required this.teamData,
      required this.selectedPlayer,
      required this.creditCount});

  @override
  State<LineUp> createState() => _LineUpState();
}

class _LineUpState extends State<LineUp> {
  bool onClickSel = false;

  CreateTeamRepo createTeamRepo = CreateTeamRepo();
  List<Players> team1Announced = [];
  List<Players> team2Announced = [];
  List<Players> team1UnAnnounced = [];
  List<Players> team2UnAnnounced = [];
  List<Players> team1Bench = [];
  List<Players> team2Bench = [];
  PlayerModel? playerModel;
  int team1PlayerCount = 0;
  int team2PlayerCount = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    for(var player in widget.selectedPlayer){
      if(player.teamId==widget.upcomingMatchModel.team1?.teamId.toString()){
        team1PlayerCount++;
      }else if(player.teamId==widget.upcomingMatchModel.team2?.teamId.toString()){
        team2PlayerCount++;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async{
        Navigator.pop(context,{'player':widget.selectedPlayer,});
       return false;
      },
      child: Scaffold(
        backgroundColor: white,
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(48),
            child: GradientAppBar(
              title: '',
              onTap: (){
                Navigator.pop(context,{'player':widget.selectedPlayer,});
              },
              titleWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text( LocalizationService().getString('createTeam',StringConstant.createTeam),
                    style: TextThemeFile.white18BoldKunnari(context),
                  ),
                  CustomTimer(isShowDeadlineBottomSheet: true,startDate: widget.upcomingMatchModel.startDate ?? '0', textStyle: TextThemeFile.white14BoldKunnari(context),),
                  /*Text(
                    calculateTimeUntilMatchStart(int.parse(widget.upcomingMatchModel.startDate ?? '0')),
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
                    .getMatchPlayers(widget.upcomingMatchModel.matchId ??
                        '');
                // context.read<CreateTeamCubit>().getMatchPlayers('103294');
              }
              if (state is CreateTeamApiSucess) {

                playerModel = state.playerModel;
                team1Announced =
                    state.playerModel.data?[0].lineUpPlayers?.playing ?? [];
                team2Announced =
                    state.playerModel.data?[1].lineUpPlayers?.playing ?? [];
                team1Bench =
                    state.playerModel.data?[0].lineUpPlayers?.bench ?? [];
                team2Bench =
                    state.playerModel.data?[1].lineUpPlayers?.bench ?? [];
                List<Players> totalUnAnnPlayers = [];
                totalUnAnnPlayers = [
                  ...state.unannAllRounder,
                  ...state.unannBatsman,
                  ...state.unannBowler,
                  ...state.unannWicketKeeper
                ];
                team1UnAnnounced = totalUnAnnPlayers
                    .where((players) =>
                        players.teamId == widget.upcomingMatchModel.team1?.teamId.toString())
                    .toList();
                team2UnAnnounced = totalUnAnnPlayers
                    .where((players) =>
                        players.teamId == widget.upcomingMatchModel.team2?.teamId.toString())
                    .toList();
              }
              if (state is CreateTeamApiFailure) {
                showTopSnackBar(context, state.error, errorToast);
                // showToast(state.error, errorToast);
              }
              if (state is CreateTeamAddPlayer) {
                if(widget.selectedPlayer.length<11){
                  widget.selectedPlayer.add(state.players);
                }

              }
              if (state is CreateTeamRemovePlayer) {
                if(widget.selectedPlayer.length >0){
                  widget.selectedPlayer.removeWhere(
                          (selected) => selected.playerId == state.players.playerId);
                }
              }
            },
            child: BlocBuilder<CreateTeamCubit, CreateTeamState>(
              builder: (context, state) {
                if (state is CreateTeamInitial) {
                  context.read<CreateTeamCubit>().callAPI();
                }
                return (state is CreateTeamApiLoading)? Center(child: showProgressBar(),) : Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.fromLTRB(12, 12, 12, 0),
                      width: deviceWidth(context),
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            end: Alignment.centerRight,
                            colors: [dashboardGradient1, dashboardGradient2],
                            stops: [0.2, 1.0]),
                      ),
                      child: Column(
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              Container(
                                height: getHeight(40, context),
                                width: getWidth(40, context),
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Image.network(
                                  widget.upcomingMatchModel.team1Image == ''
                                      ? ImagePathConstant.networkImage2
                                      : widget.upcomingMatchModel.team1Image ??
                                          ImagePathConstant.networkImage2,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.upcomingMatchModel.team1?.teamSName ??
                                        '',
                                    style: TextThemeFile.white05Opacity14Poppins(
                                        context),
                                  ),
                                  Text(
                                    team1PlayerCount.toString(),
                                    style: TextThemeFile.white14Poppins(context),
                                  ),
                                ],
                              ),
                              sbw(10),
                              Container(
                                decoration: BoxDecoration(
                                    color: white.withOpacity(.3),
                                    borderRadius: BorderRadius.circular(8)),
                                child: Row(
                                  children: [
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          onClickSel = false;
                                        });
                                      },
                                      child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: onClickSel == false
                                                  ? darkGreen
                                                  : transparent,
                                              borderRadius:
                                                  const BorderRadius.only(
                                                      topLeft: Radius.circular(8),
                                                      bottomLeft:
                                                          Radius.circular(8))),
                                          child: Text( LocalizationService().getString('points',StringConstant.points),
                                            style: TextThemeFile.white14Poppins(
                                                context),
                                          )),
                                    ),
                                    GestureDetector(
                                      onTap: () {
                                        setState(() {
                                          onClickSel = true;
                                        });
                                      },
                                      child: Container(
                                          padding: const EdgeInsets.all(12),
                                          decoration: BoxDecoration(
                                              color: onClickSel == true
                                                  ? darkGreen
                                                  : transparent,
                                              borderRadius:
                                                  const BorderRadius.only(
                                                      topRight:
                                                          Radius.circular(8),
                                                      bottomRight:
                                                          Radius.circular(8))),
                                          child: Text( LocalizationService().getString('selByPer',StringConstant.selByPer),
                                            style: TextThemeFile.white14Poppins(context),
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                              sbw(10),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    widget.upcomingMatchModel.team2?.teamSName ??
                                        '',
                                    style: TextThemeFile.white05Opacity14Poppins(
                                        context),
                                  ),
                                  Text(
                                    team2PlayerCount.toString(),
                                    style: TextThemeFile.white14Poppins(context),
                                  ),
                                ],
                              ),
                              Container(
                                height: getHeight(40, context),
                                width: getWidth(40, context),
                                padding: const EdgeInsets.all(2),
                                decoration: BoxDecoration(
                                    color: white,
                                    borderRadius: BorderRadius.circular(5)),
                                child: Image.network(
                                  widget.upcomingMatchModel.team2Image == ''
                                      ? ImagePathConstant.networkImage2
                                      : widget.upcomingMatchModel.team2Image ??
                                          ImagePathConstant.networkImage2,
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                          sb(10),
                          Card(
                            elevation: 5,
                            child: Container(
                              width: 220,
                              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
                              decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                      end: Alignment.centerRight,
                                      colors: [dashboardGradient2, mainColor],
                                      stops: [0.2, 1.0]),
                                  borderRadius: BorderRadius.only(
                                      topLeft: Radius.circular(12),
                                      topRight: Radius.circular(12))),
                              child: Column(
                                children: [
                                  Text( LocalizationService().getString('totalSelection',StringConstant.totalSelection),
                                    style: TextThemeFile.white11Medium(context),
                                  ),
                                  RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: widget.selectedPlayer.length
                                              .toString(),
                                          style: TextThemeFile.lightGreen13Medium(
                                              context)),
                                      TextSpan(
                                          text: (initialTab==0)?'/${StringConstant.cricketTeamMember}':(initialTab==4)?'/${StringConstant.kabaddiTeamMember}':'',
                                          style: TextThemeFile.white12Medium(
                                              context))
                                    ]),
                                  )
                                  // Text(
                                  //   "/11",
                                  //   style: TextThemeFile.white11Medium(context),
                                  // ),
                                ],
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                    Container(
                      //   width: 160,
                      padding: const EdgeInsets.fromLTRB(30, 4, 30, 4),
                      decoration: const BoxDecoration(
                          color: darkGreen,
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8))),
                      child: Text(
                        LocalizationService().getString('announcedPlayers',StringConstant.announcedPlayers),
                        textAlign: TextAlign.center,
                        style: TextThemeFile.whiteSemiBold12Poppins(context),
                      ),
                    ),
                    Expanded(
                        child: SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      physics: const BouncingScrollPhysics(),
                      child: Column(
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team1Announced.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team1Announced[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team1Announced[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team1Announced[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }else if(initialTab==4){
                                        switch (team1Announced[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      return CustomLineupLeftCard(
                                      playerName: playerName.length > 10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team1Announced[index].playerId),
                                      playerImageUrl:
                                          team1Announced[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team1Announced[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(team1Announced[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team1
                                              ?.teamSName ??
                                          '',
                                      playerId:
                                          team1Announced[index].playerId ?? '',
                                      length: widget.selectedPlayer.length, role: role, pts:onClickSel?"${team1Announced[index].selectionPercentage ??""}%": "${team1Announced[index].points ??""}pts",
                                        disablePlayer: playerDisable(team1Announced[index]),
                                    );
                                  },
                                ),
                              ),

                              /*const Dash(
                          direction: Axis.vertical,
                          dashColor: lineUpDivider,
                          length: 730,
                        ),*/ /*CustomPaint(
                          size: const Size.fromHeight(5),
                          painter: CustomDashedBorder(
                              dashWidth: 5,
                              dashSpace: 2,
                              strokeWidth: 1,
                              color: arrowBackground),
                        ),*/
                              Expanded(
                                //flex: 2,
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team2Announced.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team2Announced[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team2Announced[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team2Announced[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }else if(initialTab==4){
                                        switch (team2Announced[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      
                                    return CustomLineupRightCard(
                                      playerName: playerName.length > 10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,
                                      playerId:
                                          team2Announced[index].playerId ?? '',
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team2Announced[index].playerId),
                                      playerImageUrl:
                                          team2Announced[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team2Announced[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(team2Announced[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team2
                                              ?.teamSName ??
                                          '',
                                      length: widget.selectedPlayer.length,
                                      role: role,
                                      pts: onClickSel?"${team2Announced[index].selectionPercentage ??""}%": "${team2Announced[index].points ??""}pts",
                                      disablePlayer: playerDisable(team2Announced[index]),
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          (team2UnAnnounced.isNotEmpty ||
                                  team1UnAnnounced.isNotEmpty)
                              ? Row(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerLeft,
                                              colors: [lightred, sportBgColor],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                    Container(
                                      padding:
                                          const EdgeInsets.fromLTRB(20, 4, 20, 4),
                                      //margin: const EdgeInsets.only(bottom: 12),
                                      decoration: const BoxDecoration(
                                          color: lightred,
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text( LocalizationService().getString('unAnnouncedPlayers',StringConstant.unAnnouncedPlayers),
                                        style: TextThemeFile.white14Poppins(context),
                                      ),
                                    ),
                                    Expanded(
                                      child: Container(
                                        height: 1,
                                        decoration: const BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.center,
                                              end: Alignment.centerRight,
                                              colors: [lightred, sportBgColor],
                                              stops: [0.2, 10]),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : Container(),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team1UnAnnounced.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team1UnAnnounced[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team1UnAnnounced[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team1UnAnnounced[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }else if(initialTab==4){
                                        switch (team1UnAnnounced[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                    return CustomLineupLeftCard(
                                      playerName: playerName.length > 10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team1UnAnnounced[index].playerId),
                                      playerImageUrl:
                                          team1UnAnnounced[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team1UnAnnounced[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(
                                                team1UnAnnounced[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team1
                                              ?.teamSName ??
                                          '',
                                      playerId:
                                          team1UnAnnounced[index].playerId ?? '',
                                      length: widget.selectedPlayer.length, 
                                      role: role,
                                      pts:onClickSel?"${team1UnAnnounced[index].selectionPercentage ??""}%": "${team1UnAnnounced[index].points ??""}pts" ,
                                      disablePlayer: playerDisable(team1UnAnnounced[index]),
                                    );
                                  },
                                ),
                              ),
                              /*const Dash(
                          direction: Axis.vertical,
                          dashColor: lineUpDivider,
                          length: 730,
                        ),*/
                              Expanded(
                                //flex: 2,
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team2UnAnnounced.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team2UnAnnounced[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team2UnAnnounced[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team2UnAnnounced[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==4){
                                        switch (team2UnAnnounced[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                    return CustomLineupRightCard(
                                      playerName: playerName.length >10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,
                                      playerId:
                                          team2UnAnnounced[index].playerId ?? '',
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team2UnAnnounced[index].playerId),
                                      playerImageUrl:
                                          team2UnAnnounced[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team2UnAnnounced[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(
                                                team2UnAnnounced[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team2
                                              ?.teamSName ??
                                          '',
                                      length: widget.selectedPlayer.length, 
                                      role: role,
                                      pts:onClickSel?"${team2UnAnnounced[index].selectionPercentage ??""}%": "${team2UnAnnounced[index].points ??""}pts",
                                      disablePlayer: playerDisable(team2UnAnnounced[index]) ,
                                    );
                                  },
                                ),
                              ),
                            ],
                          ),
                          (team2Bench.isNotEmpty || team1Bench.isNotEmpty)
                              ? Row(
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
                                              colors: [
                                                splashBgColor,
                                                sportBgColor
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
                                          const EdgeInsets.fromLTRB(20, 4, 20, 4),
                                      decoration: const BoxDecoration(
                                          color: splashBgColor,
                                          borderRadius: BorderRadius.only(
                                              bottomLeft: Radius.circular(8),
                                              bottomRight: Radius.circular(8))),
                                      child: Text( LocalizationService().getString('substitutePlayers',StringConstant.substitutePlayers),
                                        style: TextThemeFile.white14Poppins(context),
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
                                                sportBgColor
                                              ],
                                              stops: [
                                                0.2,
                                                10
                                              ]),
                                        ),
                                      ),
                                    ),
                                  ],
                                )
                              : Container(),
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Expanded(
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team1Bench.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team1Bench[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team1Bench[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team1Bench[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }else if(initialTab==4){
                                        switch (team1Bench[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                    return CustomLineupLeftCard(
                                      playerName: playerName.length > 10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team1Bench[index].playerId),
                                      playerImageUrl:
                                          team1Bench[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team1Bench[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team1PlayerCount = team1PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(team1Bench[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team1
                                              ?.teamSName ??
                                          '',
                                      playerId: team1Bench[index].playerId ?? '',
                                      length: widget.selectedPlayer.length,
                                      role: role, 
                                      pts: onClickSel?"${team1Bench[index].selectionPercentage ??""}%": "${team1Bench[index].points ??""}pts",
                                      disablePlayer: playerDisable(team1Bench[index]),
                                    );
                                  },
                                ),
                              ),
                              /*const Dash(
                          direction: Axis.vertical,
                          dashColor: lineUpDivider,
                          length: 500,
                        ),*/
                              Expanded(
                                //flex: 2,
                                child: ListView.builder(
                                  padding: EdgeInsets.zero,
                                  itemCount: team2Bench.length,
                                  shrinkWrap: true,
                                  physics: const ScrollPhysics(),
                                  itemBuilder: (context, index) {
                                    String playerName =
                                        team2Bench[index].nickName ?? '';
                                    String role="";

                                      if(initialTab==0){
                                        switch (team2Bench[index].role) {
                                          case StringConstant.wkRole:
                                            role='WK';
                                            break;
                                          case StringConstant.allRole:
                                            role='All';
                                            break;
                                          case StringConstant.batRole:
                                            role='BAT';
                                            break;
                                          case StringConstant.bowlRole:
                                            role='BOWL';
                                            break;
                                          default:
                                            role='ALL';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                      else if(initialTab==1){
                                        switch (team2Bench[index].role) {
                                          case StringConstant.gkRole:
                                            role='GK';
                                            break;
                                          case StringConstant.midRole:
                                            role='MID';
                                            break;
                                          case StringConstant.forRole:
                                            role='ST';
                                            break;
                                          case StringConstant.defRole:
                                            role='DEF';
                                            break;
                                          default:
                                            role='MID';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }   else if(initialTab==4){
                                        switch (team2Bench[index].role) {
                                          case StringConstant.defenderRole1:
                                          case StringConstant.defenderRole2:
                                          case StringConstant.defenderRole3:
                                          case StringConstant.defenderRole4:
                                          case StringConstant.defenderRole5:
                                            role='DEF';
                                            break;
                                          case StringConstant.allRounderRole:
                                            role='ALL';
                                            break;
                                          case StringConstant.riderRole:
                                            role='RAI';
                                            break;
                                          default:
                                            role='DEF';
                                        //print('Unknown role: ${player.role}');
                                        }
                                      }
                                    return CustomLineupRightCard(
                                      playerName: playerName.length > 10
                                          ? "${playerName.substring(0, 9)}.."
                                          : playerName,

                                      playerId: team2Bench[index].playerId ?? '',
                                      playerPoint: '',
                                      isPlayerInTeam: widget.selectedPlayer.any(
                                          (player) =>
                                              player.playerId ==
                                              team2Bench[index].playerId),
                                      playerImageUrl:
                                          team2Bench[index].image ?? '',
                                      addToTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount + 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .addPlayer(team2Bench[index]);
                                      },
                                      removeFromTeam: (playerId) {
                                        team2PlayerCount = team2PlayerCount - 1;
                                        context
                                            .read<CreateTeamCubit>()
                                            .removePlayer(team2Bench[index]);
                                      },
                                      teamName: widget.upcomingMatchModel.team2
                                              ?.teamSName ??
                                          '',
                                      length: widget.selectedPlayer.length,
                                      role: role, 
                                      pts:onClickSel?"${team2Bench[index].selectionPercentage ??""}%": "${team2Bench[index].points ??""}pts",
                                      disablePlayer: playerDisable(team2Bench[index]),
                                    );
                                  },
                                ),
                              ),
                            ],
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
                                    if(widget.selectedPlayer.length>0){
                                      showModalBottomSheet(
                                        backgroundColor: transparent,
                                        context: context,
                                        isScrollControlled: true,
                                        useSafeArea: true,
                                        constraints: const BoxConstraints(
                                            maxWidth: double.infinity),
                                        builder: (BuildContext context) {
                                          List<Players> wkList = [];
                                          List<Players> allRounderList = [];
                                          List<Players> batsmanList = [];
                                          List<Players> bowlingList = [];
                                          for (var player in widget.selectedPlayer) {
                                            if(initialTab==0){
                                              switch (player.role) {
                                                case StringConstant.wkRole:
                                                  wkList.add(player);
                                                  break;
                                                case StringConstant.allRole:
                                                  allRounderList.add(player);
                                                  break;
                                                case StringConstant.batRole:
                                                  batsmanList.add(player);
                                                  break;
                                                case StringConstant.bowlRole:
                                                  bowlingList.add(player);
                                                  break;
                                                default:
                                                  allRounderList.add(player);
                                              //print('Unknown role: ${player.role}');
                                              }
                                            }else if(initialTab==1){
                                              switch (player.role) {
                                                case StringConstant.gkRole:
                                                  wkList.add(player);
                                                  break;
                                                case StringConstant.midRole:

                                                  allRounderList.add(player);
                                                  break;
                                                case StringConstant.forRole:
                                                  batsmanList.add(player);
                                                  break;
                                                case StringConstant.defRole:
                                                  bowlingList.add(player);
                                                  break;
                                                default:
                                                  allRounderList.add(player);
                                              //print('Unknown role: ${player.role}');
                                              }
                                            }else if(initialTab==4){
                                              switch (player.role) {
                                                case StringConstant.defenderRole1:
                                                case StringConstant.defenderRole2:
                                                case StringConstant.defenderRole3:
                                                case StringConstant.defenderRole4:
                                                case StringConstant.defenderRole5:
                                                  wkList.add(player);
                                                  break;
                                                case StringConstant.allRounderRole:
                                                  allRounderList.add(player);
                                                  break;
                                                case StringConstant.riderRole:
                                                  batsmanList.add(player);
                                                  break;
                                                default:
                                                  wkList.add(player);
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
                                            widget.creditCount.toString(),
                                            contestId: widget.contestId,

                                            playerList: widget.selectedPlayer,
                                            upcomingMatchModel:
                                            widget.upcomingMatchModel,
                                            userName: userName ?? '',
                                            wkList: wkList,
                                            bowlerList: bowlingList,
                                            batterList: batsmanList,
                                            allRoundList: allRounderList, captainId: widget.captain?.playerId ??'',
                                            viceCaptainId: widget.viceCaptain?.playerId ??'',
                                            showPoints: false,
                                            teamId: '',
                                            backupPlayer: const [],
                                            teamName: widget.teamData.userTeamName??'', sportTab: initialTab,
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
                                        color:widget.selectedPlayer.length>0 ? blackBg:lightGrey,
                                        borderRadius: BorderRadius.circular(40)),
                                    child: Row(
                                      children: [
                                        Icon(
                                          Icons.remove_red_eye_outlined,
                                          color: white,
                                          size: getIconSize(20, context),
                                        ),
                                        sbw(8),
                                        Text( LocalizationService().getString('preview',StringConstant.preview).toUpperCase(),
                                          style: TextThemeFile
                                              .whiteSemiBold12Poppins(context),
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
                              LocalizationService().getString('next',StringConstant.next).toUpperCase(),
                              style:
                                  TextThemeFile.whiteSemiBold12Poppins(context),
                            ),
                            onPress: () {
                              if (widget.selectedPlayer.length ==
                                  StringConstant.cricketTeamMember) {
                                callNextScreen(
                                    context, AppRoute.selectCaptainViewPage,
                                    argument: {
                                      'matchId':
                                          widget.upcomingMatchModel.matchId,
                                      'teamList': widget.selectedPlayer,
                                      'amount':0,
                                      'contestId': widget.contestId,
                                      'upcomingMatchModel':
                                          widget.upcomingMatchModel,
                                      'captain': widget.captain,
                                      'viceCaptain': widget.viceCaptain,
                                      'mode': widget.mode,
                                      'teamData': widget.teamData,
                                      'isLineUpDeclare':
                                              false
                                    });
                              }
                            },
                            padding: const EdgeInsets.fromLTRB(24, 12, 24, 12),
                            margin: EdgeInsets.zero,
                            bgColor: widget.selectedPlayer.length ==
                                    StringConstant.cricketTeamMember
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
      ),
    );
  }
  bool playerDisable(Players player) {
    bool playerIsDisable = false;

    if(initialTab==0){
      if (widget.selectedPlayer.any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      }else if((team1PlayerCount > StringConstant.cricketMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.cricketMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team1?.teamId.toString())
          || (team2PlayerCount > StringConstant.cricketMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.cricketMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team2?.teamId.toString())){
        playerIsDisable = true;
      } /*else if ((tabController.index == 0  && wicketKeeperCount > (11 - (selectedPlayer.length) - zerotab))) {
          playerIsDisable = true;
        } else if ((tabController.index == 1  && batsmanCount > (11 - (selectedPlayer.length) - zerotab))) {
          playerIsDisable = true;
        } else if ((tabController.index == 2  && allrounderCount > (11 - (selectedPlayer.length)  - zerotab))) {
          playerIsDisable = true;
        } else if ((tabController.index == 3  && bowlerCount > (11 - (selectedPlayer.length) - zerotab))) {
          playerIsDisable = true;
        }*/ else {
        playerIsDisable = false;
      }
    } else if (initialTab == 1) {
      if (widget.selectedPlayer
          .any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      }else if((team1PlayerCount > StringConstant.footballMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.footballMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team1?.teamId.toString())
          || (team2PlayerCount > StringConstant.footballMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.footballMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team2?.teamId.toString())){
        playerIsDisable = true;
      }  /*else if((team1PlayerCount > 0 && selectedPlayer.length > 9 && player.teamId == widget.upcomingMatchData.team1?.teamId.toString())){
        playerIsDisable = true;
      } else if (batsmanCount > 7 && tabController.index == 1) {
        playerIsDisable = true;
      } else if (allrounderCount > 7 && tabController.index == 2) {
        playerIsDisable = true;
      } else if (bowlerCount > 7 && tabController.index == 3) {
        playerIsDisable = true;
      }*/ else {
        playerIsDisable = false;
      }
    }if(initialTab==4){
      if (widget.selectedPlayer.any((selectPlayer) => selectPlayer.playerId == player.playerId)) {
        playerIsDisable = false;
      }else if((team1PlayerCount > StringConstant.kabaddiMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.kabaddiMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team1?.teamId.toString())
          || (team2PlayerCount > StringConstant.kabaddiMaxPlayerFromOneTeam && widget.selectedPlayer.length > StringConstant.kabaddiMaxPlayerFromOneTeam && player.teamId == widget.upcomingMatchModel.team2?.teamId.toString())){
        playerIsDisable = true;
      }  else {
        playerIsDisable = false;
      }
    }

    return playerIsDisable;
  }
}

class PlayerCard extends StatelessWidget {
  final String leftPlayerName;
  final String leftPlayerRole;
  final int leftPlayerPoints;
  final String rightPlayerName;
  final String rightPlayerRole;
  final int rightPlayerPoints;

  const PlayerCard({
    super.key,
    required this.leftPlayerName,
    required this.leftPlayerRole,
    required this.leftPlayerPoints,
    required this.rightPlayerName,
    required this.rightPlayerRole,
    required this.rightPlayerPoints,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(10.0),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              CircleAvatar(
                backgroundColor: activeText.withOpacity(.3),
                radius: 28,
                child: CircleAvatar(
                  backgroundColor: white,
                  radius: 26, // Adjust radius as needed
                  /*backgroundImage: const AssetImage(
                      'assets/msd.jpg')*/ // Replace with your image path
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 60,
                      decoration: BoxDecoration(
                          color: Colors.blue.shade800,
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(90),
                              bottomRight: Radius.circular(90))),
                      child: Text("IND",
                          textAlign: TextAlign.center,
                          style: TextThemeFile.whiteSemiBold12Poppins(context)),
                    ),
                  ),
                ),
              ),
              sbw(8),
              Column(
                children: [
                  Text(rightPlayerName,
                      style: TextThemeFile.black14SemiBoldPoppins(context),
                      textAlign: TextAlign.start),
                  Text(
                    "$rightPlayerRole $rightPlayerPoints pts",
                    style: TextThemeFile.activeText11Poppins(context),
                    textAlign: TextAlign.start,
                  ),
                ],
              ),
              IconButton(
                onPressed: () {
                  // Handle button press
                },
                icon: const Icon(Icons.add_circle, color: darkGreen, size: 30),
              ),
            ],
          ),
          verticalDivider(),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              IconButton(
                onPressed: () {},
                icon: const Icon(Icons.add_circle, color: darkGreen, size: 30),
              ),
              sbw(8),
              Column(
                children: [
                  Text(leftPlayerName,
                      textAlign: TextAlign.end,
                      style: TextThemeFile.black14SemiBoldPoppins(context)),
                  Text("$leftPlayerRole $leftPlayerPoints pts",
                      textAlign: TextAlign.end,
                      style: TextThemeFile.activeText11Poppins(context)),
                ],
              ),
              sbw(8),
              CircleAvatar(
                backgroundColor: activeText.withOpacity(.3),
                radius: 28,
                child: CircleAvatar(
                  backgroundColor: white,
                  radius: 26, // Adjust radius as needed
                  /*backgroundImage: const AssetImage(
                      'assets/msd.jpg'),*/ // Replace with your image path
                  child: Align(
                    alignment: Alignment.bottomCenter,
                    child: Container(
                      width: 60,
                      decoration: BoxDecoration(
                          color: Colors.blue.shade800,
                          borderRadius: const BorderRadius.only(
                              bottomLeft: Radius.circular(90),
                              bottomRight: Radius.circular(90))),
                      child: Text("IND",
                          textAlign: TextAlign.center,
                          style: TextThemeFile.whiteSemiBold12Poppins(context)),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }


}
