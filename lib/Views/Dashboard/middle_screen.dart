import 'dart:async';
import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/live_score_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/bloc_files/live_score/live_score_cubit.dart';
//ignore: must_be_immutable
class MiddleScreen extends StatelessWidget {
  MiddleScreen({super.key});
  bool isOnStrike = true;
  LiveScoreModel liveScoreModel = LiveScoreModel();
  LiveScoreRepo dashboardRepo = LiveScoreRepo();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LiveScoreCubit(dashboardRepo),
      child: BlocListener<LiveScoreCubit, LiveScoreState>(
        listener: (context, state) {
          if (state is LiveScoreAPI) {
            context.read<LiveScoreCubit>().liveScore();
          }
          if (state is LiveScoreData) {
            liveScoreModel = state.data;
          }
          if (state is LiveScoreError) {
            showTopSnackBar(context,state.error, errorToast);
          }
        },
        child: BlocBuilder<LiveScoreCubit, LiveScoreState>(
          builder: (context, state) {
            if (state is LiveScoreInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<LiveScoreCubit>().api();
              context.read<LiveScoreCubit>().initializeSocket();
            }
            return WillPopScope(
              onWillPop: () async {
                callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
                    argument: {'index': 0});
                return false;
              },
              child: RefreshIndicator(
                onRefresh: () {
                  return _handleRefresh(context);
                },
                child: Scaffold(
                  body:(state is NoInternetConnection)
                      ? CustomNoConnection(onTap: (){
                    context.read<LiveScoreCubit>().api();
                    context.read<LiveScoreCubit>().initializeSocket();
                  },)
                      : (state is LiveScoreLoading)
                      ? CustomLoaderSkeleton(
                          widget: Container(
                            height: deviceHeight(context) * .4,
                            margin: const EdgeInsets.all(12),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(width: 1,
                                color: arrowBackground.withOpacity(0.6),
                              ),
                            ),
                            child: Column(
                              children: [
                                Padding(
                                  padding: const EdgeInsets.all(12.0),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Row(
                                        children: [
                                          Container(
                                            height: 32, width: 32, padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              color: devinderColor, borderRadius: BorderRadius.circular(5),
                                            ),
                                          ),
                                          sbw(10),
                                          Column(
                                            children: [
                                              Container(width: 80, height: 20, color: devinderColor,),
                                              sb(5),
                                              Container(width: 80, height: 20, color: devinderColor,),
                                            ],
                                          )
                                        ],
                                      ),
                                      Row(
                                        children: [
                                          Column(
                                            children: [
                                              Container(width: 80, height: 20, color: devinderColor,),
                                              sb(2),
                                              Container(width: 80, height: 20, color: devinderColor,),
                                            ],
                                          ),
                                          sbw(10),
                                          Container(
                                            height: 32, width: 32,
                                            padding: const EdgeInsets.all(2),
                                            decoration: BoxDecoration(
                                              color: devinderColor,
                                              borderRadius: BorderRadius.circular(5),
                                            ),
                                          ),
                                        ],
                                      ),
                                    ],
                                  ),
                                ),
                                dividerWithColor(devinderColor,),
                                sb(10),
                                Container(width: 80, height: 20, color: devinderColor,),
                                sb(5),
                                Container(width: 160, height: 20, color: devinderColor,),
                                sb(10),
                                Center(child: Container(width: 80,)),
                                sb(5),
                                Container(
                                  margin: const EdgeInsets.all(12),
                                  padding: const EdgeInsets.fromLTRB(5, 12, 5, 12),
                                  decoration: BoxDecoration(color: devinderColor,
                                    borderRadius: BorderRadius.circular(8),
                                  ),
                                  child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            Container(width: 20, color: devinderColor,),
                                            sbw(5),
                                            Container(width: 100, color: devinderColor,)
                                          ],
                                        ),
                                      ),
                                      Container(
                                        width: 1, height: 30, color: devinderColor,),
                                      sbw(5),
                                      Container(width: 100, color: devinderColor,)
                                    ],
                                  ),
                                ),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                  children: [
                                    Container(width: 80, color: devinderColor,),
                                    Container(width: 80, color: devinderColor,),
                                  ],
                                ),
                                sb(10),
                                Container(width: 180, height: 30, color: devinderColor,),
                                sb(20),
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: List.generate(6, (index) {
                                    return Padding(
                                      padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                      child: Container(
                                        width: 30, height: 30,
                                        padding: const EdgeInsets.all(5),
                                        decoration: BoxDecoration(borderRadius: BorderRadius.circular(15),
                                          border: Border.all(color: devinderColor, width: 2),
                                        ),
                                      ),
                                    );
                                  }),
                                ),
                                sb(10),
                              ],
                            ),
                          ),
                          listLength: 5)
                      : (state is LiveScoreData)
                          ? (liveScoreModel.data?.isEmpty ?? true)
                              ? Container(
                                  width: deviceWidth(context),
                                  margin: const EdgeInsets.only(
                                      left: 16, right: 16, bottom: 65),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          ImagePathConstant.noLiveMatches),
                                      sb(40),
                                      Text(LocalizationService().getString('noLiveMatches',StringConstant.noLiveMatches),
                                        textAlign: TextAlign.center,
                                        style: TextThemeFile.black16SemiBold(context),
                                      ),
                                    ],
                                  ),
                                )
                              : ListView.builder(shrinkWrap: true,
                                  itemCount: liveScoreModel.data?.length,
                                  itemBuilder: (context, index) {
                                    final match = liveScoreModel.data?[index];
                                    final lastOver = match?.overSummaryList != []
                                            ? match?.overSummaryList?.first : null;
                                    final oSummary = lastOver?.oSummary ?? '';
                                    List<String> summaryItems = ["", "", "", "", "", ""];
                                    summaryItems = oSummary.trim().split(" ");
                                    //will use in future
                                    // if (summaryItems.length >= 6) {
                                    //   if(match?.matchHeader?.stateId != 7 || match?.matchHeader?.stateId != "7")  {
                                    //     context.read<LiveScoreCubit>().startBallRemovalTimer(liveScoreModel);
                                    //   }
                                    // }
                                    // else {

                                    // if (match?.bowlerStriker?.bowlOvs != null &&match?.bowlerStriker?.bowlOvs !="0" &&match?.bowlerStriker?.bowlOvs !=0) {
                                    //   double decimalPart = match!.bowlerStriker!.bowlOvs - match.bowlerStriker!.bowlOvs.floorToDouble();
                                    //
                                    //   // Multiply by 10 to get the number of balls bowled in the current over
                                    //   int ballsBowledInCurrentOver = (decimalPart * 10).round(); // Use round to avoid precision issues
                                    //
                                    //   // Ensure that ballsBowledInCurrentOver doesn't exceed 6 (as maximum balls in an over is 6)
                                    //   ballsBowledInCurrentOver = ballsBowledInCurrentOver.clamp(0, 6);
                                    //
                                    //   // Calculate the total remaining balls in the over
                                    //   int totalBall = 6 - ballsBowledInCurrentOver;
                                    //   print("Total remaining balls in current over: $totalBall");
                                    //   if (ballsBowledInCurrentOver >= 6) {
                                    //     summaryItems.clear();
                                    //     print("Over completed, clearing the list.");
                                    //   }
                                    //
                                    //   // Add empty strings to summaryItems if totalBall is less than 6
                                    //   for (int i = 0; i < totalBall; i++) {
                                    //     summaryItems.add('');
                                    //   }
                                    //   print("Balls bowled in current over: $ballsBowledInCurrentOver");
                                    // }
                                    while (summaryItems.length < 6) {
                                      summaryItems.add('');
                                    }
                                    // Group scores by teamId and inningsId
                                    Map<dynamic, Map<dynamic, List<InningsScoreList>>>
                                        groupedScores = {};
                                    for (var score in match?.inningsScoreList ?? []) {
                                      dynamic teamId = score.batTeamId!;
                                      dynamic inningsId = score.inningsId!;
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
                                    final team1Id = match?.matchHeader?.team1?.id;
                                    final team2Id = match?.matchHeader?.team2?.id;
                                    final team1Scores = groupedScores[team1Id] ?? {};
                                    final team2Scores = groupedScores[team2Id] ?? {};
                                    return Container(
                                      margin: const EdgeInsets.all(12),
                                      decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(12),
                                        border: Border.all(width: 1,
                                          color: selectPlayerShadow1,
                                        ),
                                        gradient: const LinearGradient(
                                          end: Alignment.centerRight,
                                          colors: [
                                            selectPlayerShadow1, selectPlayerShadow2
                                          ],
                                          stops: [0.2, 1.0],
                                        ),
                                      ),
                                      child: Column(
                                        children: [
                                          Padding(
                                            padding: const EdgeInsets.all(12.0),
                                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Row(
                                                  children: [
                                                    Container(
                                                      height: 32, width: 32,
                                                      padding: const EdgeInsets.all(2),
                                                      decoration: BoxDecoration(
                                                        color: blackBg.withOpacity(.15),
                                                        borderRadius: BorderRadius.circular(5),
                                                      ),
                                                      child:CachedNetworkImage(imageUrl: match?.matchHeader?.team1?.team1Image ??
                                                          ImagePathConstant.teamDummyImage,
                                                        placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                                                        errorWidget: (context,url,error) => Image.network(ImagePathConstant.teamDummyImage),) /*Image.network(
                                                        match?.matchHeader?.team1?.team1Image ??
                                                            ImagePathConstant.teamDummyImage, fit: BoxFit.contain,
                                                      )*/,
                                                    ),
                                                    sbw(10),
                                                    Column(crossAxisAlignment: CrossAxisAlignment.start,
                                                      children: [
                                                        Text(
                                                          match?.matchHeader?.team1?.shortName.toString().toUpperCase() ?? "",
                                                          style: TextThemeFile.black14SemiBoldPoppins(context),
                                                        ),
                                                        team1Scores.isNotEmpty
                                                            ? Column(
                                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                                children: team1Scores.entries.map((entry) {
                                                                  final inningsList = entry.value;
                                                                  return RichText(textAlign: TextAlign.start,
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(text: "${inningsList.first.score}/${inningsList.first.wickets}",
                                                                          style: TextThemeFile.black20Bold(context),
                                                                        ),
                                                                        TextSpan(
                                                                          text: "(${inningsList.first.overs}) ",
                                                                          style: TextThemeFile.black12SemiBoldPoppins(context),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                              ) : Text(LocalizationService().getString('yetToBat',StringConstant.yetToBat ), style: TextThemeFile.activeText12Poppins(context),softWrap: true,),
                                                      ],
                                                    ),
                                                  ],
                                                ),
                                                Row(
                                                  children: [
                                                    Column(crossAxisAlignment: CrossAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          match?.matchHeader?.team2?.shortName.toString().toUpperCase() ?? "",
                                                          style: TextThemeFile.black14SemiBoldPoppins(context),
                                                        ),
                                                        team2Scores.isNotEmpty
                                                            ? Column(
                                                          crossAxisAlignment: CrossAxisAlignment.end,
                                                                children: team2Scores.entries.map((entry) {
                                                                  final inningsList = entry.value;
                                                                  return RichText(
                                                                    text: TextSpan(
                                                                      children: [
                                                                        TextSpan(
                                                                          text: "(${inningsList.first.overs}) ",
                                                                          style: TextThemeFile.black12SemiBoldPoppins(context),
                                                                        ),
                                                                        TextSpan(
                                                                          text: "${inningsList.first.score}/${inningsList.first.wickets}",
                                                                          style: TextThemeFile.black20Bold(context),
                                                                        ),
                                                                      ],
                                                                    ),
                                                                  );
                                                                }).toList(),
                                                              )
                                                            : Text(LocalizationService().getString('yetToBat',StringConstant.yetToBat ), style: TextThemeFile.activeText12Poppins(context),softWrap: true,),
                                                      ],
                                                    ),
                                                    sbw(10),
                                                    Container(height: 32, width: 32,
                                                      padding: const EdgeInsets.all(2),
                                                      decoration: BoxDecoration(color: blackBg.withOpacity(.15),
                                                        borderRadius: BorderRadius.circular(5),
                                                      ),
                                                      child: CachedNetworkImage(imageUrl: match?.matchHeader?.team2?.team2Image ??
                                                          ImagePathConstant.teamDummyImage,
                                                        placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                                                        errorWidget: (context,url,error) => Image.network(ImagePathConstant.teamDummyImage),)
                                                      // Image.network(
                                                      //   match?.matchHeader?.team2?.team2Image ??
                                                      //       ImagePathConstant.teamDummyImage, fit: BoxFit.contain,
                                                      // ),
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            ),
                                          ),
                                          dividerWithColor(splashBgColor),
                                          sb(20),
                                          match?.matchHeader?.stateId == 3 || match?.matchHeader?.stateId == "3"
                                              ? Row(
                                                  mainAxisAlignment: MainAxisAlignment.center,
                                                  children: [
                                                    match?.matchHeader?.state == "Live"
                                                        ? Container(height: 5, width: 5,
                                                            margin: const EdgeInsets.fromLTRB(6, 0, 6, 0),
                                                            decoration: BoxDecoration(color: liveRed,
                                                              borderRadius: BorderRadius.circular(15),),
                                                          ) : Container(),
                                                    Text(match?.matchHeader?.state ?? "",
                                                        style: TextThemeFile.black10BoldPoppins(context))
                                                  ],
                                                )
                                              : Text(match?.stateTitle ?? "", style: TextThemeFile.black10BoldPoppins(context)),
                                          match?.matchHeader?.state == match?.matchHeader?.status
                                              ? Container() : Text(
                                                  match?.matchHeader?.status.toString() ?? "",
                                                  style: TextThemeFile.black10BoldPoppins(context)),
                                          sb(5),
                                          match?.matchHeader?.stateId == 3 || match?.matchHeader?.stateId == "3"?  Container(
                                            margin: const EdgeInsets.all(12),
                                            padding: const EdgeInsets.fromLTRB(5, 12, 5, 12),
                                            decoration: BoxDecoration(
                                              color: liveScoreCard, borderRadius: BorderRadius.circular(8),
                                            ),
                                            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                              children: [
                                                Expanded(
                                                  child: Row(
                                                    children: [
                                                      isOnStrike ? SvgPicture.asset(ImagePathConstant.batting,
                                                        height: 20,) : Container(),
                                                      sbw(5),
                                                      Expanded(
                                                        child: Text(
                                                          "${(match?.batsmanStriker?.batName ?? '').length > 12 ? "${match?.batsmanStriker?.batName?.substring(0, 12)}..." : match?.batsmanStriker?.batName ?? ''}"
                                                          " ${match?.batsmanStriker?.batRuns ?? 0}"
                                                          " (${match?.batsmanStriker?.batBalls ?? 0})",
                                                          style: TextThemeFile.whiteSemiBold12Poppins(context),
                                                          overflow: TextOverflow.ellipsis,
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ),
                                                Container(width: 1, height: 30, color: white.withOpacity(.4),),
                                                sbw(5),
                                                Expanded(
                                                  child: Text(
                                                    "${(match?.batsmanNonStriker?.batName ?? '').length > 12 ? "${match?.batsmanNonStriker?.batName?.substring(0, 12)}..." : match?.batsmanNonStriker?.batName ?? ''} ${match?.batsmanNonStriker?.batRuns ?? 0} (${match?.batsmanNonStriker?.batBalls ?? 0})",
                                                    style: TextThemeFile.white12Medium(context), overflow: TextOverflow.ellipsis,
                                                  ),),
                                              ],)):Container(),
                                          match?.matchHeader?.stateId == 3 || match?.matchHeader?.stateId == "3" ?  Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                            children: [
                                              Text(
                                                  match?.bowlerStriker?.bowlName ?? '',
                                                  style: TextThemeFile.black12Medium(context)),
                                              Text(
                                                  "${match?.bowlerStriker?.bowlWkts ?? 0}/${match?.bowlerStriker?.bowlRuns ?? 0} (${match?.bowlerStriker?.bowlOvs ?? 0})",
                                                  style: TextThemeFile.black14SemiBoldPoppins(context)),
                                            ],):Container(),
                                          sb(10),
                                          match?.matchHeader?.stateId == 3 || match?.matchHeader?.stateId == "3"
                                              ? SingleChildScrollView(
                                            padding: const EdgeInsets.symmetric(horizontal: 8),
                                            reverse: true,
                                            scrollDirection: Axis.horizontal,
                                                child: Row(
                                                mainAxisAlignment: MainAxisAlignment.center,
                                                children: summaryItems.reversed.map((score) {
                                                return Padding(padding: const EdgeInsets.symmetric(horizontal: 4.0),
                                                  child: score.isNotEmpty ? Container(
                                                    padding: const EdgeInsets.symmetric(horizontal: 8.0),
                                                          height:25,
                                                    constraints: const BoxConstraints(minWidth:25),
                                                          decoration: BoxDecoration(color: (score == 'W' || score == 'w')
                                                                ? liveRed : liveScoreCard,       shape: BoxShape.rectangle, // Use rectangle shape for dynamic width
                                                            borderRadius: BorderRadius.circular(12.5), ),// Rounded edges),
                                                          child: Center(child: Text(score, style: TextThemeFile.white12w600Poppins(context),textAlign: TextAlign.center,)),
                                                        ) : Container(
                                                          width: 25, height: 25, padding: const EdgeInsets.all(5),
                                                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.5),
                                                            border: Border.all(color: activeText, width: 1),
                                                          ),),);}).toList(),),
                                              ):Container(),
                                          sb(10),],),
                                    );
                                  },) : Container(),
                ),
              ),
            );
          },
        ),
      ),);
  }
  //refresh on scroll up
  Future<void> _handleRefresh(BuildContext context) async {
    await Future.delayed(const Duration(seconds: 1));
    context.read<LiveScoreCubit>().liveScore();
  }
}
