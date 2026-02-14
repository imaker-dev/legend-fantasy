import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_image_w_team_name.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/main.dart';

class CustomLineupRightCard extends StatelessWidget {
  final String playerName;
  final String playerId;
  final String playerPoint;
  final bool isPlayerInTeam;
  final String playerImageUrl;
  final Function(String playerId) addToTeam;
  final Function(String playerId) removeFromTeam;
  final String teamName;
  final String role;
  final String pts;
  final int length;
  final bool disablePlayer;

  const CustomLineupRightCard(
      {super.key,
      required this.playerName,
      required this.playerId,
      required this.playerPoint,
      required this.isPlayerInTeam,
      required this.playerImageUrl,
      required this.addToTeam,
      required this.removeFromTeam,
      required this.teamName,
      required this.length,
        required this.role,
        required this.pts, required this.disablePlayer});

  @override
  Widget build(BuildContext context) {
    int totalTeamPlayerLength=0;
    if(initialTab == 0 || initialTab==1){
      totalTeamPlayerLength=StringConstant.cricketTeamMember;
    }else if(initialTab == 2){
      totalTeamPlayerLength=StringConstant.basketballTeamMember;
    }else if(initialTab == 3){
      totalTeamPlayerLength=StringConstant.baseballTeamMember;
    }else if(initialTab == 4){
      totalTeamPlayerLength=StringConstant.kabaddiTeamMember;
    }
    return Stack(
      children: [
        Container(
          decoration:   BoxDecoration(
              color:isPlayerInTeam ? white : white,
              gradient: LinearGradient(begin: Alignment.topLeft, colors: [
                isPlayerInTeam ? selectPlayerShadow1 : white,
                isPlayerInTeam ? selectPlayerShadow2 : white
              ]),
             border: const Border(left: BorderSide(color: lineUpDivider,width: 0.5))
          ),
          child: InkWell(
            overlayColor: WidgetStateProperty.all(transparent),
            onTap: (){
              isPlayerInTeam ? removeFromTeam(playerId) : addToTeam(playerId);
            },
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.only(
                      left: 7, bottom: 6, top: 6, right: 16),
                  child: Row(
                    children: [
                      InkWell(
                        overlayColor: WidgetStateProperty.all(transparent),
                        onTap: () {
                          isPlayerInTeam ? removeFromTeam(playerId) : addToTeam(playerId);
                        },
                        child:   Icon(isPlayerInTeam ? Icons.remove_circle:Icons.add_circle,
                            color: isPlayerInTeam ? lightred : green, size: 30),
                      ),
                      Expanded(
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Column(crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                FittedBox(
                                  child: Text(
                                       playerName,
                                      style: TextThemeFile.black14SemiBoldPoppins(context)),
                                ),
                                Row(
                                  children: [
                                    Text(role,style: TextThemeFile.activeText11Poppins(context),),
                                    Container(
                                      height: 5, width: 5,
                                      margin: const EdgeInsets.fromLTRB(4, 0, 4, 0),
                                      decoration: BoxDecoration(
                                          color: activeText,
                                          borderRadius: BorderRadius.circular(15)),
                                    ),
                                    Text(pts, style: TextThemeFile.black9SemiBoldPoppins(context)),
                                    // Text("${pts}pts",
                                    //     style: TextThemeFile.activeText11Poppins(context)),
                                  ],
                                ),
                              ],
                            ),
                            sbw(5),
                          ],
                        ),
                      ),
                        PlayerAvatar(
                          imagePath: playerImageUrl == '' ? ImagePathConstant.networkImage2 :playerImageUrl,
                          country: "IND"),
                    ],
                  ),
                ),
                dividerWithColor(lineUpDivider)
              ],
            ),
          ),
        ),
        if((length >= totalTeamPlayerLength && !isPlayerInTeam) || false||disablePlayer)
          Positioned(
            child: Container(
            height: 50,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            decoration: BoxDecoration(color: white.withOpacity(0.5)),
            ),
          )
      ],
    );
  }
}
