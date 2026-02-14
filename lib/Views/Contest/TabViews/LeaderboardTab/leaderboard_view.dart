import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_leaderboard_rank_card.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/leaderboard_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Utils/pdf_download.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/all_repo/contest_repo/leaderboard_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/leaderboard_bloc/leaderboard_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:share_plus/share_plus.dart';

class LeaderboardView extends StatefulWidget {
  final bool isPastMatch;
  final ContestData contestData;
  final String matchStatus;
  const LeaderboardView(
      {super.key,
      required this.isPastMatch,
      required this.contestData,
      required this.matchStatus});

  @override
  State<LeaderboardView> createState() => _LeaderboardViewState();
}

class _LeaderboardViewState extends State<LeaderboardView> {
  LeaderboardRepo leaderboardRepo = LeaderboardRepo();

  LeaderboardModel? leaderboardModel;

  bool compareEnable = false;
  final GlobalKey<TooltipState> tooltipKey = GlobalKey<TooltipState>();
  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LeaderboardCubit(leaderboardRepo),
      child: BlocListener<LeaderboardCubit, LeaderboardState>(
        listener: (context, state) async {
          if (state is LeaderboardPdfSucess) {
            //leaderboardModel = state.leaderboardModel;
            String cleanUrl =
                state.leaderboardModel.data?.first.path?.split('?').first ?? "";
            // Extract filename from URL
            String fileName = cleanUrl.split('/').last;
            // Decode URL encoding if present
            fileName = Uri.decodeFull(fileName);
            //  print("leaderboardModel?.data?.first.path ${leaderboardModel?.data?.first.path}");
            try {
              final filePath = await PDFDownloader.downloadPDF(
                  state.leaderboardModel.data?.first.path ?? "", fileName);
              if (filePath != null) {
                showTopSnackBar(
                    context, "Downloaded successfully", sucessToast);
              } else {
                showTopSnackBar(context, "Failed to download, please try again",
                    errorToast);
              }
            } catch (e) {
              showTopSnackBar(context,
                  "Failed to download, please try again $e", errorToast);
            }
          }
          if (state is LeaderboardApiCalling) {
            context
                .read<LeaderboardCubit>()
                .getLeaderboardTeam(widget.contestData.sId ?? '');
          }

          if (state is LeaderboardFailure) {
            showTopSnackBar(context, state.error, errorToast);
            // showToast(state.error, errorToast);
          }
          if (state is LeaderboardSucess) {
            leaderboardModel = state.leaderboardModel;
          }
        },
        child: BlocBuilder<LeaderboardCubit, LeaderboardState>(
          builder: (context, state) {
            if (state is LeaderboardInitial) {
              context.read<LeaderboardCubit>().apiCalling();
              context
                  .read<LeaderboardCubit>()
                  .initializeSocketLeaderBoard(widget.contestData.sId ?? '');
            }
            return (state is LeaderboardLoading)
                ? CustomLoaderSkeleton(
                    padding: EdgeInsets.zero,
                    separatorBuilderHeight: 0,
                    widget: Container(
                      decoration: BoxDecoration(
                          border: Border.all(color: arrowBackground, width: 0),
                          color: white.withOpacity(0.2)),
                      child: Container(
                        height: 65,
                        decoration: BoxDecoration(
                            color: devinderColor.withOpacity(0.2),
                            border: const Border(
                                top: BorderSide(color: lightGrey, width: 2))),
                        child: Row(
                          // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            sbw(16),
                            Row(
                              children: [
                                Container(
                                  height: 45,
                                  width: 45,
                                  decoration: const BoxDecoration(
                                      color: dividerColor,
                                      shape: BoxShape.circle),
                                ),
                                sbw(5),
                                Container(
                                  height: 20,
                                  width: 55,
                                  color: devinderColor,
                                ),
                                sbw(5),
                                Container(
                                  height: 20,
                                  width: 20,
                                  color: devinderColor,
                                ),
                              ],
                            ),
                            Expanded(child: Container()),
                            Container(
                              height: 20,
                              width: 55,
                              color: devinderColor,
                            ),
                            sbw(10),
                            Container(
                              height: 20,
                              width: 35,
                              color: devinderColor,
                            ),
                            sbw(16),
                          ],
                        ),
                      ),
                    ),
                    listLength: 5)
                : Column(
                    children: [
                      Container(
                        alignment: Alignment.centerLeft,
                        margin:
                            const EdgeInsets.only(left: 16, right: 16, top: 16),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                  LocalizationService().getString(
                                      'beTheFirstContest',
                                      StringConstant.beTheFirstContest),
                                  style:
                                      TextThemeFile.activeText14MediumPoppins(
                                          context)),
                            ),
                            widget.isPastMatch
                                ? GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        compareEnable = !compareEnable;
                                      });
                                      if (compareEnable) {
                                        tooltipKey.currentState
                                            ?.ensureTooltipVisible();
                                      }
                                    },
                                    child: Tooltip(
                                      decoration:
                                          const BoxDecoration(color: mainColor),
                                      key: tooltipKey,
                                      textStyle:
                                          TextThemeFile.white8Poppins(context),
                                      message: LocalizationService().getString(
                                          'nowTapComparing',
                                          StringConstant.nowTapComparing),
                                      child: SvgPicture.asset(
                                        ImagePathConstant.compare,
                                        colorFilter: ColorFilter.mode(
                                            compareEnable ? green : blackBg,
                                            BlendMode.srcIn),
                                      ),
                                    ),
                                  )
                                : Container(),
                            // const Icon(Icons.people_outline),
                            if (widget.isPastMatch) sbw(18),
                            if (widget.isPastMatch)
                              GestureDetector(
                                  onTap: () {
                                    context
                                        .read<LeaderboardCubit>()
                                        .getPdfLeaderboardTeam(
                                            widget.contestData.sId ?? "");
                                  },
                                  child: const Icon(Icons.download_outlined))
                          ],
                        ),
                      ),
                      sb(8),
                      divider(),
                      Container(
                        width: deviceWidth(context),
                        margin: const EdgeInsets.fromLTRB(16, 20, 16, 11),
                        //padding: const EdgeInsets.only(left: 60, right: 60),
                        child: Row(
                          children: [
                            Expanded(
                                child: Text(
                              '${LocalizationService().getString('allTeam', StringConstant.allTeam)} (${leaderboardModel?.data?.length ?? ''})',
                              style: TextThemeFile.activeText14MediumPoppins(
                                  context),
                            )),
                            widget.isPastMatch
                                ? Container(
                                    margin: const EdgeInsets.only(right: 32),
                                    child: Text(
                                      LocalizationService().getString(
                                          'pts', StringConstant.points),
                                      style: TextThemeFile.activeText12Poppins(
                                          context),
                                    ),
                                  )
                                : Container(),
                            widget.isPastMatch
                                ? Text(
                                    LocalizationService()
                                        .getString('rank', StringConstant.rank),
                                    style: TextThemeFile.activeText12Poppins(
                                        context),
                                  )
                                : Container(),
                          ],
                        ),
                      ),
                      if (state is LeaderboardSucess ||
                          state is LeaderboardPdfSucess) ...[
                        if (leaderboardModel?.data?.isNotEmpty ?? false) ...[
                          Expanded(
                              child: ListView.builder(
                            itemCount: leaderboardModel?.data?.length ?? 0,
                            itemBuilder: (context, index) {
                              List<Players> allPlayers =
                                  leaderboardModel?.data?[index].players ?? [];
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.allRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      allRounderList.add(player);
                                      break;
                                    case StringConstant.batRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.bowlRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.midRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      allRounderList.add(player);
                                      break;
                                    case StringConstant.forRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.defRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.forRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      allRounderList.add(player);
                                      break;
                                    case StringConstant.centerRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      batsmanList.add(player);
                                      break;

                                    default:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.pRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    case StringConstant.cRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      bowlingList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        team1PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        team2PlayerCount++;
                                        creditCount =
                                            creditCount - playerCredit;
                                      }
                                      wkList.add(player);
                                      break;
                                    case StringConstant.allRounderRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      allRounderList.add(player);
                                      break;
                                    case StringConstant.riderRole:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team2PlayerCount++;
                                      }
                                      batsmanList.add(player);
                                      break;
                                    default:
                                      if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team1?.teamId
                                              .toString()) {
                                        creditCount =
                                            creditCount - playerCredit;
                                        team1PlayerCount++;
                                      } else if (player.teamId ==
                                          leaderboardModel
                                              ?.upcomingMatchData?.team2?.teamId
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
                              return CustomLeaderboardRankCard(
                                imageUrl: leaderboardModel?.data?[index]
                                        .userDetails?[0].profilePhoto ??
                                    '',
                                userName: leaderboardModel?.data?[index]
                                        .userDetails?[0].userAssignedName ??
                                    '',
                                teamName: leaderboardModel
                                        ?.data?[index].userTeamName ??
                                    '',
                                isPastMatch: widget.isPastMatch,
                                wonAmount: widget.isPastMatch
                                    ? '${leaderboardModel?.data?[index].prize.toString()}'
                                    : '0',
                                rank: widget.isPastMatch
                                    ? '${leaderboardModel?.data?[index].rank.toString()}'
                                    : '',
                                points: widget.isPastMatch
                                    ? '${leaderboardModel?.data?[index].totalPoints.toString()}'
                                    : '',
                                bgColor: widget.isPastMatch
                                    ? (userId ==
                                            leaderboardModel?.data?[index]
                                                .userDetails?[0].sId)
                                        ? (compareEnable == true)
                                            ? activeText.withOpacity(
                                                .2) // userId matches and compareEnable is true
                                            : joinedCardBg // userId matches but compareEnable is false
                                        : (compareEnable == true)
                                            ? deActiveBtn.withOpacity(
                                                .1) // userId doesn't match and compareEnable is true
                                            : white // userId doesn't match and compareEnable is false
                                    : white, // Not a past match, default to white
                                // bgColor: (widget.isPastMatch &&userId  == leaderboardModel?.data?[index].userDetails?[0].sId) ?(widget.isPastMatch &&userId  == leaderboardModel?.data?[index].userDetails?[0].sId &&compareEnable==true)?(widget.isPastMatch &&userId  == leaderboardModel?.data?[index].userDetails?[0].sId &&compareEnable==true)?mainColor.withOpacity(.1) :activeText.withOpacity(.1)  :joinedCardBg :white,
                                isMatchLive:
                                    (widget.matchStatus == StringConstant.live)
                                        ? true
                                        : false,
                                onTap: () {
                                  if (compareEnable == true) {
                                    if (leaderboardModel?.data?[index]
                                            .userDetails?[0].sId !=
                                        userId) {
                                      callNextScreen(
                                          context, AppRoute.compareTeam,
                                          argument: {
                                            'from': "leaderboard",
                                            'matchId':
                                                widget.contestData.matchId,
                                            'compareId': leaderboardModel
                                                ?.data?[index]
                                                .userDetails?[0]
                                                .sId,
                                            'userTeamId':
                                                leaderboardModel?.data?[0].sId,
                                            'compareTeamId': leaderboardModel
                                                ?.data?[index].sId,
                                            'compareSelectedTeam':
                                                leaderboardModel
                                                    ?.data?[index].userTeamName,
                                            'userSelectedTeam': leaderboardModel
                                                ?.data?[0].userTeamName,
                                            'sportName': initialTab
                                          });
                                    }
                                  } else {
                                    if (widget.isPastMatch ||
                                        leaderboardModel?.data?[index]
                                                .userDetails?[0].sId ==
                                            userId) {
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
                                            playerList: leaderboardModel
                                                    ?.data?[index].players ??
                                                [],
                                            upcomingMatchModel: leaderboardModel
                                                    ?.upcomingMatchData ??
                                                UpcomingMatchData(),
                                            userName: leaderboardModel
                                                    ?.data?[index]
                                                    .userDetails?[0]
                                                    .userAssignedName ??
                                                leaderboardModel?.data?[index]
                                                    .userDetails?[0].fullName ??
                                                "",
                                            //leaderboardModel?.data?[index].userDetails?[0].fullName ?? '',
                                            wkList: wkList,
                                            batterList: batsmanList,
                                            bowlerList: bowlingList,
                                            allRoundList: allRounderList,
                                            captainId: leaderboardModel
                                                    ?.data?[index]
                                                    .captain
                                                    ?.playerId ??
                                                '',
                                            viceCaptainId: leaderboardModel
                                                    ?.data?[index]
                                                    .viceCaptain
                                                    ?.playerId ??
                                                '',
                                            showPoints: widget.isPastMatch
                                                ? true
                                                : false,
                                            teamId: leaderboardModel
                                                    ?.data?[index].sId ??
                                                '',
                                            backupPlayer: leaderboardModel
                                                    ?.data?[index].backups ??
                                                [],
                                            teamName: leaderboardModel
                                                    ?.data?[index]
                                                    .userTeamName ??
                                                '',
                                            totalPoints: leaderboardModel
                                                    ?.data?[index].totalPoints
                                                    .toString() ??
                                                '0',
                                            shareTap: () {
                                              shareTeam(
                                                  leaderboardModel
                                                          ?.data?[index]
                                                          .userDetails?[0]
                                                          .fullName ??
                                                      "",
                                                  "${leaderboardModel?.upcomingMatchData?.team1?.teamName ?? ''} VS  ${leaderboardModel?.upcomingMatchData?.team1?.teamName ?? ''}",
                                                  leaderboardModel
                                                          ?.data?[index].sId ??
                                                      '');
                                            },
                                            editTap: () {},
                                            sportTab: initialTab,
                                          );
                                        },
                                      );
                                    }
                                  }
                                },
                                showWinningTagLine: (userId ==
                                    leaderboardModel
                                        ?.data?[index].userDetails?[0].sId),
                              );
                            },
                          )),
                        ] else ...[
                          sb(15),
                          Align(
                            alignment: Alignment.center,
                            child: SvgPicture.asset(
                              ImagePathConstant.noContestJoin,
                              fit: BoxFit.contain,
                            ),
                          ),
                          sb(15),
                          Container(
                            margin: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                            child: Text(
                              textAlign: TextAlign.center,
                              LocalizationService().getString(
                                  'noTeamsJoinedContest',
                                  StringConstant.noTeamsJoinedContest),
                              style: TextThemeFile.activeText12Poppins(context),
                            ),
                          )
                        ]
                      ] else if (state is LeaderboardLoading) ...[
                        Center(child: showProgressBar())
                      ]
                    ],
                  );
          },
        ),
      ),
    );
  }

  void shareTeam(String teamName, String matchDetails, String teamId) {
    String message = '''
${LocalizationService().getString('teamPerformanceTitle', StringConstant.teamPerformanceTitle)}

${LocalizationService().getString('teamName', StringConstant.teamName)} $teamName  
${LocalizationService().getString('matchDetails', StringConstant.matchDetails)} $matchDetails  

${LocalizationService().getString('teamPlayers', StringConstant.teamPlayers)} ${ApiConstant.teamShareDeepLink + teamId}

${LocalizationService().getString('downloadApp', StringConstant.downloadApp)} ${StringConstant.playStoreLink}  
${LocalizationService().getString('useReferralCode', StringConstant.useReferralCode)}
''';

    Share.share(message,
        subject: LocalizationService().getString(
            'teamPerformanceSubject', StringConstant.teamPerformanceSubject));
  }
//   void shareTeam(String teamName, String matchDetails) {
//     String message = '''
// 🏏 Check Out Team's Performance of the Match on Legend11! 🏆
//
// 📋 Team Name: $teamName
// 🔥 Match: $matchDetails
//
// 💪 Team Players:  url
//
//
// Download the app: https://example.com
// Don't forget to use my referral code for a bonus! 🎉
// ''';
//
//     Share.share(message, subject: "Team's Performance on Legend11");
//   }
}
