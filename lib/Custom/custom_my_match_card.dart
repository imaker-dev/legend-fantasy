import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_team_card_left.dart';
import 'package:fantasy_app/Custom/custom_team_card_right.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'height_box.dart';

class CustomMyMatchCard extends StatelessWidget {
  final String matchName;
  final String teamCount;
  final String contestCount;
  final String wonAmount;
  final String teamName1;
  final String teamName2;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String matchStatus;
  final String matchApiState;
  final String matchDateTime;
  final Color? topBarColor;
  final EdgeInsetsGeometry margin;
  final Color? bottomGradientColor1;
  final Color? bottomGradientColor2;
  final bool? bottomLineVisible;
  final Color? cardBorderColor;
  final double? cardBorderWidth;
  final VoidCallback onTap;
  final double? cardWidth;
  final String startDate;
  final bool isLineUpExist;
  final String? matchApiStatus;

  const CustomMyMatchCard(
      {super.key,
      required this.matchName,
      required this.teamCount,
      required this.contestCount,
      required this.wonAmount,
      required this.teamName1,
      required this.teamName2,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.matchStatus,
      required this.matchApiState,
      required this.matchDateTime,
      this.topBarColor,
      required this.margin,
      this.bottomGradientColor1,
      this.bottomGradientColor2,
      this.bottomLineVisible,
        this.cardBorderColor,
        this.cardBorderWidth,
        required this.onTap,
        this.cardWidth,required this.startDate,
        required this.isLineUpExist, this.matchApiStatus,
         });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      overlayColor: WidgetStateProperty.all(transparent),
      onTap: onTap,
      child: Container(
        width:cardWidth ?? MediaQuery.of(context).size.width * 0.91,
        margin: margin,
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(width: cardBorderWidth ?? 0,color: cardBorderColor ?? Colors.transparent),
            boxShadow: const <BoxShadow>[
              BoxShadow(color: myMatchCardBg, blurRadius: 2.0,spreadRadius: 0, offset: Offset(0, 5)),
            ]),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                decoration: BoxDecoration(
                    borderRadius:const BorderRadius.only(topRight: Radius.circular(10),topLeft: Radius.circular(10)),
                    border:const Border(bottom: BorderSide(color: textFieldBorderColor,width: 1.1)),
                    color: topBarColor ?? transparent),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Flexible(
                      child: Text(
                        matchName, softWrap: true,
                        overflow: TextOverflow.ellipsis,
                        style: TextThemeFile.activeText12Poppins(context),
                      ),
                    ),
                  ],
                )),
            Container(
              alignment: Alignment.center,
              margin:const EdgeInsets.only(top: 10,bottom: 9),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Expanded(flex: 2,
                    child: CustomTeamCardLeft(
                      teamImageUrl: team1ImageUrl,
                      teamName: teamName1,
                    ),
                  ),
                  Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if(matchStatus == StringConstant.upcoming)...[
                          Column(
                            children: [
                              Container(
                                padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                decoration: BoxDecoration(
                                    color: lightRed,
                                    borderRadius: BorderRadius.circular(5)
                                ),
                                child: Row(mainAxisSize: MainAxisSize.min,
                                  children: [
                                    (calculateTimeUntilMatchStart(int.parse(startDate))=='Complete')?
                                        const Text('Times up'):
                                    CustomTimer(startDate: startDate,
                                        textStyle: TextThemeFile.textRed14Bold(context))
                                  ],
                                ),
                              ),
                              Container(
                                margin: const EdgeInsets.fromLTRB(0, 4, 0, 4),
                                padding: const EdgeInsets.all(4),
                                decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(5)),
                                child: Text(
                                    formatDateStringToToday(matchDateTime),
                                    style: TextThemeFile.textColor10PoppinsRegular(context)
                                ),
                              )
                            ],
                          ),
                        ]
                        else
                          if(matchStatus == StringConstant.live)...[
                            Column(
                              children: [
                                Container(
                                  padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                  decoration: BoxDecoration(color: lightRed,
                                      borderRadius: BorderRadius.circular(5)
                                  ),
                                  child: Row(
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Container(
                                        height: 5, width: 5,
                                        margin: const EdgeInsets.fromLTRB(0, 0, 6, 0),
                                        decoration: const BoxDecoration(
                                            color: liveRed, shape: BoxShape.circle),
                                      ),
                                      Text(
                                         matchStatus,
                                        style:  TextThemeFile.textRed14Bold(context),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ]
                          else
                            if(matchStatus == StringConstant.completed)...[
                              Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5)
                                    ),
                                    child: Row(mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(matchApiState,
                                          style:TextThemeFile.green14BoldPoppins(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                    decoration: BoxDecoration(
                                        color: green.withOpacity(0.1),
                                        borderRadius: BorderRadius.circular(5)),
                                    child: Text(matchDateTime,
                                        style: TextThemeFile.green10Poppins(
                                            context)
                                    ),
                                  )
                                ],
                              ),
                            ]
                        else if(matchApiState==StringConstant.cancelled)...[
                              Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(
                                        8, 4, 8, 4),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(5)
                                    ),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        Text(
                                          matchApiState,
                                          style:TextThemeFile.textRed14Bold(context),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                                    decoration: BoxDecoration(
                                        color: lightRed,
                                        borderRadius: BorderRadius.circular(5)),
                                    child: Text(matchDateTime,
                                        style: TextThemeFile.red10(context)
                                    ),
                                  )
                                ],
                              ),
                            ],
                      ],
                    ),
                  ),
                  Expanded(
                    flex: 2,
                    child: CustomTeamCardRight(
                      teamImageUrl: team2ImageUrl,
                      teamName: teamName2,
                    ),
                  ),
                ],
              ),
            ),
            Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.fromLTRB(16, 5, 16, 6),
                decoration:  BoxDecoration(
                  borderRadius:const  BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10)),
                  gradient: LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.centerRight,
                      colors: [
                          myMatchCardBottomBg1,
                        ((matchStatus==StringConstant.upcoming && isLineUpExist)|| (matchStatus==StringConstant.completed && double.parse(wonAmount) >0))? myMatchCardBottomBg2:myMatchCardBottomBg1
                      ],
                      stops:const [0.7, 1]),
                ),
                child: Row(
                  children: [
                    Text(
                      teamCount + LocalizationService().getString('team', StringConstant.team),
                      style: TextThemeFile.activeText11Poppins(context),
                    ),
                     sbw(16),
                    Text(
                      contestCount + LocalizationService().getString('contest', StringConstant.contest),
                      style:  TextThemeFile.activeText11Poppins(context),
                    ),
                    Expanded(child: Container()),
                     if(matchStatus == StringConstant.completed && double.parse(wonAmount) >0)...[
                       RichText(text: TextSpan(
                           children: [
                             TextSpan(
                                 text:LocalizationService().getString('youWon', StringConstant.youWon),
                                 style: TextThemeFile.green10MediumPoppins(context)
                             ),
                             TextSpan(
                                 text:' ',
                                 style: TextThemeFile.green10MediumPoppins(context)
                             ),
                             TextSpan(
                                 text:StringConstant.rupeesTitle ,
                                 style: TextThemeFile.green10Medium(context)
                             ),
                             TextSpan(
                                 text:wonAmount,
                                 style: TextThemeFile.green10MediumKunnari(context)
                             ),
                           ]
                       ))
                     ]
                    else if(matchStatus==StringConstant.upcoming && isLineUpExist)...[
                       Container(
                         margin:const EdgeInsets.only(left: 10, ),
                         child: SvgPicture.asset(
                           ImagePathConstant.lineUp,
                             colorFilter: const ColorFilter.mode(green, BlendMode.srcIn),
                         ),
                       ),
                       Padding(
                         padding: const EdgeInsets.only(left: 5),
                         child: Text(LocalizationService().getString('lineupsOut', StringConstant.lineupsOut),
                           style: TextThemeFile.green12BoldPoppins(context),
                         ),
                       )
                     ]
                  ],
                )),
          ],
        ),
      ),
    );
  }
}
