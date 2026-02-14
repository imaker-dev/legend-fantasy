import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_common_matches_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/winners_compare_details_model.dart';

//ignore: must_be_immutable
class RecentCommonMatches extends StatelessWidget {
  CompareModel? winnersCompareDetailsModel;
  String? compareId;
  RecentCommonMatches(
      {super.key, this.winnersCompareDetailsModel, this.compareId});
  //recent common matches screen
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            title: '',
            titleWidget: Text(
              LocalizationService().getString('recentCommonMatches',
                  StringConstant.recentCommonMatches.toUpperCase()),
              style: TextThemeFile.white18BoldKunnari(context),
            ),
          )),
      body: Padding(
        padding:
            const EdgeInsets.only(left: 16.0, right: 0, bottom: 20, top: 16),
        child: ListView.builder(
          itemCount:
              winnersCompareDetailsModel?.data?.matchedMatches?.length ?? 0,
          itemBuilder: (context, index) {
            return Padding(
              padding: const EdgeInsets.only(bottom: 8.0),
              child: CustomCommonMatchesCard(
                compareId: compareId,
                matchId: winnersCompareDetailsModel
                    ?.data?.matchedMatches?[index].matchId,
                createdTeamCountCompare: winnersCompareDetailsModel
                        ?.data
                        ?.matchedMatches?[index]
                        .comparisonResults
                        ?.compareuserteamcount
                        .toString() ??
                    "",
                highestPointCompare: winnersCompareDetailsModel
                        ?.data
                        ?.matchedMatches?[index]
                        .comparisonResults
                        ?.compareuserMaxPoints
                        .toString() ??
                    "",
                highestPointTeamNameCompare: winnersCompareDetailsModel
                    ?.data
                    ?.matchedMatches?[index]
                    .comparisonResults
                    ?.compareUserTeamName,
                userWinnerName: winnersCompareDetailsModel
                    ?.data?.compareData?.userDetails?.fullName,
                team1Name: winnersCompareDetailsModel?.data
                        ?.matchedMatches?[index].matchData?.team1?.teamSName ??
                    '',
                team2Name: winnersCompareDetailsModel?.data
                        ?.matchedMatches?[index].matchData?.team2?.teamSName ??
                    '',
                team2ImageUrl: winnersCompareDetailsModel?.data
                        ?.matchedMatches?[index].matchData?.team2?.image ??
                    ImagePathConstant.teamDummyImage,
                team1ImageUrl: winnersCompareDetailsModel?.data
                        ?.matchedMatches?[index].matchData?.team1?.image ??
                    ImagePathConstant.teamDummyImage,
                sportName: winnersCompareDetailsModel?.data?.compareData
                        ?.recentMatches?[index].matchDetails?.sportId ??
                    0,
                winningTagLine: winnersCompareDetailsModel
                        ?.data?.matchedMatches?[index].matchData?.state ??
                    '',
                date: formatDateToIST(
                    int.parse(winnersCompareDetailsModel?.data
                            ?.matchedMatches?[index].matchData?.startDate ??
                        ''),
                    format: 'dd MMM yyyy'),
                createdTeamCount: winnersCompareDetailsModel
                        ?.data
                        ?.matchedMatches?[index]
                        .comparisonResults
                        ?.userteamcount
                        .toString() ??
                    "",
                highestPoint: winnersCompareDetailsModel
                        ?.data
                        ?.matchedMatches?[index]
                        .comparisonResults
                        ?.userMaxPoints
                        .toString() ??
                    "",
                highestPointTeamName: winnersCompareDetailsModel?.data
                    ?.matchedMatches?[index].comparisonResults?.userTeamName,
                dreamTeamPoints: '0',
                teamData: winnersCompareDetailsModel
                        ?.data?.compareData?.recentMatches?[index].maxTeam ??
                    TeamData(),
                upcomingMatchData: winnersCompareDetailsModel?.data?.compareData
                        ?.recentMatches?[index].matchDetails ??
                    UpcomingMatchData(),
                cardType: 2,
              ),
            );
            // : Container();
          },
        ),
      ),
    );
  }
}
