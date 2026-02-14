import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_create_team_player_credit_card.dart';
import 'package:fantasy_app/Custom/custom_ground_animation.dart';
import 'package:fantasy_app/Custom/custom_team_preview_grid_view.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CreateTeamBottomSheet extends StatelessWidget {
  final String team1SelectPlayerCount;
  final String team2SelectPlayerCount;
  final String creditCount;
  final String contestId;
  final List<Players> playerList;
  final List<Players> wkList;
  final List<Players> bowlerList;
  final List<Players> batterList;
  final List<Players> allRoundList;
  final List<Players> backupPlayer;
  final String userName;
  final UpcomingMatchData upcomingMatchModel;
  final String captainId;
  final String viceCaptainId;
  final bool showPoints;
  final String teamId;
  final String teamName;
  final String? totalPoints;
  final VoidCallback? editTap;
  final int sportTab;
  final dynamic guruPoints;
  final VoidCallback? shareTap;
  final bool? isForDeepLinkTeamPreview;

  const CreateTeamBottomSheet(
      {super.key,
      required this.team1SelectPlayerCount,
      required this.team2SelectPlayerCount,
      required this.creditCount,
      required this.contestId,
      required this.playerList,
      required this.upcomingMatchModel,
      required this.userName,
      required this.wkList,
      required this.bowlerList,
      required this.batterList,
      required this.allRoundList,
      required this.captainId,
      required this.viceCaptainId,
      required this.showPoints,
      required this.teamId,
      required this.backupPlayer,
      required this.teamName,
      this.totalPoints,
      this.editTap,
      required this.sportTab, this.guruPoints, this.shareTap, this.isForDeepLinkTeamPreview,});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          image: DecorationImage(
              image: AssetImage((sportTab == 0)
                  ? ImagePathConstant.cricketGroundWithBoundaryImage
                  : (sportTab == 1)
                      ? ImagePathConstant.footballGroundImage
                      : (sportTab == 2)
                          ? ImagePathConstant.basketballGroundImage
                          : (sportTab == 3)
                              ? ImagePathConstant.baseballGroundImage
                              : (sportTab == 4)
                                  ? ImagePathConstant.kabaddiGroundImage
                                  : ImagePathConstant
                                      .cricketGroundWithBoundaryImage),
              fit: BoxFit.fill)),
      width: deviceWidth(context),
      padding: const EdgeInsets.fromLTRB(0, 0, 0, 0),
      child: Column(
        children: [
          Expanded(
            child: Column(
              //mainAxisAlignment: MainAxisAlignment.center,
              //crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (showPoints) ...[
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                          onTap: () {
                            pop(context);
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Icon(
                                Icons.clear,
                                color: white,
                              )),
                        ),
                        Expanded(
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(left: 6),
                                    child: Text(userName.toUpperCase(),
                                        style:
                                            TextThemeFile.white20MediumKunnari(
                                                context)),
                                  ),
                                  if (teamName.isNotEmpty)
                                    Container(
                                      margin: const EdgeInsets.only(left: 6),
                                      padding:
                                          const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                      decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(4),
                                          color: transparent.withOpacity(0.31)),
                                      child: Text(
                                        teamName,
                                        style: TextThemeFile.white10BoldKunnari(
                                            context),
                                      ),
                                    ),
                                ],
                              ),
                              Row(
                                children: [
                                  sbw(6),
                                  Expanded(
                                    child: RichText(
                                        text: TextSpan(children: [
                                      TextSpan(
                                          text: totalPoints,
                                          style: TextThemeFile
                                              .white22SemiBoldPoppins(context)),
                                      TextSpan(
                                          text: " ${LocalizationService().getString('pts',StringConstant.pts)}",
                                          style: TextThemeFile
                                              .white16NormalPoppins(context))
                                    ])),
                                  ),
                                  if(!(isForDeepLinkTeamPreview??false))GestureDetector(
                                    onTap:shareTap,
                                    //     () {
                                    //   shareTeam(teamName);
                                    // },
                                    child: SvgPicture.asset(
                                      ImagePathConstant.shareIcon,
                                    ),
                                  ),
                                  sbw(10),
                                  if (webViewData['teamPreviewPoints'] != '')
                                    GestureDetector(
                                      onTap: () {
                                        callNextScreen(context, AppRoute.webView,argument: {'screenName':'12'});
                                      },
                                      child: SvgPicture.asset(
                                        ImagePathConstant.pts,
                                        colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                                      ),
                                    ),
                                ],
                              )
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ] else ...[
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                    decoration: BoxDecoration(color: blackBg.withOpacity(0.8)),
                    child: Row(
                      children: [
                        InkWell(
                          onTap: () {
                            pop(context);
                          },
                          child: Container(
                              alignment: Alignment.center,
                              height: 35,
                              width: 35,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(30)),
                              child: const Icon(
                                Icons.clear,
                                color: white,
                              )),
                        ),
                        Expanded(
                          child: Row(
                            children: [
                              Container(
                                margin: const EdgeInsets.only(left: 6),
                                child: Text(userName.toUpperCase(),
                                    style: TextThemeFile.white20MediumKunnari(
                                        context)),
                              ),
                              if (teamName.isNotEmpty)
                                Container(
                                  margin: const EdgeInsets.only(left: 6),
                                  padding:
                                      const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(4),
                                      color: white.withOpacity(0.31)),
                                  child: Text(
                                    teamName,
                                    style: TextThemeFile.white10BoldKunnari(
                                        context),
                                  ),
                                ),
                              const Spacer(),
                              if(guruPoints != '0' && guruPoints !=null)Row(
                                children: [
                                  SizedBox(
                                      height: 20,
                                      width: 20,
                                      child: Image.asset(
                                        ImagePathConstant.guruGoldMedalImage,
                                        fit: BoxFit.contain,
                                      )),
                                  sbw(5),
                                  Text(guruPoints.toString(),
                                      style: TextThemeFile.white14Bold(context))
                                ],
                              )
                            ],
                          ),
                        ),
                        if (teamId.isNotEmpty)
                          InkWell(
                            onTap: !showPoints ? editTap : null,
                            child: const Icon(
                              Icons.edit_outlined,
                              color: white,
                            ),
                          ),
                        sbw(10),
                        if (webViewData['teamPreviewPoints'] != '')
                          GestureDetector(
                            onTap: () {
                              callNextScreen(context, AppRoute.webView,
                                  argument: {'screenName': '7'});
                            },
                            child: SvgPicture.asset(
                              ImagePathConstant.pts,
                              colorFilter: const ColorFilter.mode(white, BlendMode.srcIn)
                            ),
                          ),
                      ],
                    ),
                  ),
                  Container(
                      padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                      decoration: BoxDecoration(
                          color: blackBg.withOpacity(0.3),
                          border: const Border(
                            top: BorderSide(color: activeText, width: 1.2),
                            bottom: BorderSide(color: activeText, width: 1.2),
                          )),
                      child: CustomCreateTeamPlayerCreditCard(
                          playerCount: playerList.length.toString(),
                          team1ImageUrl: upcomingMatchModel.team1Image ??
                              ImagePathConstant.teamDummyImage,
                          team2ImageUrl: upcomingMatchModel.team2Image ??
                              ImagePathConstant.teamDummyImage,
                          team1Name: upcomingMatchModel.team1?.teamSName ?? '',
                          team2Name: upcomingMatchModel.team2?.teamSName ?? '',
                          team1SelectPlayerCount: team1SelectPlayerCount,
                          team2SelectPlayerCount: team2SelectPlayerCount,
                          creditCount: creditCount,
                          from: 'sheet',
                          playersTitleFontColor: white.withOpacity(0.5),
                          creditTitleFontColor: white.withOpacity(0.5))),
                ],
                if (!playerList.isNotEmpty)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        padding: const EdgeInsets.fromLTRB(24, 16, 24, 16),
                        decoration: BoxDecoration(
                            color: blackBg.withOpacity(0.5),
                            borderRadius: BorderRadius.circular(10)),
                        child: Column(
                          children: [
                            Text(LocalizationService().getString('noPlayerSelect',StringConstant.noPlayerSelect),
                                style: TextThemeFile.white14MediumPoppins(
                                    context)),
                            CustomButton(
                              title:LocalizationService().getString('startSelecting',StringConstant.startSelecting), 
                              onPress: () {
                                pop(context);
                                /*callNextScreen(context, AppRoute.createTeamTabPage,
                                    argument: {
                                      'matchId': upcomingMatchModel.matchId,
                                      'contestId': contestId,
                                      'teamId': '',
                                      'amount':0,
                                      'upcomingMatchModel': upcomingMatchModel,
                                      'mode': 'add'
                                    });*/
                              },
                              padding: EdgeInsets.zero,
                              margin: const EdgeInsets.only(top: 16, bottom: 0),
                              bgColor: white,
                              height: 50,
                              width: MediaQuery.of(context).size.width * 0.5,
                              borderRadius: 10,
                              textStyle:
                                  TextThemeFile.black16BoldPoppins(context),
                              /*fontColor: blackBg,
                              fontWeight: FontWeight.bold,
                              fontSize: 16,*/
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                if (playerList.isNotEmpty)
                  Expanded(
                    child: Container(
                      alignment: Alignment.center,
                      child: SingleChildScrollView(
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            if (sportTab == 1) const CustomGroundAnimation(),
                            Positioned(
                              child: Container(
                                alignment: Alignment.center,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  children: [
                                    if (sportTab == 0) ...[
                                      if (wkList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 0),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('wkFullForm',StringConstant.wkFullForm).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('gkFullForm',StringConstant.gkFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: wkList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (batterList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('batters',StringConstant.batters).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('forFullForm',StringConstant.forFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: batterList,
                                            viceCaptainId: viceCaptainId,
                                            captainId: captainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (allRoundList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('allRounder',StringConstant.allRounder).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('midFullForm',StringConstant.midFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: allRoundList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (bowlerList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('bowlers',StringConstant.bowlers).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('defFullForm',StringConstant.defFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: bowlerList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ]
                                    ]
                                    else if (sportTab == 1) ...[
                                      if (wkList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 0),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('wkFullForm',StringConstant.wkFullForm).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('gkFullForm',StringConstant.gkFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: wkList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (bowlerList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 15, top: 10),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('bowlers',StringConstant.bowlers).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('defFullForm',StringConstant.defFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                          team1Id: upcomingMatchModel
                                                  .team1?.teamId ??
                                              0,
                                          playerList: bowlerList,
                                          captainId: captainId,
                                          viceCaptainId: viceCaptainId,
                                          showPoint: showPoints,
                                          userCreatedTeamId: teamId,
                                          sportTab: sportTab,
                                        ),
                                      ],
                                      if (allRoundList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 10),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ? LocalizationService().getString('allRounder',StringConstant.allRounder).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('midFullForm',StringConstant.midFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                          team1Id: upcomingMatchModel
                                                  .team1?.teamId ??
                                              0,
                                          playerList: allRoundList,
                                          captainId: captainId,
                                          viceCaptainId: viceCaptainId,
                                          showPoint: showPoints,
                                          userCreatedTeamId: teamId,
                                          sportTab: sportTab,
                                        ),
                                      ],
                                      if (batterList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 10),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            (sportTab == 0)
                                                ?LocalizationService().getString('batters',StringConstant.batters).toUpperCase()
                                                : (sportTab == 1)
                                                    ? LocalizationService().getString('forFullForm',StringConstant.forFullForm).toUpperCase()
                                                    : '',
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: batterList,
                                            viceCaptainId: viceCaptainId,
                                            captainId: captainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                    ]
                                    else if (sportTab == 2) ...[
                                      if (wkList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 0),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text( LocalizationService().getString('guardFullForm',StringConstant.guardFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: wkList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (batterList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 15),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(  LocalizationService().getString('centerFullForm',StringConstant.centerFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: batterList,
                                            viceCaptainId: viceCaptainId,
                                            captainId: captainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (allRoundList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 15),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(LocalizationService().getString('forFullForm',StringConstant.forFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: allRoundList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                    ]
                                    else if (sportTab == 3) ...[
                                      if (wkList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 10),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text( LocalizationService().getString('ofFullForm',StringConstant.ofFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: wkList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (batterList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text( LocalizationService().getString('ifFullForm',StringConstant.ifFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: batterList,
                                            viceCaptainId: viceCaptainId,
                                            captainId: captainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (allRoundList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text( LocalizationService().getString('pFullForm',StringConstant.pFullForm).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: allRoundList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (bowlerList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color: transparent.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(4)),
                                          child: Text(  LocalizationService().getString('cFullForm',StringConstant.cFullForm).toUpperCase(),
                                            style: TextThemeFile.white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: bowlerList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ]
                                    ]
                                    else if (sportTab == 4) ...[
                                      if (wkList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 10, top: 10),
                                          decoration: BoxDecoration(
                                              color: transparent.withOpacity(0.1),
                                              borderRadius: BorderRadius.circular(4)),
                                          child: Text(  LocalizationService().getString('defFullForm',StringConstant.defFullForm).toUpperCase(),
                                            style: TextThemeFile.white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: wkList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (allRoundList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(
                                            LocalizationService().getString('allRounder',StringConstant.allRounder).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: allRoundList,
                                            captainId: captainId,
                                            viceCaptainId: viceCaptainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                      if (batterList.isNotEmpty) ...[
                                        Container(
                                          padding: const EdgeInsets.fromLTRB(
                                              8, 4, 8, 4),
                                          margin: const EdgeInsets.only(
                                              bottom: 5, top: 5),
                                          decoration: BoxDecoration(
                                              color:
                                                  transparent.withOpacity(0.1),
                                              borderRadius:
                                                  BorderRadius.circular(4)),
                                          child: Text(LocalizationService().getString('riderRole',StringConstant.riderRole).toUpperCase(),
                                            style: TextThemeFile
                                                .white12MediumPoppins(context),
                                          ),
                                        ),
                                        CustomTeamPreviewGridView(
                                            team1Id: upcomingMatchModel
                                                    .team1?.teamId ??
                                                0,
                                            playerList: batterList,
                                            viceCaptainId: viceCaptainId,
                                            captainId: captainId,
                                            showPoint: showPoints,
                                            userCreatedTeamId: teamId,
                                            sportTab: sportTab),
                                      ],
                                    ]
                                  ],
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],
            ),
          ),
          if (showPoints)
            Container(
              padding: const EdgeInsets.only(top: 11, bottom: 9),
              width: deviceWidth(context),
              alignment: Alignment.center,
              decoration: BoxDecoration(
                color: blackBg.withOpacity(0.3),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.only(right: 5),
                    decoration: const BoxDecoration(
                        color: team2DotColor, shape: BoxShape.circle),
                  ),
                  Text(
                    upcomingMatchModel.team1?.teamSName ?? '',
                    style: TextThemeFile.white10Medium(context),
                  ),
                  sbw(15),
                  Container(
                    width: 5,
                    height: 5,
                    margin: const EdgeInsets.only(right: 5),
                    decoration: const BoxDecoration(
                        color: white, shape: BoxShape.circle),
                  ),
                  Text(
                    upcomingMatchModel.team2?.teamSName ?? '',
                    style: TextThemeFile.white10Medium(context),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

}
