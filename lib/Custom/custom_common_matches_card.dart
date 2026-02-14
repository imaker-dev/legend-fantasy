import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/main.dart';

class CustomCommonMatchesCard extends StatelessWidget {
  final String team1Name;
  final String team2Name;
  final String team2ImageUrl;
  final String team1ImageUrl;
  final dynamic sportName;
  final String winningTagLine;
  final String date;
  final String createdTeamCount;
  final String highestPoint;
  final String highestPointCompare;
  final String? highestPointTeamName;
  final String? highestPointTeamNameCompare;
  final String createdTeamCountCompare;
  final String? userWinnerName;
  final String? dreamTeamPoints;
  final String? matchId;
  final String? compareId;
  final TeamData? teamData;
  final UpcomingMatchData? upcomingMatchData;
  final int cardType;

  const CustomCommonMatchesCard(
      {super.key,
        required this.team1Name,
        required this.team2Name,
        required this.team2ImageUrl,
        required this.team1ImageUrl,
        required this.sportName,
        required this.winningTagLine,
        required this.date,
        required this.createdTeamCount,
        required this.highestPoint,
        required this.highestPointCompare,
         this.highestPointTeamName,
         this.highestPointTeamNameCompare,
        required this.createdTeamCountCompare,
        required this.matchId,
        required this.compareId,
        this.teamData,
        this.userWinnerName,
        this.upcomingMatchData, required this.dreamTeamPoints, required this.cardType});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap:(){
        if(highestPointTeamName !=null || highestPointTeamNameCompare !=null ){
          callNextScreen(context, AppRoute.compareTeam,argument: {
            'matchId':matchId,'compareId':compareId ,'userTeamName':highestPointTeamName,'compareTeamName' : highestPointTeamNameCompare,'sportName':sportName
          });
        }
      },
      child: Container(
        margin:const EdgeInsets.only(right: 16),
        width:cardType==1? deviceWidth(context) * 0.9:deviceWidth(context) ,
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 0),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: arrowBackground, width: 1)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                mainAxisSize: MainAxisSize.max,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [

                      SizedBox(
                          height: 25,
                          width: 25,
                          child: CachedNetworkImage(
                              imageUrl: team1ImageUrl == ''
                                  ? ImagePathConstant.teamDummyImage
                                  : team1ImageUrl,
                              placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                      ),
                      sbw(8),
                      Text(
                        team1Name,
                        style: TextThemeFile.black14BoldPoppins(context),
                      ),
                      sbw(8),
                      Text(
                       StringConstant.vs,
                        style: TextThemeFile.activeText14BoldPoppins(context),
                      ),
                      sbw(8),
                      SizedBox(
                          height: 25,
                          width: 25,
                          child: CachedNetworkImage(
                              imageUrl: team2ImageUrl == ''
                                  ? ImagePathConstant.teamDummyImage
                                  : team2ImageUrl,
                              placeholder: (context,url) => Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                        /*Image.network(team2ImageUrl == ''?ImagePathConstant.teamDummyImage:team2ImageUrl)*/
                      ),
                      sbw(8),
                      Text(
                        team2Name,
                        style: TextThemeFile.black14BoldPoppins(context),
                      ),
                    ],
                  ),
                  Container(
                    padding:const EdgeInsets.fromLTRB(8, 4, 8, 4),
                    decoration: BoxDecoration(
                        color: sportBgColor,
                        borderRadius: BorderRadius.circular(40)
                    ),
                    child: Text(sportName==2?'FootBall':sportName==3? 'Basketball' :sportName==4? 'Baseball' :'Cricket',style: TextThemeFile.activeText12Poppins(context),),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Container(
                      margin:const EdgeInsets.only(top: 8),
                      child: Text(winningTagLine,style: TextThemeFile.activeText12Poppins(context),),
                    ),
                  ),
                  Container(
                    margin:const EdgeInsets.only(top: 8),
                    child: Text(date,style: TextThemeFile.activeText12Poppins(context),),
                  )
                ],
              ),
            ),
            Container(
              margin:const EdgeInsets.only(top: 4),
              padding:const EdgeInsets.only(left: 16,right: 16,top: 8,bottom: 6),
              decoration: const BoxDecoration(
                  color: fieldBoxBg,
                  borderRadius: BorderRadius.only( bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8)),
              ),
              child: Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(child: Text(userWinnerName ??"",softWrap: true,overflow: TextOverflow.ellipsis,style: TextThemeFile.black12Poppins(context),)),
                      Expanded(child: Text(userName ??"",textAlign: TextAlign.right,softWrap: true,overflow: TextOverflow.ellipsis,style: TextThemeFile.black12Poppins(context),))
                    ],
                  ),
                  highestPoint != 'null'?sb(4):Container(),
                  highestPointCompare=='0'?Container():     Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      RichText(text: TextSpan(
                          children: [
                            TextSpan(
                              style: TextThemeFile.black16BoldPoppins(context),
                              text: highestPointCompare == 'null'?'': highestPointCompare,
                            ),const TextSpan(
                              text: ' ',
                            ),
                            if(highestPointTeamNameCompare !=null )TextSpan(
                              text: '($highestPointTeamNameCompare)',
                              style: TextThemeFile.black10PoppinsRegular(context),
                            ) ,
                          ]
                      )),
                      highestPointCompare == 'null'?Container(): Text(LocalizationService().getString('highestPoints',StringConstant.highestPoint),style: TextThemeFile.matchTimeMediumPoppins(context),),
                      RichText(text: TextSpan(
                          children: [
                            TextSpan(
                              style: TextThemeFile.black16BoldPoppins(context),
                              text: highestPoint == 'null'?'': highestPoint,
                            ),const TextSpan(
                              text: ' ',
                            ),
                            if(highestPointTeamName !=null )TextSpan(
                              text: '($highestPointTeamName)',
                              style: TextThemeFile.black10PoppinsRegular(context),
                            ) ,
                          ]
                      )),
                    ],
                  ),
                  highestPoint != 'null'?sb(6):Container(),
                  highestPoint != 'null'?divider():Container(),
                  highestPoint != 'null'?sb(6):Container(),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(createdTeamCountCompare,style: TextThemeFile.black16BoldPoppins(context),),
                      Text(LocalizationService().getString('teamCreated',StringConstant.teamCreated),style: TextThemeFile.matchTimeMediumPoppins(context),),
                      Text(createdTeamCount,style: TextThemeFile.black16BoldPoppins(context),)
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}