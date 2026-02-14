import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_match_details_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/score_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_joined_contest_list_view.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_joined_team_list_view.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_match_score_view.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/bloc_files/live_score/live_score_cubit.dart';
import 'package:fantasy_app/main.dart';

class MyMatchDetailsView1 extends StatefulWidget {
  final MatchData matchData;
  final String matchStatus;

  const MyMatchDetailsView1(
      {super.key, required this.matchStatus, required this.matchData});

  @override
  State<MyMatchDetailsView1> createState() => _MyMatchDetailsView1State();
}

class _MyMatchDetailsView1State extends State<MyMatchDetailsView1>
    with SingleTickerProviderStateMixin {
  late TabController tabController;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    super.initState();
    tabController = TabController(vsync: this, length: (initialTab == 1 || initialTab == 2 ||initialTab==3||initialTab==4) ? 2: 3);
  }

  LiveScoreRepo dashboardRepo= LiveScoreRepo();
  ScoreModel? liveScoreModel;
  InningsScoreList? team1Inning;
  InningsScoreList? team2Inning;
  List<String> summaryItems=[];
  Map<dynamic, List<InningsScoreList>> team1Scores = {};
  Map<dynamic, List<InningsScoreList>> team2Scores = {};
    String? matchStatus;
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
  create: (context) => LiveScoreCubit(dashboardRepo),
  child: Scaffold(
      backgroundColor: white,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(48),
          child: GradientAppBar(title: '',
            titleWidget: RichText(
                text: TextSpan(children: [
              TextSpan(
                text: widget.matchData.matchDetails?.team1?.teamSName ?? '',
                style: TextThemeFile.white18BoldKunnari(context),
              ),
              TextSpan(
                text: ' ${StringConstant.vs} ', style: TextThemeFile.white14BoldKunnari(context),),
              TextSpan(
                text: widget.matchData.matchDetails?.team2?.teamSName ?? '',
                style: TextThemeFile.white18BoldKunnari(context),
              ),
            ])),
            actions: [
              if(webViewData['pastConetestHelp'] != '')...[
                GestureDetector(
                    onTap: () {
                      callNextScreen(context, AppRoute.webView,argument: {'screenName':'13'});
                    },
                    child: SvgPicture.asset(
                      height: 30, width: 30,
                      ImagePathConstant.question,colorFilter: const ColorFilter.mode(white, BlendMode.srcIn)
                    )),
                sbw(16),
              ],
              if(webViewData['pastContestPoints'] != '')...[
                GestureDetector(
                  onTap: () {
                    callNextScreen(context, AppRoute.webView,argument: {'screenName':'12'});
                  },
                  child: SvgPicture.asset(
                    height: 30, width: 30,
                    ImagePathConstant.pts,colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                  ),
                ),
                sbw(16),
              ]
            ],
          )),
      body: BlocListener<LiveScoreCubit, LiveScoreState>(
  listener: (context, state) {
    if (state is LiveScoreAPI) {
      context.read<LiveScoreCubit>().liveScoreMatch(widget.matchData.matchDetails?.matchId.toString()??"");
      // context.read<LiveScoreCubit>().initializeSocketLiveOvers();
    }
    if (state is LiveScoreData) {
      liveScoreModel = state.data;
      //print(liveScoreModel?.data?.matchHeader?.team2?.score);
      final lastOver = liveScoreModel?.data?.overSummaryList !=[] ? liveScoreModel?.data?.overSummaryList?.first : null;
      final oSummary = lastOver?.oSummary ?? '';
      summaryItems = oSummary.trim().split(" ");
      if (liveScoreModel != null) {
        for (var inning in liveScoreModel?.data?.inningsScoreList ??[]) {
          if (inning.batTeamId ==
              liveScoreModel?.data?.matchHeader?.team1?.id) {
            team1Inning = inning;
          } else if (inning.batTeamId ==
              liveScoreModel?.data?.matchHeader?.team2?.id) {
            team2Inning = inning;
          }
        }
      }
      while (summaryItems.length < 6) {
        summaryItems.add('');
      }
      Map<dynamic, Map<dynamic, List<InningsScoreList>>>
      groupedScores = {};
      for (var score in liveScoreModel?.data?.inningsScoreList ?? []) {
        dynamic teamId = score.batTeamId??'';
        dynamic inningsId = score.inningsId??'';
        if (!groupedScores.containsKey(teamId)) {
          groupedScores[teamId] = {};
        }
        if (!groupedScores[teamId]!
            .containsKey(inningsId)) {
          groupedScores[teamId]![inningsId] = [];
        }
        groupedScores[teamId]![inningsId]!.add(score);
      }
      // Access scores for team 1 and team 2
      final team1Id = liveScoreModel?.data?.matchHeader?.team1?.id;
      final team2Id = liveScoreModel?.data?.matchHeader?.team2?.id;

      team1Scores = groupedScores[team1Id] ?? {};
      team2Scores = groupedScores[team2Id] ?? {};
    }
    if (state is LiveScoreError) {
      showTopSnackBar(context, StringConstant.internalServerError, errorToast);
      // showToast('Internal Server Error', errorToast);
    }
  },
  child: Column(
    children: [
      BlocBuilder<LiveScoreCubit, LiveScoreState>(
      builder: (context, state) {
        if (state is LiveScoreInitial) {
          context.read<LiveScoreCubit>().api();
          context.read<LiveScoreCubit>().initializeSocketLiveOvers(widget.matchData.matchDetails?.matchId.toString() ??"");
          matchStatus= widget.matchStatus;
          //print("bowlOvs id bowlOvs ${liveScoreModel?.data?.bowlerStriker?.bowlOvs.toString()}");
        }
        if (state is LiveScoreLoading) showProgressBar();
        return (state is NoInternetConnection)?Container():Column(
            children: [
              CustomMatchDetailsAppBar(
                  matchStatus: liveScoreModel?.data?.stateTitle !="Default"?liveScoreModel?.data?.stateTitle ??"":matchStatus ??"",
                  team1Name: widget.matchData.matchDetails?.team1?.teamSName ?? '',
                  team2Name: widget.matchData.matchDetails?.team2?.teamSName ?? '',
                  team1ImageUrl: widget.matchData.matchDetails?.team1Image == ''
                      ? ImagePathConstant.teamDummyImage
                      : widget.matchData.matchDetails?.team1Image ??
                          ImagePathConstant.teamDummyImage,
                  team2ImageUrl: widget.matchData.matchDetails?.team2Image == ''
                      ? ImagePathConstant.teamDummyImage
                      : widget.matchData.matchDetails?.team2Image ??
                          ImagePathConstant.teamDummyImage,
                  team1Runs:initialTab==1?liveScoreModel?.data?.matchHeader?.team1?.score.toString() ?? "0" : (initialTab==2 || initialTab==3) ? liveScoreModel?.data?.matchHeader?.team1?.total.toString() ?? "0" :(initialTab==4)?liveScoreModel?.data?.matchHeader?.team1?.total.toString() ?? "0": team1Inning?.score.toString() ??"",
                  team2Runs:initialTab==1?liveScoreModel?.data?.matchHeader?.team2?.score.toString() ??"0":(initialTab==2 || initialTab==3) ? liveScoreModel?.data?.matchHeader?.team2?.total.toString() ?? "0" :(initialTab==4)?liveScoreModel?.data?.matchHeader?.team2?.total.toString() ?? "0": team2Inning?.score.toString() ??"",
                  team1Over:team1Inning?.overs.toString() ??"",
                  team2Over:team2Inning?.overs.toString() ??"",
                  team1Wicket: team1Inning?.wickets.toString() ?? "",
                  team2Wicket: team2Inning?.wickets.toString() ?? "",
                  tagLine: initialTab==1
                      ? matchStatus=="Live"
                      ? "${liveScoreModel?.data?.matchHeader?.minutes}'"
                      : "Winner ${liveScoreModel?.data?.matchHeader?.winner??"Not declared"}"
                      : liveScoreModel?.data?.status ??'',
                  batsmanStrikerName: liveScoreModel?.data?.batsmanStriker?.batName ,
                  batsmanStrikerRun: liveScoreModel?.data?.batsmanStriker?.batRuns.toString() ,
                  batsmanStrikerBalls:liveScoreModel?.data?.batsmanStriker?.batBalls.toString(),
                  batsmanNonStrikerName: liveScoreModel?.data?.batsmanNonStriker?.batName,
                  batsmanNonStrikerRun:liveScoreModel?.data?.batsmanNonStriker?.batRuns.toString(),
                  batsmanNonStrikerBalls: liveScoreModel?.data?.batsmanNonStriker?.batBalls.toString(),
                  bowlName: liveScoreModel?.data?.bowlerStriker?.bowlName,
                  bowlRuns: liveScoreModel?.data?.bowlerStriker?.bowlRuns.toString(),
                  bowlWkts: liveScoreModel?.data?.bowlerStriker?.bowlWkts.toString(),
                  bowlOvs: liveScoreModel?.data?.bowlerStriker?.bowlOvs.toString(),
                  summaryItems: summaryItems,
                  team1Scores: team1Scores,
                  team2Scores: team2Scores,
                basketBaseBallTeam1Score:(initialTab==0 || initialTab==1|| initialTab==4)?[]:liveScoreModel?.data?.matchHeader?.team1?.score?? [],
                basketBaseBallTeam2Score:(initialTab==0 || initialTab==1|| initialTab==4)?[]:liveScoreModel?.data?.matchHeader?.team2?.score?? [],
              ),
            ],
          );
      },
      ),
      SizedBox(
        height: deviceHeight(context) * .05,
        child: TabBar(
            tabs: [
              Tab(
                text:widget.matchData.joinedContestsCount! > 0
                    ? '${LocalizationService().getString('myContest', StringConstant.myContest)}[${widget.matchData.joinedContestsCount}]'
                    : LocalizationService().getString('myContest', StringConstant.myContest), /*$contestCount*/
              ),
              Tab(
                text:widget.matchData.joinedTeamsCount! > 0
                    ? '${LocalizationService().getString('myTeam', StringConstant.myTeam)}[${widget.matchData.joinedTeamsCount}]'
                    : LocalizationService().getString('myTeam', StringConstant.myTeam), /*$matchTeamCount*/
              ),
              /* Tab(text: StringConstant.commentary, ),*/
              if(initialTab !=1  && initialTab !=2 && initialTab !=3 && initialTab != 4 )  Tab(
                text: LocalizationService().getString('scoreCard', StringConstant.scoreCard)
              ),
            ],
            indicatorColor: mainColor,
            labelColor: mainColor,
            unselectedLabelColor: activeText,
            indicatorWeight: 3,
            controller: tabController,
            labelPadding: EdgeInsets.zero,
            overlayColor: WidgetStateColor.transparent,
            labelStyle: TextThemeFile.tabBarStyle(context)
          //bgColor: white
        ),
      ),
      Expanded(
          child: TabBarView(
            //physics: const NeverScrollableScrollPhysics(),
            controller: tabController,
            children: [
              MyJoinedContestListView(
                matchData: widget.matchData, onTap: (String contestId) {  },
                matchStatus: widget.matchStatus,
              ),
              MyJoinedTeamListView(
                upcomingMatchModel: widget.matchData.matchDetails??UpcomingMatchData(),
                from: widget.matchStatus,
              ),
              if (initialTab != 1 && initialTab != 2 && initialTab != 3 && initialTab != 4) MyMatchScoreView(
                matchStatus: widget.matchStatus,
                matchData: widget.matchData.matchDetails??UpcomingMatchData(),
              )

            ],
          ))
    ],
  ),
),
    ),
);
  }
}
