import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class PlayerComparisonWidget extends StatelessWidget {
  final dynamic compareData;
  final String titleKey;
  final String titleStringConstant;
  final String message1Key;
  final String message2Key;
  final String message3Key;
  final String matchId;
  final int sportId;
  final String teamId;
  final String compareTeamId;

  const PlayerComparisonWidget({
    super.key,
    required this.compareData,
    required this.titleKey,
    required this.titleStringConstant,
    required this.message1Key,
    required this.message2Key,
    required this.message3Key,
    required this.matchId,
    required this.sportId,
    required this.teamId,
    required this.compareTeamId,
  });

  @override
  Widget build(BuildContext context) {
    // Check if data is empty
    if (compareData?.currentUser?.isEmpty ?? true) {
      return Container();
    }

    return Container(
      width: deviceWidth(context),
      color: white,
      child: Column(
        children: [
          sb(5),
          Text(
              LocalizationService().getString(titleKey, titleStringConstant),
              style: TextThemeFile.black14SemiBoldPoppinsFixed(context)
          ),
          sb(5),
          RichText(
              text: TextSpan(
                  children: [
                    TextSpan(
                      text: message1Key ?? "",
                      style: TextThemeFile.activeText12MediumPoppins(context),
                    ),
                    TextSpan(
                      text: " $message2Key ",
                      style: compareData?.flagCode == "red"
                          ? TextThemeFile.textRed14Bold(context)
                          : TextThemeFile.green14BoldPoppins(context),
                    ),
                    TextSpan(
                      text: message3Key,
                      style: TextThemeFile.activeText12MediumPoppins(context),
                    ),
                  ]
              )
          ),
          sb(15),
          Padding(
            padding: const EdgeInsets.all(12.0),
            child: IntrinsicHeight(
              child: Row(
                children: [
                  Expanded(
                      child: _buildPlayerColumn(
                          context,
                          compareData?.currentUser ?? [],
                          isCurrentUser: true
                      )
                  ),
                  verticalDividerWithColor(activeText.withOpacity(.2)),
                  Expanded(
                      child: _buildPlayerColumn(
                          context,
                          compareData?.comparedUser ?? [],
                          isCurrentUser: false
                      )
                  ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }

  Widget _buildPlayerColumn(BuildContext context, List players, {bool isCurrentUser = true}) {
    return Column(
      children: List.generate(players.length, (index) {
        final player = players[index];
        return Column(
          children: [
            Padding(
              padding: EdgeInsets.only(
                  bottom: 5.0,
                  right: isCurrentUser ? 8 : 0,
                  left: !isCurrentUser ? 8 : 0,
                  top: 5
              ),
              child: Row(
                mainAxisAlignment: isCurrentUser
                    ? MainAxisAlignment.start
                    : MainAxisAlignment.end,
                children: isCurrentUser
                    ? _buildCurrentUserPlayerRow(context, player, index)
                    : _buildComparedUserPlayerRow(context, player, index),
              ),
            ),
            divider()
          ],
        );
      }),
    );
  }

  List<Widget> _buildCurrentUserPlayerRow(BuildContext context, dynamic player, int index) {
    return [
      _buildPlayerAvatar(
          context,
          player,
          onTap: () => _navigateToPlayerInfo(
              context,
              player,
              teamId: teamId
          )
      ),
      sbw(5),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              player.nickName ?? "",
              style: TextThemeFile.black12BoldPoppins(context),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              "${player.teamSName ?? ""} ${player.role == "" ? "" : "-"} ${player.role}",
              style: TextThemeFile.activeText10NormalPoppins(context),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      _buildPlayerPoints(context, player)
    ];
  }

  List<Widget> _buildComparedUserPlayerRow(BuildContext context, dynamic player, int index) {
    return [
      _buildPlayerPoints(context, player),
      Expanded(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              player.nickName ?? "",
              style: TextThemeFile.black12BoldPoppins(context),
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
            Text(
              "${player.teamSName ?? ""} ${player.role == "" ? "" : "-"} ${player.role}",
              style: TextThemeFile.activeText10NormalPoppins(context),
              textAlign: TextAlign.right,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
      sbw(5),
      _buildPlayerAvatar(
          context,
          player,
          onTap: () => _navigateToPlayerInfo(
              context,
              player,
              teamId: compareTeamId
          ),
          isReversed: true
      )
    ];
  }

  Widget _buildPlayerAvatar(BuildContext context, dynamic player, {Function()? onTap, bool isReversed = false}) {
    final isSpecialPlayer = player.isUserCaptain == true || player.isUserViceCaptain == true;

    return GestureDetector(
      onTap: onTap,
      child: isSpecialPlayer
          ? Stack(
        clipBehavior: Clip.none,
        children: [
          CircleAvatar(
              radius: 22,
              backgroundColor: activeText.withOpacity(.1),
              backgroundImage: NetworkImage(
                  player.image ?? ImagePathConstant.networkImage2
              )
          ),
          Positioned(
            left: isReversed ? null : -3,
            right: isReversed ? -3 : null,
            top: -3,
            child: Container(
              height: 20,
              width: 20,
              padding: const EdgeInsets.all(3),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  color: mainColor
              ),
              child: Center(
                child: Text(
                  player.isUserCaptain == true ? "C" : "VC",
                  style: TextThemeFile.white8MediumPoppins(context),
                  textAlign: TextAlign.center,
                ),
              ),
            ),
          )
        ],
      )
          : CircleAvatar(
          radius: 22,
          backgroundColor: activeText.withOpacity(.1),
          backgroundImage: NetworkImage(
              player.image ?? ImagePathConstant.networkImage2
          )
      ),
    );
  }

  Widget _buildPlayerPoints(BuildContext context, dynamic player) {
    final isSpecialPlayer = player.isUserCaptain == true || player.isUserViceCaptain == true;

    if (!isSpecialPlayer) {
      return Text(
        player.points ?? "0",
        style: TextThemeFile.black12BoldPoppins(context),
        textAlign: TextAlign.left,
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      );
    }

    return Column(
      children: [
        Text(
          player.points ?? "0",
          style: TextThemeFile.black12BoldPoppins(context),
          textAlign: TextAlign.left,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
        Text(
          player.isUserCaptain == true
              ? (player.captainPointsString.toString() ?? "0")
              : (player.viceCaptainPointsString.toString() ?? "0"),
          style: TextThemeFile.activeText9Poppins(context),
          textAlign: TextAlign.left,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
        ),
      ],
    );
  }

  void _navigateToPlayerInfo(BuildContext context, dynamic player, {required String teamId}) {
    callNextScreen(
        context,
        AppRoute.playerInfo,
        argument: {
          'player': player,
          'matchId': matchId,
          'playerFullInfo': false,
          'teamId': teamId,
          'sportId': (sportId - 1)
        }
    );
  }
}