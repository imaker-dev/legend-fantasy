import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_contest_create_team_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/create_team_bottom_sheet.dart';
import 'package:fantasy_app/main.dart';

class CustomMyJoinContestCard extends StatefulWidget {
  final VoidCallback onTap;
  final String winningPercentage;
  final String upToCount;
  final String winningPrice;
  final String contestTeamCount;
  final List<TeamData> teamList;
  final UpcomingMatchData upcomingMatchModel;
  final ContestData contestData;
  final int userCreatedTeamLength;
  final bool isFlexible;
  final VoidCallback shareTap;
  final bool isPrivateContest;
  final Function(TeamData t) switchTeamTap;

  const CustomMyJoinContestCard({
    super.key,
    required this.onTap,
    required this.winningPercentage,
    required this.upToCount,
    required this.winningPrice,
    required this.contestTeamCount,
    required this.teamList,
    required this.upcomingMatchModel,
    required this.contestData,
    required this.userCreatedTeamLength,
    required this.isFlexible,
    required this.shareTap,
    required this.isPrivateContest,
    required this.switchTeamTap,
  });

  @override
  State<CustomMyJoinContestCard> createState() =>
      _CustomMyJoinContestCardState();
}

class _CustomMyJoinContestCardState extends State<CustomMyJoinContestCard> {
  bool isExpand = false;

