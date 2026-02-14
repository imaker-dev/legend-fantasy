import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_image_w_team_name.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomLineupLeftCard extends StatelessWidget {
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

  const CustomLineupLeftCard(
      {super.key,
      required this.playerName,
      required this.playerPoint,
      required this.isPlayerInTeam,
      required this.playerImageUrl,
      required this.addToTeam,
      required this.removeFromTeam,
      required this.teamName,
      required this.playerId,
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
          decoration:BoxDecoration(
             color:isPlayerInTeam ? white : white,
              gradient: LinearGradient(begin: Alignment.topLeft, colors: [
                isPlayerInTeam ? selectPlayerShadow1 : white,
                isPlayerInTeam ? selectPlayerShadow2 : white
              ]),
            border: const Border(right: BorderSide(
              color: lineUpDivider,width: 0.5
            ))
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
                      left: 16, bottom: 6, top: 6, right: 7),
                  child: Row(
                    children: [
                        PlayerAvatar(
                          imagePath: playerImageUrl == '' ? ImagePathConstant.networkImage2 :playerImageUrl,
                          country: ""),
                      Expanded(
                        child: Row(
                          children: [
                            sbw(5),
                            Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                FittedBox(
                                  child: Text(playerName,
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
                                    // Text("$pts${LocalizationService().getString('pts', StringConstant.pts)}",
                                    //     style: TextThemeFile.activeText11Poppins(context)),
                                    Text(pts, style: TextThemeFile.black9SemiBoldPoppins(context)),
                                  ],
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                      InkWell(
                        overlayColor: WidgetStateProperty.all(transparent),
                        onTap: () {
                          isPlayerInTeam ? removeFromTeam(playerId) : addToTeam(playerId);
                        },
                        child:   Icon(isPlayerInTeam ? Icons.remove_circle:Icons.add_circle,
                            color: isPlayerInTeam ? lightred : green, size: 30),
                      ),
                    ],
                  ),
                ),
                dividerWithColor(lineUpDivider)
              ],
            ),
          ),
        ),
        if((length >= totalTeamPlayerLength && !isPlayerInTeam) || false ||disablePlayer)
          Positioned(
            top: 0,bottom: 0,left: 0,right: 0,
            child: Container(
            decoration: BoxDecoration(color: white.withOpacity(0.5))),
          )
      ],
    );
  }
}
