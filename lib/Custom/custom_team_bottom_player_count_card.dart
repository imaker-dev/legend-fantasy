import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/main.dart';

class CustomTeamBottomPlayerCountCard extends StatelessWidget {
  final String wkCount;
  final String batCount;
  final String arCount;
  final String bowlCount;
  final double? rightPadding;

  const CustomTeamBottomPlayerCountCard(
      {super.key,
      required this.wkCount,
      required this.batCount,
      required this.arCount,
      required this.bowlCount,
      this.rightPadding});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(top: 16),
      padding: EdgeInsets.only(right: rightPadding ?? 12),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          if(initialTab ==0 || initialTab==1 || initialTab==3)...[
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: (initialTab==0)?StringConstant.wk:(initialTab==1)?StringConstant.gk:(initialTab==3)?StringConstant.ofShortName:'',
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(text: '   ',),
                  TextSpan(text: wkCount, style: TextThemeFile.white14Bold(context))
                ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text:(initialTab==0)? StringConstant.bat:(initialTab==1)?StringConstant.forward:(initialTab==3)?StringConstant.ifShortName:'',
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(text: '   ',),
                  TextSpan(text: batCount, style: TextThemeFile.white14Bold(context))
                ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text:(initialTab==0)?  StringConstant.ar:(initialTab==1)?StringConstant.midfielder:(initialTab==3)?StringConstant.pShortName:'',
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(
                    text: '   ',
                  ),
                  TextSpan(text: arCount, style: TextThemeFile.white14Bold(context))
                ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: (initialTab==0)?StringConstant.bowl:(initialTab==1)?StringConstant.defender:(initialTab==3)?StringConstant.center:'',
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(text: '   ',),
                  TextSpan(text: bowlCount, style: TextThemeFile.white14Bold(context))
                ])),
          ]
          else if(initialTab==2)...[
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: StringConstant.guard,
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(
                    text: '   ',
                  ),
                  TextSpan(text: wkCount, style: TextThemeFile.white14Bold(context))
                ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: StringConstant.center,
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(text: '   ',),
                  TextSpan(text: batCount, style: TextThemeFile.white14Bold(context))
                ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: StringConstant.forwardBasketball,
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(
                    text: '   ',
                  ),
                  TextSpan(text: arCount, style: TextThemeFile.white14Bold(context))
                ])),
          ]
          else if(initialTab==4)...[
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: StringConstant.defender,
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(
                    text: '   ',
                  ),
                  TextSpan(text: wkCount, style: TextThemeFile.white14Bold(context))
                ])),
              RichText(
                  text: TextSpan(children: [
                    TextSpan(
                        text: StringConstant.allRounderSortName,
                        style: TextThemeFile.white05Opacity14Medium(context)),
                    const TextSpan(
                      text: '   ',
                    ),
                    TextSpan(text: arCount, style: TextThemeFile.white14Bold(context))
                  ])),
            RichText(
                text: TextSpan(children: [
                  TextSpan(
                      text: StringConstant.riderSortName,
                      style: TextThemeFile.white05Opacity14Medium(context)),
                  const TextSpan(text: '   ',),
                  TextSpan(text: batCount, style: TextThemeFile.white14Bold(context))
                ])),

          ]
        ],
      ),
    );
  }
}
