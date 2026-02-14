import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/score_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class CustomMatchDetailsAppBar extends StatelessWidget {
  final String matchStatus;
  final String team1Name;
  final String team2Name;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String team1Runs;
  final String team2Runs;
  final String team1Over;
  final String team2Over;
  final String team1Wicket;
  final String team2Wicket;
  final String tagLine;
  final String? batsmanStrikerName;
  final String? batsmanStrikerRun;
  final String? batsmanStrikerBalls;
  final String? batsmanNonStrikerName;
  final String? batsmanNonStrikerRun;
  final String? batsmanNonStrikerBalls;
  final String? bowlName;
  final String? bowlWkts;
  final String? bowlRuns;
  final String? bowlOvs;
  List<String>? summaryItems;
  final Map<dynamic, List<InningsScoreList>>? team1Scores;
  final Map<dynamic, List<InningsScoreList>>? team2Scores;
  final List<dynamic>? basketBaseBallTeam1Score;
  final List<dynamic>? basketBaseBallTeam2Score;

   CustomMatchDetailsAppBar(
      {super.key,
      required this.matchStatus,
      required this.team1Name,
      required this.team2Name,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.team1Runs,
      required this.team2Runs,
      required this.team1Over,
      required this.team2Over,
      required this.team1Wicket,
      required this.team2Wicket,
      required this.tagLine,
      this.batsmanStrikerName,
      this.batsmanStrikerRun,
      this.batsmanStrikerBalls,
      this.batsmanNonStrikerName,
      this.batsmanNonStrikerRun,
      this.batsmanNonStrikerBalls,
      this.bowlName,
      this.bowlRuns,
      this.bowlWkts,
      this.bowlOvs,
      this.summaryItems,
      required this.team1Scores,
      required this.team2Scores,
       this.basketBaseBallTeam1Score,
       this.basketBaseBallTeam2Score,
      });
  bool isOnStrike = true;
  List<String> summaryItemsList=  [];

  @override
  Widget build(BuildContext context) {
    summaryItemsList =summaryItems ??[];
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      decoration: const BoxDecoration(
        gradient: LinearGradient(
            end: Alignment.centerRight,
            colors: [dashboardGradient1, dashboardGradient2],
            stops: [0.2, 1.0]),
      ),
      child: Column(
        children: [
          Container(margin: const EdgeInsets.only(top: 5),
            child: Row(
          children: [
            Container(
              height: 35,
              width: 35,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                  color: white, borderRadius: BorderRadius.circular(5)),
              child: CachedNetworkImage(
                        imageUrl: team1ImageUrl == ''
                            ? ImagePathConstant.teamDummyImage
                            : team1ImageUrl,
                        errorWidget: (context, url, error) =>
                            Image.network(ImagePathConstant.teamDummyImage))
            ),
            sbw(8),
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(team1Name,
                    style: TextThemeFile.white05Opacity14Poppins(context),
                  ),
                 (initialTab==1 || initialTab==2|| initialTab==3|| initialTab==4)
                      ? Text(team1Runs,style: TextThemeFile
                      .white20MediumPoppins(
                      context),)
                      : team1Runs != ""
                      ? Column(
                    children: team1Scores!.entries
                        .map((entry) {
                      final inningsList = entry.value;
                      return RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text: "${inningsList.first.score.toString()}/${inningsList.first.wickets.toString()}",
                              style: TextThemeFile.white20MediumPoppins(context)
                            ),
                            TextSpan(
                              text: " (${inningsList.first.overs.toString()}) ",
                              style: TextThemeFile.white12Medium(context),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ) : Text(LocalizationService().getString('yetToBat',StringConstant.yetToBat ),
                      style: TextThemeFile.white12Medium(context))
                ],
              ),
            ),
            Expanded(child: Container()),
            Container(
              alignment: Alignment.centerLeft,
              margin: const EdgeInsets.only(),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    team2Name,
                    style: TextThemeFile.white05Opacity14Poppins(context),
                  ),
                  (initialTab==1||initialTab==2||initialTab==3||initialTab==4)
                      ? Text(team2Runs,style: TextThemeFile
                      .white20MediumPoppins(
                      context),)
                      : team2Runs !=""
                      ? Column(
                    children: team2Scores!.entries
                        .map((entry) {
                      final inningsList = entry.value;
                      return  RichText(
                        text: TextSpan(
                          children: [
                            TextSpan(
                              text:
                              "(${inningsList.first.overs.toString()}) ",
                              style: TextThemeFile.white12Medium(context),
                            ),
                            TextSpan(
                              text:
                              "${inningsList.first.score.toString()}/${inningsList.first.wickets.toString()}",
                              style: TextThemeFile.white20MediumPoppins(context),
                            ),
                          ],
                        ),
                      );
                    }).toList(),
                  ) : Text(LocalizationService().getString('yetToBat',StringConstant.yetToBat ),
                      style: TextThemeFile.white12Medium(context))
                ],
              ),
            ),
            sbw(8),
            Container(
              height: 35, width: 35,
              padding: const EdgeInsets.all(2),
              decoration: BoxDecoration(
                  color: white, borderRadius: BorderRadius.circular(5)),
              child: CachedNetworkImage(
                  imageUrl: team2ImageUrl == ''
                      ? ImagePathConstant.teamDummyImage
                      : team2ImageUrl,
                  errorWidget: (context, url, error) =>
                      Image.network(ImagePathConstant.teamDummyImage))
            ),
          ],),),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              matchStatus=="Play Ongoing" || matchStatus=="Live"? Container(
                height: 5, width: 5,
                margin: const EdgeInsets.fromLTRB(0, 0, 6, 0),
                decoration: BoxDecoration(
                  color: liveRed,
                  borderRadius: BorderRadius.circular(15),
                ),
              ):Container(),
              Text(  matchStatus=="Play Ongoing"?"Live":
                matchStatus.toUpperCase(),
                style: TextThemeFile.white14MediumPoppins(context),
              ),
            ],
          ),
          Container(
            margin:const  EdgeInsets.only(top: 5, bottom: 8),
            alignment: Alignment.center,
            child: Text(
              tagLine,
              style:TextThemeFile.white12Poppins(context),
            ),
          ),
          matchStatus=="Play Ongoing" && (initialTab == 0)
              ? Card(
            elevation: 5,
            margin:const EdgeInsets.fromLTRB(0, 0, 0, 0),
            child:  Container(
              decoration:  BoxDecoration(
                border: Border.all(
                  color: activeText.withOpacity(.5),
                  width: .9
                ),
                  gradient: const LinearGradient(
                      end: Alignment.centerRight,
                      colors: [mainColor, secondaryColor],
                      stops: [0.2, 1.0]),
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12))),
              child: Column(
                children: [
                    Container(
                      decoration: BoxDecoration(
                  color:liveScoreMatch.withOpacity(.5) ,
                  borderRadius: const BorderRadius.only(
                      topLeft: Radius.circular(12),
                      topRight: Radius.circular(12))
              ),
                padding: const EdgeInsets.fromLTRB(12, 3, 12, 3),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Expanded(
                    child: Row(
                      children: [
                        isOnStrike ? SvgPicture.asset(
                          ImagePathConstant.batting,
                          height: 20,
                        ) : Container(),
                        sbw(5),
                        Expanded(
                          child: Text(
                            maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                            "${(batsmanStrikerName ?? '').length > 10 ? "${batsmanStrikerName?.substring(0, 10)}..."   : batsmanStrikerName ?? ''}  ${batsmanStrikerRun ?? 0} (${batsmanStrikerBalls ?? 0})",
                            style: TextThemeFile.whiteSemiBold12Poppins(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Container(
                    width: 1, height: 25,
                    color: white.withOpacity(.4),
                    margin: const EdgeInsets.only(top: 4,bottom: 4),
                  ),
                  Expanded(
                    child: Align(alignment: Alignment.center,
                      child: Text(
                        maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                        "${ (batsmanNonStrikerName ?? '').length > 10 ? "${batsmanNonStrikerName?.substring(0, 10)}..."   : batsmanNonStrikerName ?? ''
                            } ${batsmanNonStrikerRun ?? 0} (${batsmanNonStrikerBalls ?? 0})",
                        style: TextThemeFile.white12Medium(context),
                      ),
                    ),
                  ),
                ],
              )
            ),
                    dividerWithColor(activeText.withOpacity(.5)),
                   Padding(
                    padding: const EdgeInsets.all(12.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Text(bowlName ?? '',style: TextThemeFile.whiteSemiBold12Poppins(context)),
                        Text(
                            "${bowlWkts ?? 0}/${bowlRuns ?? 0} (${bowlOvs ?? 0})",
                            style: TextThemeFile.whiteSemiBold12Poppins(context)),
                      ],
                    ),
                  ),
                    SingleChildScrollView(
                      padding: const EdgeInsets.only(left: 10,right: 10),
                      scrollDirection: Axis.horizontal,
                      reverse: true,
                      child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: summaryItemsList.reversed.map((score) {
                        return Padding(
                          padding: const EdgeInsets.symmetric(horizontal: 4.0),
                          child: score.isNotEmpty   ? Container(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            height:25,
                            constraints: const BoxConstraints(
                                minWidth:25
                            ),
                            decoration: BoxDecoration(color: (score == 'W' || score == 'w')
                                ? liveRed :  white.withOpacity(.1),       shape: BoxShape.rectangle, // Use rectangle shape for dynamic width
                              borderRadius: BorderRadius.circular(12.5), ),// Rounded edges),
                            child: Center(child: Text(score, style: TextThemeFile.white12w600Poppins(context),textAlign: TextAlign.center,)),
                          ) : Container(
                            width: 25, height: 25, padding: const EdgeInsets.all(5),
                            decoration: BoxDecoration(borderRadius: BorderRadius.circular(12.5),
                              border: Border.all(color: activeText, width: 1),
                            ),)
                        );
                      }).toList(),),
                    ),
                  sb(5),
                ],
              ),
            ),
          ) : (initialTab==2)
              ? Container(
            margin:const EdgeInsets.only(bottom: 8),
            padding:const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(
              border: Border(top: BorderSide(color: arrowBackground.withOpacity(0.5),width: 1))
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('',style: TextThemeFile.white10Medium(context),),
                        sb(1),
                        Text(team1Name,style: TextThemeFile.white12Medium(context),),
                        sb(3),
                        Text(team2Name,style: TextThemeFile.white12Medium(context),),
                      ],
                    ),
                    SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(basketBaseBallTeam1Score?.length??0, (index){
                          bool isWinner=false;
                          if(basketBaseBallTeam1Score?[index]['score'] > basketBaseBallTeam2Score?[index]['score']){
                            isWinner=true;
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding:const EdgeInsets.only(left: 15,),
                                child: Text('Q${index+1}',textAlign: TextAlign.right,style: TextThemeFile.white05Opacity12MediumPoppins(context),),),
                              Container(
                                padding:const EdgeInsets.only(left: 15),
                                child:Text( "${basketBaseBallTeam1Score?[index]['score']}",textAlign: TextAlign.right,style: isWinner? TextThemeFile.white12MediumPoppins(context):TextThemeFile.white05Opacity12MediumPoppins(context),),),
                              Container(
                                padding:const EdgeInsets.only(left: 15),
                                child:Text( "${basketBaseBallTeam2Score?[index]['score']}",textAlign: TextAlign.right,style: !isWinner ? TextThemeFile.white12MediumPoppins(context):TextThemeFile.white05Opacity12MediumPoppins(context),),),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          )
              : (initialTab==3)
              ? Container(
            margin:const EdgeInsets.only(bottom: 8),
            padding:const EdgeInsets.only(top: 5),
            decoration: BoxDecoration(
                border: Border(top: BorderSide(color: arrowBackground.withOpacity(0.5),width: 1))
            ),
            child: Column(
              children: [
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text('',style: TextThemeFile.white12Medium(context),),
                        sb(1),
                        Text(team1Name,style: TextThemeFile.white12Medium(context),),
                        sb(3),
                        Text(team2Name,style: TextThemeFile.white12Medium(context),),
                      ],
                    ),
                    SingleChildScrollView(
                      padding: EdgeInsets.zero,
                      scrollDirection: Axis.horizontal,
                      child: Row(
                        children: List.generate(basketBaseBallTeam1Score?.length??0, (index){
                          bool isWinner=false;
                          String title="";
                          int listLength=basketBaseBallTeam1Score?.length??0;
                          if(basketBaseBallTeam1Score?[index]['runs'] > basketBaseBallTeam2Score?[index]['runs']){
                            isWinner=true;
                          }
                          if(index+1 == listLength-1){
                            title='H';
                          }
                          else if(  index+1==listLength){
                            title='E';
                          }else{
                            title='${index+1}';
                          }
                          return Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                padding:const EdgeInsets.only(left: 15,right: 0),
                                child: Text(title,textAlign: TextAlign.right,style: TextThemeFile.white05Opacity12MediumPoppins(context),),),
                              Container(
                                padding:const EdgeInsets.only(left: 15,right: 0),
                                child:Text( "${basketBaseBallTeam1Score?[index]['runs']}",textAlign: TextAlign.right,style: isWinner? TextThemeFile.white12Medium(context):TextThemeFile.white05Opacity12MediumPoppins(context),),),
                              Container(
                                padding:const EdgeInsets.only(left: 15,right: 0),
                                child:Text( "${basketBaseBallTeam2Score?[index]['runs']}",textAlign: TextAlign.right,style: !isWinner ? TextThemeFile.white12Medium(context):TextThemeFile.white05Opacity12MediumPoppins(context),),),
                            ],
                          );
                        }),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ):Container()
        ],
      ),
    );
  }
}
