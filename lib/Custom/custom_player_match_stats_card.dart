import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_points_tile.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomPlayerMatchStatsCard extends StatefulWidget {
  final LastMatches lastMatches;
  final String playerTeamId;
  const CustomPlayerMatchStatsCard({super.key, required this.lastMatches, required this.playerTeamId});

  @override
  State<CustomPlayerMatchStatsCard> createState() => _CustomPlayerMatchStatsCardState();
}

class _CustomPlayerMatchStatsCardState extends State<CustomPlayerMatchStatsCard> {
  bool isExpand=false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      margin:const EdgeInsets.fromLTRB(0, 0, 0, 20),
      padding:const EdgeInsets.fromLTRB(0, 16, 0, 0),
      decoration: BoxDecoration(
        color: white,
        borderRadius: BorderRadius.circular(5),
        border: Border.all(color: myMatchCardBg,width: 1),
        boxShadow: [
          BoxShadow(
            color: transparent.withOpacity(0.06),
            spreadRadius: 0,
            blurRadius: 6,
            // changes position of shadow
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding:const EdgeInsets.fromLTRB(18, 0, 18, 16),
            child: Column(
              children: [
                Row(
                  children: [
                    Expanded(
                      child: RichText(text: TextSpan(
                          children: [
                            TextSpan(
                                text: '${StringConstant.vs} ',
                                style: TextThemeFile.activeText12NormalPoppins(context)
                            ),
                            TextSpan(
                                text: (widget.playerTeamId == widget.lastMatches.team1?.teamId.toString())
                                    ?widget.lastMatches.team2?.teamSName
                                    :widget.lastMatches.team1?.teamSName,
                                style: TextThemeFile.black12SemiBoldPoppins(context)
                            ),
                          ]
                      )),
                    ),
                    InkWell(onTap: (){
                        setState(() {
                          if (isExpand) {
                            isExpand = false;
                          } else {
                            isExpand = true;
                          }
                      });
                    },child: Icon(isExpand?Icons.expand_less:Icons.expand_more))
                  ],
                ),
                Container(
                  margin:const EdgeInsets.only(top: 5,bottom: 14),
                  child: Row(
                    children: [
                      Expanded(flex:1,child: Text(formatDateToIST(int.parse(widget.lastMatches.startDate??'0'),format: 'dd MMM yyyy'),style: TextThemeFile.activeText12NormalPoppins(context),)),
                      Container(
                        width: 1,
                        height: 14,
                        decoration:const BoxDecoration(
                            color: activeText
                        ),
                      ),
                      Expanded(
                          flex:2,
                          child: Container(
                            margin:const EdgeInsets.only(left: 10),
                            alignment:Alignment.centerRight,
                            child: Text(widget.lastMatches.status??'',style: TextThemeFile.activeText12NormalPoppins(context),),
                          ))
                    ],
                  ),
                ),
                dividerWithColor(playerDivider),
                Container(
                  margin:const EdgeInsets.only(top: 14,bottom: 7),
                  child: Row(
                    children: [
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('selectedBy', StringConstant.selectedBy),style: TextThemeFile.activeText05Normal12Poppins(context),),
                          Text(widget.lastMatches.selectionPercentage.toString(),style: TextThemeFile.black16SemiBold(context),)
                        ],
                      ),
                      Expanded(child: Align(
                        alignment: Alignment.center,
                        child:Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(LocalizationService().getString('pts', StringConstant.points),style: TextThemeFile.activeText05Normal12Poppins(context),),
                            Text(widget.lastMatches.points.toString(),style: TextThemeFile.black16SemiBold(context),)
                          ],
                        ) ,
                      )),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('credits', StringConstant.credits),style: TextThemeFile.activeText05Normal12Poppins(context),),
                          Text('-',style: TextThemeFile.black16SemiBold(context),)
                        ],
                      )
                    ],
                  ),
                ),
                if(initialTab==0)...[
                  dividerWithColor(playerDivider),
                  Container(
                    margin:const EdgeInsets.only(top: 7,bottom: 13),
                    child: Row(
                      children: [
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text( LocalizationService().getString('battingPts',StringConstant.battingPts),style: TextThemeFile.activeText05Normal12Poppins(context),),
                            Text(widget.lastMatches.battingPoints.toString(),style: TextThemeFile.black16SemiBold(context),)
                          ],
                        ),
                        Expanded(child: Align(
                          alignment: Alignment.center,
                          child:Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text( LocalizationService().getString('bowlingPts',StringConstant.bowlingPts),style: TextThemeFile.activeText05Normal12Poppins(context),),
                              Text(widget.lastMatches.bowlingPoints.toString(),style: TextThemeFile.black16SemiBold(context),)
                            ],
                          ) ,
                        )),
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(LocalizationService().getString('otherPts',StringConstant.otherPts),style: TextThemeFile.activeText05Normal12Poppins(context),),
                            Text(widget.lastMatches.otherPoints.toString(),style: TextThemeFile.black16SemiBold(context),)
                          ],
                        )
                      ],
                    ),
                  ),
                ]
              ],
            ),
          ),
          if(isExpand)...[
            Container(
            width: deviceWidth(context),
            padding:const EdgeInsets.fromLTRB(11, 11, 0, 11),
            decoration:const BoxDecoration(
              color:pointBackupBg
            ),
            child: Text(LocalizationService().getString('pointsBreakUp',StringConstant.pointsBreakUp),style: TextThemeFile.black14MediumPoppins(context),),
          ),
            Container(
              padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
              decoration: const BoxDecoration(
                  border: Border(
                top: BorderSide(color: playerDivider, width: 1),
                bottom: BorderSide(color: playerDivider, width: 1.5),
              )),
              child: Row(
                children: [
                  Expanded(
                      child: Text( LocalizationService().getString('event', StringConstant.event),
                    style: TextThemeFile.lightActiveText05semiBold12Poppins(
                        context),
                  )),
                  Expanded(
                      child: Text(
                        LocalizationService().getString('pts', StringConstant.points),
                    textAlign: TextAlign.center,
                    style: TextThemeFile.lightActiveText05semiBold12Poppins(
                        context),
                  )),
                  Expanded(
                      child: Text(
                        LocalizationService().getString('actual', StringConstant.actual),
                    textAlign: TextAlign.right,
                    style: TextThemeFile.lightActiveText05semiBold12Poppins(
                        context),
                  ))
                ],
              ),
            ),
            if(initialTab==0)...[
              CustomPointsTile(
                  title:LocalizationService().getString('announcedSub',StringConstant.announcedSub),
                  points: widget.lastMatches.announced.toString(),
                  actual:LocalizationService().getString('announced',StringConstant.announced)),
              CustomPointsTile(
                  title:LocalizationService().getString('runs',StringConstant.runs),
                  points:
                  widget.lastMatches.calculatePoints?.runs.toString() ?? '',
                  actual: widget.lastMatches.runs.toString()),
              CustomPointsTile(
                  title: "4's",
                  points:
                  widget.lastMatches.calculatePoints?.fours.toString() ?? '',
                  actual: widget.lastMatches.fours.toString()),
              CustomPointsTile(
                  title: "6's",
                  points:
                  widget.lastMatches.calculatePoints?.sixes.toString() ?? '',
                  actual: widget.lastMatches.sixes.toString()),
              CustomPointsTile(
                  title: 'S/R',
                  points:
                  widget.lastMatches.calculatePoints?.strikeRate.toString() ??
                      '',
                  actual: widget.lastMatches.strikeRate.toString()),
              CustomPointsTile(
                  title:LocalizationService().getString('ballFaced',StringConstant.ballFaced),
                  points: 'NA',
                  actual: widget.lastMatches.ballsFaced.toString()),
              CustomPointsTile(
                  title: '25/50/75/100',
                  points: widget.lastMatches.calculatePoints?.thirtyFiftyHundred
                      .toString() ??
                      '',
                  actual:(widget.lastMatches.thirtyFiftyHundred ?? 0) > 0? "${widget.lastMatches
                      .thirtyFiftyHundred.toString()}+" : '0'),
              CustomPointsTile(
                  title:LocalizationService().getString('duck',StringConstant.duck),
                  points:
                  widget.lastMatches.calculatePoints?.ducks.toString() ?? '',
                  actual: widget.lastMatches.ducks.toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('overBowled',StringConstant.overBowled),
                  points:
                  widget.lastMatches.calculatePoints?.overs.toString() ?? '',
                  actual: widget.lastMatches.overs.toString()),
              CustomPointsTile(
                  title:LocalizationService().getString('wicket',StringConstant.wicket),
                  points:
                  widget.lastMatches.calculatePoints?.wickets.toString() ??
                      '',
                  actual: widget.lastMatches.wickets.toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('lbwBowled',StringConstant.lbwBowled),
                  points:
                  widget.lastMatches.calculatePoints?.lbwBonus.toString() ??
                      '',
                  actual: widget.lastMatches.lbwBonus.toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('wicketBonus',StringConstant.wicketBonus),
                  points: widget.lastMatches.calculatePoints?.multipleWicketBonus
                      .toString() ??
                      '',
                  actual: widget.lastMatches.multipleWicketBonus.toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('maidenOver',StringConstant.maidenOver) ,
                  points:
                  widget.lastMatches.calculatePoints?.maidens.toString() ?? '',
                  actual: widget.lastMatches.maidens.toString()),
               CustomPointsTile(title: 'E/R', points: widget.lastMatches.calculatePoints?.economy.toString() ?? '', actual: widget.lastMatches.economy.toString()?? '-'),
                CustomPointsTile(
                    title:LocalizationService().getString('catchText',StringConstant.catchText),
                    points:  widget.lastMatches.calculatePoints?.catchh.toString() ?? '',
                    actual:  widget.lastMatches.catchh.toString()),
               // CustomPointsTile(
               //    title: LocalizationService().getString('catchBonus',StringConstant.catchBonus), points: '0', actual: 'No'),
              CustomPointsTile(
                    title:LocalizationService().getString('runOutStumping',StringConstant.runOutStumping),
                    points:  widget.lastMatches.calculatePoints?.stumping.toString() ?? '',
                    actual:  widget.lastMatches.stumping.toString()),
              CustomPointsTile(
                    title:LocalizationService().getString('runOut',StringConstant.runOut),
                    points:  widget.lastMatches.calculatePoints?.thrower.toString() ?? '',
                    actual:  widget.lastMatches.thrower.toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('total',StringConstant.total),
                  titleStyle: TextThemeFile.black12Medium(context),
                  pointsStyle: TextThemeFile.black12Medium(context),
                  actualStyle: TextThemeFile.black12Medium(context),
                  points: widget.lastMatches.points.toString(),
                  actual: ''),
            ]
            else if(initialTab==1)...[
              CustomPointsTile(
                  title: LocalizationService().getString('goal',StringConstant.goal),
                  points: widget.lastMatches.calculatePoints?.goalscored
                      .toString()??'0',
                  actual: widget.lastMatches.goalscored
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('assists',StringConstant.assists),
                  points: widget.lastMatches.calculatePoints?.assist
                      .toString()??'0',
                  actual: widget.lastMatches.assist
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('shortsTarget',StringConstant.shortsTarget),
                  points: widget.lastMatches.calculatePoints?.shotsontarget
                      .toString()??'0',
                  actual: widget.lastMatches.shotsontarget
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('chancesCreated',StringConstant.chancesCreated),
                  points: widget.lastMatches.calculatePoints?.chancecreated
                      .toString()??'0',
                  actual: widget.lastMatches.chancecreated
                      .toString()),
              CustomPointsTile(
                  title:LocalizationService().getString('passesCompleted',StringConstant.passesCompleted),
                  points: widget.lastMatches.calculatePoints?.passes
                      .toString() ??
                      '0',
                  actual:widget.lastMatches.passes
                      .toString()),
               CustomPointsTile(
                  title: LocalizationService().getString('tackleWon',StringConstant.tackleWon),
                  points:
                  '0',
                  actual:
                  '0'),
              CustomPointsTile(
                  title: LocalizationService().getString('interceptionWon',StringConstant.interceptionWon),
                  points: widget.lastMatches.calculatePoints?.interceptionwon
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.interceptionwon
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('penaltiesMissed',StringConstant.penaltiesMissed),
                  points: widget.lastMatches.calculatePoints?.penaltymissed
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.penaltymissed
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('cleanSheet',StringConstant.cleanSheet),
                  points: widget.lastMatches.calculatePoints?.cleansheet
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.cleansheet
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('yellowCard',StringConstant.yellowCard),
                  points: widget.lastMatches.calculatePoints?.yellowcard
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.yellowcard
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('redCard',StringConstant.redCard),
                  points: widget.lastMatches.calculatePoints?.redcard
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.redcard
                      .toString()),
              CustomPointsTile(
                  title:LocalizationService().getString('ownGoals',StringConstant.ownGoals),
                  points: widget.lastMatches.calculatePoints?.owngoal
                      .toString() ??
                      '0',
                  actual: widget.lastMatches.owngoal
                      .toString()),
              CustomPointsTile(
                  title: LocalizationService().getString('total',StringConstant.total),
                  titleStyle: TextThemeFile.black12Medium(context),
                  pointsStyle: TextThemeFile.black12Medium(context),
                  actualStyle: TextThemeFile.black12Medium(context),
                  points: widget.lastMatches.points.toString(),
                  actual:  ''),
            ]
            else if(initialTab==2)...[
                CustomPointsTile(
                    title: LocalizationService().getString('pts',StringConstant.points),
                    points: widget.lastMatches.calculatePoints?.point
                        .toString() ??
                        '0',
                    actual: widget.lastMatches.point
                        .toString() ),CustomPointsTile(
                    title: LocalizationService().getString('rebounds',StringConstant.rebounds),
                    points: widget.lastMatches.calculatePoints?.rebounds
                        .toString() ??
                        '0',
                    actual: widget.lastMatches.rebounds
                        .toString()),
                CustomPointsTile(
                    title: LocalizationService().getString('assists',StringConstant.assists),
                    points: widget.lastMatches.calculatePoints?.assists
                        .toString() ??
                        '0',
                    actual: widget.lastMatches.assists
                        .toString()),
                CustomPointsTile(
                    title:LocalizationService().getString('fieldGoals',StringConstant.fieldGoals),
                    points: widget.lastMatches.calculatePoints?.fieldGoals
                        .toString() ??
                        '0',
                    actual: widget.lastMatches.fieldGoals
                        .toString()),
                CustomPointsTile(
                    title: LocalizationService().getString('threePointsGoals',StringConstant.threePointsGoals),
                    points:widget.lastMatches.calculatePoints?.threepointGoals
                        .toString() ??
                        '0',
                    actual:widget.lastMatches.threepointGoals
                        .toString()),
                CustomPointsTile(
                    title: LocalizationService().getString('freeThrowGoals',StringConstant.freeThrowGoals),
                    points:widget.lastMatches.calculatePoints?.freethrowsGoals
                        .toString() ??
                        '0',
                    actual:widget.lastMatches.freethrowsGoals
                        .toString()),
                CustomPointsTile(
                    title:LocalizationService().getString('total',StringConstant.total),
                    titleStyle: TextThemeFile.black12Medium(context),
                    pointsStyle: TextThemeFile.black12Medium(context),
                    actualStyle: TextThemeFile.black12Medium(context),
                    points:widget.lastMatches.points
                        .toString(),
                    actual:  ''),

              ]
            else if(initialTab==3)...[
                  CustomPointsTile(
                      title: LocalizationService().getString('single',StringConstant.single),
                      points: widget.lastMatches.calculatePoints?.single
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.single
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('double',StringConstant.double),
                      points: widget.lastMatches.calculatePoints?.double
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.double
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('tripal',StringConstant.tripal),
                      points: widget.lastMatches.calculatePoints?.triple
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.triple
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('homeRun',StringConstant.homeRun),
                      points:widget.lastMatches.calculatePoints?.battingHomeRuns
                          .toString() ??
                          '0',
                      actual:widget.lastMatches.battingHomeRuns
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('runsBatted',StringConstant.runsBatted),
                      points:widget.lastMatches.calculatePoints?.battingRbi
                          .toString() ??
                          '0',
                      actual:widget.lastMatches.battingRbi
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('baseOnBallHitter',StringConstant.baseOnBallHitter),
                      points: widget.lastMatches.calculatePoints?.battingBaseOnBalls
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingBaseOnBalls
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('stolenBase',StringConstant.stolenBase),
                      points: widget.lastMatches.calculatePoints?.battingStolenBases
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingStolenBases
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('inningPitched',StringConstant.inningPitched),
                      points: widget.lastMatches.calculatePoints?.battingHitByPitch
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingHitByPitch
                          .toString()),
                  CustomPointsTile(
                      title:LocalizationService().getString('strikeOut',StringConstant.strikeOut),
                      points: widget.lastMatches.calculatePoints?.battingStrikeOuts
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingStrikeOuts
                          .toString()),
                  /*CustomPointsTile(
                                        title: 'Earned Run',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.redcard
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.redcard
                                            .toString() ??
                                            '0'),
                                    CustomPointsTile(
                                        title: 'Hit Allowed',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.owngoal
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.owngoal
                                            .toString() ??
                                            '0'),
                                    CustomPointsTile(
                                        title: 'Base On Balls Pitcher',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.owngoal
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.owngoal
                                            .toString() ??
                                            '0'),*/
                  CustomPointsTile(
                      title: LocalizationService().getString('total',StringConstant.total),
                      titleStyle: TextThemeFile.black12Medium(context),
                      pointsStyle: TextThemeFile.black12Medium(context),
                      actualStyle: TextThemeFile.black12Medium(context),
                      points: widget.lastMatches.points
                          .toString(),
                      actual:  ''),

                ]
            else if(initialTab==4)...[
                  CustomPointsTile(
                      title:LocalizationService().getString('starting7',StringConstant.starting7),
                      points: widget.lastMatches.calculatePoints?.starting7
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.starting7
                          .toString()),
                  /*CustomPointsTile(
                      title: 'Substitute',
                      points: widget.lastMatches.calculatePoints?.double
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.double
                          .toString()),*/
                  CustomPointsTile(
                      title: LocalizationService().getString('raidTouch',StringConstant.raidTouch),
                      points: widget.lastMatches.calculatePoints?.successfullRaidTouch
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.successfullRaidTouch
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('raidBonus',StringConstant.raidBonus),
                      points:widget.lastMatches.calculatePoints?.raidBonus
                          .toString() ??
                          '0',
                      actual:widget.lastMatches.raidBonus
                          .toString()),
                  CustomPointsTile(
                      title: LocalizationService().getString('successTackle',StringConstant.successTackle),
                      points:widget.lastMatches.calculatePoints?.successfullTackle
                          .toString() ??
                          '0',
                      actual:widget.lastMatches.successfullTackle
                          .toString()),
                  CustomPointsTile(
                      title:LocalizationService().getString('superTackle',StringConstant.superTackle),
                      points: widget.lastMatches.calculatePoints?.superTackle
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.superTackle
                          .toString()),
                  /*CustomPointsTile(
                      title: 'Pushing All Out',
                      points: widget.lastMatches.calculatePoints?.battingStolenBases
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingStolenBases
                          .toString()),
                  CustomPointsTile(
                      title: 'Getting All Out',
                      points: widget.lastMatches.calculatePoints?.battingHitByPitch
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.battingHitByPitch
                          .toString()),*/
                  CustomPointsTile(
                      title: LocalizationService().getString('unSuccessRaid',StringConstant.unSuccessRaid),
                      points:((widget.lastMatches.calculatePoints?.unsuccessfulRaid.toString() ?? '0') != '0') ? "-${widget.lastMatches.calculatePoints?.unsuccessfulRaid.toString() ?? '0'}":'0',
                      actual: widget.lastMatches.unsuccessfulRaid
                          .toString()),
                    CustomPointsTile(
                      title: LocalizationService().getString('greenCard',StringConstant.greenCard),
                      points: widget.lastMatches.calculatePoints?.greenCard
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.greenCard
                          .toString()),
                    CustomPointsTile(
                      title:LocalizationService().getString('yellowCard',StringConstant.yellowCard),
                      points: widget.lastMatches.calculatePoints?.yellowCard
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.yellowCard
                          .toString()),
                    CustomPointsTile(
                      title: LocalizationService().getString('redCard',StringConstant.redCard),
                      points: widget.lastMatches.calculatePoints?.redCard
                          .toString() ??
                          '0',
                      actual: widget.lastMatches.redCard
                          .toString()),
                    CustomPointsTile(
                        title: LocalizationService().getString('superRaid',StringConstant.superRaid),
                        points: widget.lastMatches.calculatePoints?.superRaid
                            .toString() ??
                            '0',
                        actual: widget.lastMatches.superRaid
                            .toString()),
                    CustomPointsTile(
                        title: LocalizationService().getString('unSuccessTackle',StringConstant.unSuccessTackle),
                        points: ((widget.lastMatches.calculatePoints?.unsuccessfullTackle.toString() ?? '0') != '0')
                            ? "-${widget.lastMatches.calculatePoints?.unsuccessfullTackle.toString() ?? '0'}":'0',
                        actual: widget.lastMatches.unsuccessfullTackle
                            .toString()),
                    /*CustomPointsTile(
                        title: 'Super 10',
                        points: widget.lastMatches.calculatePoints?.battingStrikeOuts
                            .toString() ??
                            '0',
                        actual: widget.lastMatches.battingStrikeOuts
                            .toString()),
                    CustomPointsTile(
                        title: 'Hive Five',
                        points: widget.lastMatches.calculatePoints?.battingStrikeOuts
                            .toString() ??
                            '0',
                        actual: widget.lastMatches.battingStrikeOuts
                            .toString()),*/
                  CustomPointsTile(
                      title:LocalizationService().getString('total',StringConstant.total),
                      titleStyle: TextThemeFile.black12Medium(context),
                      pointsStyle: TextThemeFile.black12Medium(context),
                      actualStyle: TextThemeFile.black12Medium(context),
                      points: widget.lastMatches.points
                          .toString(),
                      actual:  ''),

                ]
          ]
        ],
      ),
    );
  }
}
