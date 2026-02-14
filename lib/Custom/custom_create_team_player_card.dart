import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:flutter/cupertino.dart';
import 'package:fantasy_app/main.dart';

class CustomCreateTeamPlayerCard extends StatelessWidget {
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
  final int length;
  final String matchId;
  final VoidCallback infoTap;
  final bool disablePlayer;
  final Color playerTypeColor;

  const CustomCreateTeamPlayerCard(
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
      required this.length,
      required this.teamName,
        required this.matchId,
        required this.infoTap,
        required this.disablePlayer, required this.playerTypeColor});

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
    return Column(
      children: [
        Stack(
          children: [
            InkWell(
              overlayColor: WidgetStateProperty.all(blackBg.withOpacity(0.2)),
              onTap: (){
                isPlayerInTeam
                    ? removeFromTeam(playerId)
                    : addToTeam(playerId);
              },
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 8, 16, 8),
                decoration: BoxDecoration(
                    gradient:isPlayerInTeam? LinearGradient(begin: Alignment.topLeft, colors: [
                      isPlayerInTeam ? selectPlayerShadow1 : white,
                      isPlayerInTeam ? selectPlayerShadow2 : white
                    ]):null),
                child: Row(
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                          InkWell(
                          onTap: infoTap,
                            child:const Icon(
                          Icons.info_outline,
                          color: black, size: 22,
                        )),
                        Container(
                          height: 55, width: 55,
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: activeText,width: 1.5)
                          ),
                          child: ClipOval(
                            child: CachedNetworkImage(
                                imageUrl: playerImageUrl == ''
                                    ? ImagePathConstant.networkImage2
                                    : playerImageUrl,fit: BoxFit.fill,
                                placeholder: (context, url) => Image.network(ImagePathConstant.networkImage2),
                                errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                          ),
                        )
                      ],
                    ),
                    Expanded(flex: 2,
                      child: Container(
                        margin: const EdgeInsets.only(left: 8, top: 0, bottom: 0),
                        child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(playerName.length>15?'${playerName.substring(0,10)}..':playerName,
                                style: TextThemeFile.black14SemiBoldPoppinsFixed(context)),
                            sb(4),
                            Row(
                              children: [
                                Container(
                                  height: 8, width: 8,
                                  margin: const EdgeInsets.fromLTRB(4, 0, 4, 0),
                                  decoration: BoxDecoration(color: playerTypeColor,
                                      borderRadius: BorderRadius.circular(15)),
                                ),
                                Container(
                                  width: 1.5, height: 10,
                                  margin: const EdgeInsets.only(right: 4),
                                  decoration: const BoxDecoration(
                                    color: activeText,
                                  ),
                                ),
                                Text(
                                  StringConstant.selBy +
                                      playerSelectedPr + StringConstant.percentage,
                                  style: TextThemeFile.activeText12Poppins(context),
                                ),
                              ],
                            ),
                            Container(
                              margin: const EdgeInsets.only(top: 5),
                              padding: const EdgeInsets.fromLTRB(6, 2, 6, 2),
                              decoration: BoxDecoration(color: blackBg.withOpacity(0.3),borderRadius: BorderRadius.circular(5)),
                              child: Text(teamName,style: TextThemeFile.white10PoppinsRegular(context),),)
                          ],
                        ),
                      ),
                    ),
                    Expanded(flex: 1,
                      child: Text(playerPoint,
                        textAlign: TextAlign.right,
                        style: TextThemeFile.activeText14Poppins(context),
                      ),
                    ),
                    Expanded(
                      flex: 1,
                      child: Container(
                        margin:const  EdgeInsets.only(right: 16),
                        child: Row(mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            Text(playerCredit,textAlign: TextAlign.right,
                                style: TextThemeFile.black14RegularPoppins(context)),
                          ],
                        ),
                      ),
                    ),
                    InkWell(
                      onTap: () {
                        isPlayerInTeam
                            ? removeFromTeam(playerId) : addToTeam(playerId);
                      },
                      child: Container(
                        height: 24, width: 24,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            color: isPlayerInTeam ? lightred : green,
                            borderRadius: BorderRadius.circular(15)),
                        child: Icon(
                          isPlayerInTeam ? CupertinoIcons.minus : CupertinoIcons.add,
                          color: white, size: 20,
                        ),
                      ),
                    )
                  ],
                ),
              ),
            ), 
            if ((length >=  totalTeamPlayerLength && !isPlayerInTeam) || false ||disablePlayer)
              Positioned(
                left: 0,
                right: 0,
                top: 0,bottom: 0,
                child: Container(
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
