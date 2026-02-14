import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/custom_team_captain_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomTeamPreviewGridView extends StatelessWidget {
  final List<Players> playerList;
  final String captainId;
  final String viceCaptainId;
  final dynamic team1Id;
  final bool showPoint;
  final String userCreatedTeamId;
  final dynamic sportTab;

  const CustomTeamPreviewGridView(
      {super.key,
      required this.playerList,
      required this.captainId,
      required this.viceCaptainId,
      required this.team1Id,
      required this.showPoint,
      required this.userCreatedTeamId,
      required this.sportTab});
  @override
  Widget build(BuildContext context) {
    String playerId = playerList[0].playerId ?? '';
    return (playerList.length < 2)
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CustomTeamCaptainCard(
                roundBgColor: blackBg,
                roundBorderColor: white,
                captainTypeLetter: (playerId == captainId)
                    ? (initialTab == 2)
                        ? StringConstant.pp
                        : StringConstant.c
                    : (playerId == viceCaptainId)
                        ? (initialTab == 2)
                            ? StringConstant.sp
                            : StringConstant.vc
                        : '',
                playerName: playerList[0].nickName ?? '',
                playerNameCardBgColor:
                    (team1Id.toString() == playerList[0].teamId)
                        ? blackBg
                        : white,
                playerImageUrl: playerList[0].image ?? '',
                playerNameFontColor:
                    (team1Id.toString() == playerList[0].teamId)
                        ? white
                        : blackBg,
                playerNameFontSize: 12,
                playerNameFontWeight: FontWeight.w500,
                captainTypeLetterColor: white,
                captainCircleVisible: (playerId == captainId)
                    ? true
                    : (playerId == viceCaptainId)
                        ? true
                        : false,
                playerPoints: showPoint
                    ? '${playerList[0].points} ${LocalizationService().getString('pts', StringConstant.pts)}'
                    : '',
                onTap: () {
                  if (showPoint) {
                    callNextScreen(context, AppRoute.playerInfo, argument: {
                      'player': playerList[0],
                      'matchId': '',
                      'playerFullInfo': false,
                      'teamId': userCreatedTeamId,
                      'sportId': sportTab,
                    });
                  } else {
                    showTopSnackBar(
                        context,
                        'Player Points Updated after the Match Start.',
                        errorToast);
                  }
                },
                credit:
                    !showPoint ? '${playerList[0].credits.toString()} Cr' : '',
                playerCardHeight: 45,
              ),
            ],
          )
        : GridView.count(
            shrinkWrap: true,
            crossAxisCount: 3,
            mainAxisSpacing: 0,
            crossAxisSpacing: 2,
            childAspectRatio: deviceWidth(context) * 0.003425,
            physics: const NeverScrollableScrollPhysics(),
            children: List.generate(playerList.length, (index) {
              String playerId = playerList[index].playerId ?? '';
              return Row(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  CustomTeamCaptainCard(
                    roundBgColor: blackBg,
                    roundBorderColor: white,
                    captainTypeLetter: (playerId == captainId)
                        ? (initialTab == 2)
                            ? StringConstant.pp
                            : StringConstant.c
                        : (playerId == viceCaptainId)
                            ? (initialTab == 2)
                                ? StringConstant.sp
                                : StringConstant.vc
                            : '',
                    playerName: playerList[index].nickName ?? '',
                    playerNameCardBgColor:
                        (team1Id.toString() == playerList[index].teamId)
                            ? blackBg
                            : white,
                    playerImageUrl: playerList[index].image ?? '',
                    playerNameFontColor:
                        (team1Id.toString() == playerList[index].teamId)
                            ? white
                            : blackBg,
                    playerNameFontSize: 12,
                    playerNameFontWeight: FontWeight.w500,
                    captainTypeLetterColor: white,
                    captainCircleVisible: (playerId == captainId)
                        ? true
                        : (playerId == viceCaptainId)
                            ? true
                            : false,
                    playerPoints: showPoint
                        ? '${playerList[index].points} ${LocalizationService().getString('pts', StringConstant.pts)}'
                        : '',
                    onTap: () {
                      if (showPoint) {
                        callNextScreen(context, AppRoute.playerInfo, argument: {
                          'player': playerList[index],
                          'matchId': '',
                          'playerFullInfo': false,
                          'teamId': userCreatedTeamId,
                          'sportId': sportTab,
                        });
                      } else {
                        showTopSnackBar(
                            context,
                            'Player Points Updated after the Match Start.',
                            errorToast);
                      }
                    },
                    credit: !showPoint
                        ? '${playerList[index].credits.toString()} Cr'
                        : '',
                    playerCardHeight: 45,
                  ),
                ],
              );
            }),
          );
  }
}
