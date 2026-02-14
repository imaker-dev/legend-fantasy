import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_team_card_left.dart';
import 'package:fantasy_app/Custom/custom_team_card_right.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/main.dart';

class CustomUpcomingMatchCard extends StatelessWidget {
  final String matchName;
  final String teamName1;
  final String teamName2;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String matchTime;
  final String megaPrice;
  final VoidCallback onTap;
  final bool isLineUpExist;
  final String? startDate;
  final Color color;
  final void Function()? onTapNotification;


  const CustomUpcomingMatchCard(
      {super.key,
      required this.matchName,
      required this.teamName1,
      required this.teamName2,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.matchTime,
      this.onTapNotification,
      required this.megaPrice,
      required this.onTap,
      required this.isLineUpExist,
      required  this.color,
      this.startDate});

  @override
  Widget build(BuildContext context) {
    return InkWell(onTap: onTap,
      overlayColor: WidgetStateProperty.all(transparent),
      child: Container(
        width: MediaQuery.of(context).size.width,
        margin: const EdgeInsets.fromLTRB(0, 0, 0, 15),
        decoration: BoxDecoration(
            color: white, borderRadius: BorderRadius.circular(10),
            boxShadow: <BoxShadow>[
              BoxShadow(color: transparent.withOpacity(0.15), blurRadius: 6.0, offset: const Offset(0, 2)),
            ]),
        child: Column(
          children: [
            Container(
                alignment: Alignment.topLeft,
                padding: const EdgeInsets.fromLTRB(16, 4, 16, 4),
                decoration: const BoxDecoration(
                  borderRadius: BorderRadius.only(
                      topRight: Radius.circular(10),
                      topLeft: Radius.circular(10)),
                  gradient: LinearGradient(
                      begin: Alignment.centerRight, end: Alignment.topLeft,
                      colors: [white, myMatchCardBottomBg5], stops: [0.7, 1]),
                ),
                child: Row(
                  children: [
                    Expanded(child: Text(matchName, style: TextThemeFile.black12Poppins(context),),),
                    initialTab==2?Container():  Container(
                      margin: const EdgeInsets.only(left: 10,),
                      child: SvgPicture.asset(
                        ImagePathConstant.lineUp,
                        colorFilter: ColorFilter.mode(isLineUpExist ? green : activeText, BlendMode.srcIn),
                      ),
                    ),
                    isLineUpExist
                        ? Padding(
                            padding: const EdgeInsets.only(left: 5),
                            child: Text(StringConstant.lineupsOut,
                              style: TextThemeFile.green12BoldPoppins(context),
                            ),
                          ) : Container()
                  ],
                )),
            Row(
              children: [
                Expanded(flex: 2,
                  child: CustomTeamCardLeft(
                    teamImageUrl: team1ImageUrl,
                    teamName: teamName1,
                  ),
                ),
                Container(
                  margin: const EdgeInsets.only(top: 14, bottom: 14),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      CustomTimer(startDate: startDate ?? '0',
                          textStyle: TextThemeFile.textRed14Bold(context)),
                      Container(
                        margin: const EdgeInsets.fromLTRB(0, 4, 0, 0),
                        child: Text(matchTime,
                          style: TextThemeFile.matchTimeMediumPoppins(context),
                        ),
                      )
                    ],
                  ),
                ),
                Expanded(flex: 2,
                  child: CustomTeamCardRight(
                    teamImageUrl: team2ImageUrl,
                    teamName: teamName2,
                  ),
                ),
              ],
            ),
            Container(height: 1.1,    color: textFieldBorderColor,
              margin: const EdgeInsets.only(bottom: 5),
              width: MediaQuery.of(context).size.width,
            ),
            Container(
              height: 1, margin: const EdgeInsets.only(top: 2),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.centerRight, end: Alignment.topLeft,
                    colors: [white, myMatchCardBottomBg4], stops: [0.7, 1]),
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              alignment: Alignment.centerLeft,
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.centerRight, end: Alignment.topLeft,
                    colors: [white, myMatchCardBottomBg3], stops: [0.7, 1]),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  RichText(text: TextSpan(children: [
                    TextSpan(
                        text: 'MEGA', style: TextThemeFile.red12SemiBoldPoppins(context)),
                    TextSpan(
                        text: ' ', style: TextThemeFile.red12SemiBoldPoppins(context)),
                    TextSpan(
                        text: StringConstant.rupeesTitle, style: TextThemeFile.red12SemiBold(context)),
                    TextSpan(
                        text: megaPrice, style: TextThemeFile.red12SemiBoldKunnari(context)),
                  ])),
                 initialTab==2?Container(): InkWell(
                    onTap:onTapNotification,
                    child: SvgPicture.asset(
                      ImagePathConstant.notificationTimerImage,
                      colorFilter: ColorFilter.mode(color, BlendMode.srcIn),
                    ),
                  )
                ],
              ),
            ),
            Container(
              height: 1,
              margin: const EdgeInsets.only(bottom: 6),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                    begin: Alignment.centerRight, end: Alignment.topLeft,
                    colors: [white, myMatchCardBottomBg4], stops: [0.7, 1]),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
