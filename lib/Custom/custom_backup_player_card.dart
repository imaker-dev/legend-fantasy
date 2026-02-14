import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomBackupPlayerCard extends StatelessWidget {
  final String playerId;
  final String playerName;
  final String playerCredit;
  final String playerPoint;
  final String playerSelectedPr;
  final bool isPlayLastMatch;
  final String playerImageUrl;
  final Color cardBgColor;
  final Function(String playerId) addToTeam;
  final Function(String playerId) removeFromTeam;
  final bool isPlayerInTeam;
  final String teamName;
  final String role;
  final int length;
  final String matchId;
  final VoidCallback infoTap;
  final Color playerDotColor;

  const CustomBackupPlayerCard(
      {super.key,
      required this.playerId,
      required this.playerName,
      required this.playerCredit,
      required this.playerPoint,
      required this.playerSelectedPr,
      required this.isPlayLastMatch,
      required this.playerImageUrl,
      required this.cardBgColor,
      required this.addToTeam,
      required this.removeFromTeam,
      required this.isPlayerInTeam,
      required this.teamName,
      required this.length,
      required this.matchId,
      required this.infoTap,
      required this.role, required this.playerDotColor});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          children: [
            InkWell(
              overlayColor: WidgetStateProperty.all(blackBg.withOpacity(0.2)),
              onTap: () {
                isPlayerInTeam ? removeFromTeam(playerId) : addToTeam(playerId);
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                decoration: BoxDecoration(
                    color: isPlayerInTeam ? null : white,
                    gradient: isPlayerInTeam
                        ? LinearGradient(begin: Alignment.topLeft, colors: [
                            isPlayerInTeam ? selectPlayerShadow1 : white,
                            isPlayerInTeam ? selectPlayerShadow2 : white
                          ]) : null),
                child: Row(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        InkWell(
                            onTap: infoTap,
                            child: const Icon(
                              Icons.info_outline,
                              color: black,
                              size: 22,
                            )),
                        Stack(
                          children: [
                            Container(
                              height: 55,
                              width: 55,
                              decoration: BoxDecoration(
                                  shape: BoxShape.circle,
                                  border: Border.all(
                                      color: lineUpDivider, width: 1)),
                              child: ClipOval(
                                child: CachedNetworkImage(
                                    imageUrl: playerImageUrl == ''
                                        ? ImagePathConstant.networkImage2
                                        : playerImageUrl,
                                    fit: BoxFit.fill,
                                    placeholder: (context, url) =>
                                        Image.network(
                                            ImagePathConstant.networkImage2),
                                    errorWidget: (context, url, error) =>
                                        Image.network(
                                            ImagePathConstant.networkImage2)),
                              ),
                            ),
                            Positioned(
                                left: 5,
                                right: 5,
                                bottom: 0,
                                child: Container(
                                  alignment: Alignment.center,
                                  padding:
                                      const EdgeInsets.fromLTRB(4, 2, 4, 2),
                                  decoration: BoxDecoration(
                                      color: mainColor,
                                      borderRadius: BorderRadius.circular(3)),
                                  child: FittedBox(
                                    child: RichText(
                                        text: TextSpan(
                                      children: [
                                        TextSpan(
                                          text: teamName.toUpperCase(),
                                          style: TextThemeFile.white10SemiBoldPoppins(
                                              context),
                                        ),
                                        TextSpan(
                                            text: '- ${role.toUpperCase()}',
                                            style: TextThemeFile.white10Medium(
                                                context))
                                      ],
                                    )),
                                  ),
                                ))
                          ],
                        )
                      ],
                    ),
                    Expanded(
                      flex: 2,
                      child: Container(
                        margin:
                            const EdgeInsets.only(left: 8, top: 0, bottom: 0),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(playerName.length > 17
                                    ? '${playerName.substring(0, 15)}..'
                                    : playerName,
                                style: TextThemeFile.black14SemiBoldPoppins(
                                    context)),
                            sb(4),
                            Row(
                              children: [
                                Container(
                                  height: 8,
                                  width: 8,
                                  margin: const EdgeInsets.fromLTRB(4, 0, 4, 0),
                                  decoration: BoxDecoration(
                                      color: playerDotColor,
                                      borderRadius: BorderRadius.circular(15)),
                                ),
                                Container(
                                  width: 1.5,
                                  height: 10,
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: const BoxDecoration(
                                    color: activeText,
                                  ),
                                ),
                                Text(
                                  StringConstant.selBy +
                                      playerSelectedPr +
                                      StringConstant.percentage,
                                  style: TextThemeFile.activeText12Poppins(context),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Text(
                        playerPoint,
                        textAlign: TextAlign.center,
                        style: TextThemeFile.activeText14Poppins(context),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                        children: [
                          Text(playerCredit,
                              style:
                                  TextThemeFile.black14RegularPoppins(context)),
                          InkWell(
                            onTap: () {
                              isPlayerInTeam
                                  ? removeFromTeam(playerId)
                                  : addToTeam(playerId);
                            },
                            child: Container(
                              height: 24,
                              width: 24,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  color: isPlayerInTeam ? lightred : green,
                                  borderRadius: BorderRadius.circular(15)),
                              child: Icon(
                                isPlayerInTeam
                                    ? CupertinoIcons.minus
                                    : CupertinoIcons.add,
                                color: white,
                                size: 20,
                              ),
                            ),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if ((length >= 4 && !isPlayerInTeam) || false)
              Positioned(
                child: Container(
                  height: 75,
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                  decoration: BoxDecoration(color: white.withOpacity(0.5)),
                ),
              )
          ],
        ),
        divider()
      ],
    );
  }
}