  @override
  Widget build(BuildContext context) {
    int totalSpot = widget.contestData.maxParticipants ?? 0;
    int joinSpot = widget.contestData.currentParticipants ?? 0;
    double progress = 1 - ((totalSpot - joinSpot) / totalSpot);
    return Container(
      margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
      decoration: BoxDecoration(
          color: blue.withOpacity(0.2),
          borderRadius: BorderRadius.circular(10)),
      child: Column(
        children: [
          if (widget.isPrivateContest)
            Padding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
              child: Row(
                children: [
                  Expanded(
                      child: Text(
                    LocalizationService().getString(
                        'shareWithFriends', StringConstant.shareWithFriends),
                    style: TextThemeFile.lightActiveText05semiBold12Poppins(
                        context),
                  )),
                  InkWell(
                      overlayColor: WidgetStateColor.transparent,
                      onTap: widget.shareTap,
                      child: SvgPicture.asset(
                        ImagePathConstant.shareIcon,
                        colorFilter: ColorFilter.mode(
                            pointBackupText.withOpacity(0.6), BlendMode.srcIn),
                        height: 15,
                        width: 15,
                      )),
                ],
              ),
            ),
          InkWell(
            overlayColor: WidgetStateProperty.all(transparent),
            onTap: widget.onTap,
            child: Container(
              padding: const EdgeInsets.only(bottom: 12),
              decoration: BoxDecoration(
                  color: white,
                  borderRadius: BorderRadius.circular(10),
                  boxShadow: const <BoxShadow>[
                    BoxShadow(
                        color: myMatchCardBg,
                        blurRadius: 2.0,
                        spreadRadius: 0,
                        offset: Offset(0, 5)),
                  ]),
              child: Column(
                children: [
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
                    child: Row(
                      children: [
                        Text(
                          widget.contestData.contestName ?? '',
                          style: TextThemeFile.activeText12Poppins(context),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
                    margin: const EdgeInsets.only(bottom: 16),
                    child: Row(
                      children: [
                        Expanded(
                            child: (widget.contestData.IsPrivateContest ??
                                    false)
                                ? Text(
                                    'Contest by ${widget.contestData.privatecontestName ?? ''}',
                                    style:
                                        TextThemeFile.black16SemiBold(context),
                                  )
                                : (widget.contestData.totalWinnigAmount == 0)
                                    ? Text(
                                        StringConstant.practiceContest,
                                        style: TextThemeFile.black24BoldKunnari(
                                            context),
                                      )
                                    : RichText(
                                        text: TextSpan(children: [
                                        TextSpan(
                                            text: StringConstant.rupeesTitle
                                                .trim(),
                                            style: TextThemeFile.black24Bold(
                                                context)),
                                        TextSpan(
                                            text: formatToIndianCurrency(widget
                                                        .isFlexible &&
                                                    (double.parse(widget
                                                            .contestData
                                                            .flexTotalWinningAmount
                                                            .toString()) >
                                                        0)
                                                ? widget.contestData
                                                        .flexTotalWinningAmount ??
                                                    0
                                                : widget.contestData
                                                        .totalWinnigAmount ??
                                                    0),
                                            style: TextThemeFile
                                                .black24BoldKunnari(context)),
                                      ]))),
                      ],
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(left: 16, right: 16),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor: lightRed,
                        color: mainColor2,
                        minHeight: 5,
                      ),
                    ),
                  ),
                  Container(
                    margin: const EdgeInsets.only(
                        left: 16, right: 16, top: 7, bottom: 12),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          totalSpot - joinSpot != 0
                              ? '${totalSpot - joinSpot} ${LocalizationService().getString('spotsLeft', StringConstant.spotsLeft)}'
                              : LocalizationService().getString(
                                  'contestFull', StringConstant.contestFull),
                          style: TextThemeFile.textRed12Poppins(context),
                        ),
                        Text(
                          '$totalSpot ${LocalizationService().getString('spots', StringConstant.spots).toLowerCase()}',
                          style: TextThemeFile.activeText12Poppins(context),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: MediaQuery.of(context).size.width,
                    padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),
                    decoration: const BoxDecoration(
                        color: fillColor, borderRadius: BorderRadius.only()),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          children: [
                            SvgPicture.asset(
                              widget.isFlexible
                                  ? ImagePathConstant.flexibleImage
                                  : ImagePathConstant.rightRoundedImage,
                              height: widget.isFlexible ? 12 : 20,
                            ),
                            sbw(2),
                            Text(
                              widget.isFlexible
                                  ? LocalizationService().getString(
                                      'contestTypeFilter6',
                                      StringConstant.contestTypeFilter6)
                                  : LocalizationService().getString(
                                      'contestTypeFilter5',
                                      StringConstant.contestTypeFilter5),
                              style: TextThemeFile.activeText12MediumKunnari(
                                  context),
                            ),
                            sbw(2),
                          ],
                        ),
                        Row(
                          children: [
                            Icon(
                              Icons.emoji_events_outlined,
                              size: getIconSize(18, context),
                              color: blackBg,
                            ),
                            sbw(2),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: widget.winningPercentage +
                                      StringConstant.percentage,
                                  style:
                                      TextThemeFile.activeText12MediumKunnari(
                                          context)),
                            ])),
                            sbw(2),
                          ],
                        ),
                        Row(
                          children: [
                            Container(
                              alignment: Alignment.center,
                              height: getHeight(20, context),
                              width: getWidth(20, context),
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border:
                                      Border.all(color: blackBg, width: 1.5)),
                              child: Text(
                                int.parse(widget.upToCount) > 1 ? 'M' : 'S',
                                style: TextThemeFile.black9SemiBoldPoppins(
                                    context),
                              ),
                            ),
                            sbw(3),
                            Text(
                              int.parse(widget.upToCount) > 1
                                  ? LocalizationService().getString(
                                          'upTo', StringConstant.upTo) +
                                      widget.upToCount
                                  : LocalizationService().getString(
                                      'single', StringConstant.single),
                              style: TextThemeFile.activeText12MediumKunnari(
                                  context),
                            ),
                            sbw(2),
                          ],
                        ),
                        Row(
                          children: [
                            SvgPicture.asset(
                              ImagePathConstant.medalImage,
                              height: getHeight(20, context),
                              colorFilter: const ColorFilter.mode(
                                  blackBg, BlendMode.srcIn),
                            ),
                            sbw(2),
                            RichText(
                                text: TextSpan(children: [
                              TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.activeText12(context)),
                              TextSpan(
                                text: widget.winningPrice,
                                style: TextThemeFile.activeText12MediumKunnari(
                                    context),
                              ),
                            ])),
                          ],
                        )
                      ],
                    ),
                  ),
                  InkWell(
                    onTap: () {
                      setState(() {
                        if (isExpand) {
                          isExpand = false;
                        } else {
                          isExpand = true;
                        }
                      });
                    },
                    child: Container(
                      padding:
                          const EdgeInsets.only(top: 16, right: 16, left: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              "${LocalizationService().getString('joinWith', StringConstant.joinWith)} ${widget.contestTeamCount} ${LocalizationService().getString('team', StringConstant.team)}",
                              style:
                                  TextThemeFile.black14MediumPoppins(context),
                            ),
                          ),
                          Icon(
                            isExpand
                                ? Icons.expand_less_sharp
                                : Icons.expand_more_sharp,
                            size: 25,
                          )
                        ],
                      ),
                    ),
                  ),
                  Material(
                    color: transparent,
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      child: !isExpand
                          ? Container(
                              alignment: Alignment.centerLeft,
                              margin: const EdgeInsets.fromLTRB(16, 4, 16, 5),
                              child: SingleChildScrollView(
                                scrollDirection: Axis.horizontal,
                                child: Row(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: List.generate(
                                        widget.teamList.length, (index) {
                                      return Container(
                                        margin: const EdgeInsets.only(right: 5),
                                        padding: const EdgeInsets.fromLTRB(
                                            8, 4, 8, 4),
                                        decoration: BoxDecoration(
                                            color: fieldBoxBg,
                                            borderRadius:
                                                BorderRadius.circular(5)),
                                        child: Text(
                                            widget.teamList[index]
                                                    .userTeamName ??
                                                '',
                                            style: TextThemeFile
                                                .activeText14Poppins(context)),
                                      );
                                    })),
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  ),
                  Material(
                    color: transparent,
                    child: AnimatedSize(
                      duration: const Duration(milliseconds: 300),
                      child: isExpand
                          ? Container(
                              margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                              child: ListView.builder(
                                shrinkWrap: true,
                                physics: const NeverScrollableScrollPhysics(),
                                itemCount: widget.teamList.length,
                                itemBuilder: (context, index) {
                                  List<Players> allPlayers =
                                      widget.teamList[index].players ?? [];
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
                                      }
                                    }
                                  }
                                  return CustomContestCreateTeamCard(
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
                                            playerList: widget
                                                    .teamList[index].players ??
                                                [],
                                            upcomingMatchModel:
                                                widget.upcomingMatchModel,
                                            userName: userName ?? '',
                                            wkList: wkList,
                                            batterList: batsmanList,
                                            bowlerList: bowlingList,
                                            allRoundList: allRounderList,
                                            captainId: widget.teamList[index]
                                                    .captain?.playerId ??
                                                '',
                                            viceCaptainId: widget
                                                    .teamList[index]
                                                    .viceCaptain
                                                    ?.playerId ??
                                                '',
                                            showPoints: false,
                                            teamId:
                                                widget.teamList[index].sId ??
                                                    '',
                                            backupPlayer: widget
                                                    .teamList[index].backups ??
                                                [],
                                            teamName: widget.teamList[index]
                                                    .userTeamName ??
                                                '',
                                            totalPoints: widget
                                                .teamList[index].totalPoints
                                                .toString(),
                                            editTap: () {
                                              pop(context);
                                              callNextScreen(context,
                                                  AppRoute.createTeamTabPage,
                                                  argument: {
                                                    'matchId': widget
                                                        .teamList[index]
                                                        .matchId,
                                                    'contestId': '',
                                                    'teamId': widget
                                                        .teamList[index].sId,
                                                    'amount': 0,
                                                    'upcomingmatchModel': widget
                                                        .upcomingMatchModel,
                                                    'mode': 'edit'
                                                  });
                                            },
                                            sportTab: initialTab,
                                          );
                                        },
                                      );
                                    },
                                    teamName:
                                        '${widget.teamList[index].userTeamName}',
                                    captainName:
                                        widget.teamList[index].captain?.name ??
                                            '',
                                    viseCaptainName: widget.teamList[index]
                                            .viceCaptain?.name ??
                                        '',
                                    contestAmount:
                                        widget.contestData.entryFee ?? '0',
                                    editBtnClick: () {
                                      callNextScreen(
                                          context, AppRoute.createTeamTabPage,
                                          argument: {
                                            'contestId': '',
                                            'amount': 0,
                                            'teamId':
                                                widget.teamList[index].sId,
                                            'upcomingmatchModel':
                                                widget.upcomingMatchModel,
                                            'mode': 'edit'
                                          });
                                    },
                                    switchBtnClick: () {
                                      widget.switchTeamTap(
                                          widget.teamList[index]);
                                    },
                                    addBtnClick: () async {
                                      int perUserTeam =
                                          widget.contestData.perUserTeams;
                                      int length = widget.teamList.length;

                                      if (widget.userCreatedTeamLength >
                                          length) {
                                        callNextScreen(
                                            context, AppRoute.selectTeam,
                                            argument: {
                                              'upcomingMatchData':
                                                  widget.upcomingMatchModel,
                                              'contestData': widget.contestData,
                                              'isMultipleTeam': perUserTeam > 1
                                                  ? true
                                                  : false,
                                              'isFromPrivate': false,
                                            });
                                      } else {
                                        callNextScreen(
                                            context, AppRoute.createTeamTabPage,
                                            argument: {
                                              'contestId':
                                                  widget.contestData.sId,
                                              'amount': int.parse(
                                                  widget.contestData.entryFee ??
                                                      ""),
                                              'teamId': '',
                                              'upcomingmatchModel':
                                                  widget.upcomingMatchModel,
                                              'mode': 'add'
                                            });
                                      }
                                    },
                                    addBtnVisible:
                                        (widget.teamList.length == (index + 1))
                                            ? ((widget.teamList.length ==
                                                        widget.contestData
                                                            .perUserTeams) ||
                                                    widget.contestData
                                                            .perUserTeams <=
                                                        widget.teamList.length)
                                                ? false
                                                : true
                                            : false,
                                  );
                                },
                              ),
                            )
                          : const SizedBox.shrink(),
                    ),
                  )
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
