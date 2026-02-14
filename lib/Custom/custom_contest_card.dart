import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomContestCard extends StatelessWidget {
  final String? contestEntryAmount;
  final String contestTotalAmount;
  final String contestEntryUserAmount;
  final int totalSpots;
  final int sportsLeft;
  final VoidCallback onTap;
  final VoidCallback joinTap;
  final String winningPercentage;
  final String upToCount;
  final String winningPrice;
  final String? contestName;
  final bool joinVisible;
  final bool isFlexible;
  final bool? newUser;
  final dynamic discountedEntryFee;

  const CustomContestCard(
      {super.key,
       this.contestEntryAmount,
      required this.contestTotalAmount,
      required this.contestEntryUserAmount,
      required this.totalSpots,
      required this.sportsLeft,
      required this.onTap,
      required this.winningPercentage,
      required this.upToCount,
      required this.winningPrice,
       this.contestName,
        required this.joinTap,
        required this.joinVisible, required this.isFlexible,this.newUser,this.discountedEntryFee});

  @override
  Widget build(BuildContext context) {
    double progress = 1 - ((totalSpots-sportsLeft) / totalSpots);

    return InkWell(
      onTap: onTap,
      overlayColor: WidgetStateColor.transparent,
      child: Container(
        margin: const EdgeInsets.only(left: 16, right: 16, bottom: 16),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: arrowBackground,width: 1),
            boxShadow: const <BoxShadow>[
              BoxShadow(
                  color: myMatchCardBg,
                  blurRadius: 2.0,
                  spreadRadius: 0,
                  offset: Offset(0, 5)),
            ]),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Row(
                children: [
                  Flexible(
                    child: Text(
                      contestName ??"",
                      style: TextThemeFile.activeText12Poppins(context),
                    ),
                  ),
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              margin: const EdgeInsets.only(bottom: 10),
              child: Row(
                children: [
                  Expanded(
                      child:
                      (contestTotalAmount == '0')?Text(LocalizationService().getString('practiceContest',StringConstant.practiceContest),style:TextThemeFile.blackBold20Kunnari(context) ,):RichText(
                          text: TextSpan(children: [
                    TextSpan(
                        text: StringConstant.rupeesTitle.trim(),
                        style: TextThemeFile.black24Bold(context)),
                    TextSpan(
                        text: contestTotalAmount,
                        style: TextThemeFile.black24BoldKunnari(context)),
                  ]))),
                  (joinVisible && progress < 1)?
                  CustomButton(
                    title: '',
                    titleWidget:
                    (contestEntryUserAmount == '0')? Text(  LocalizationService().getString('join',StringConstant.join).toUpperCase()
                      ,style: TextThemeFile.white14BoldKunnari(context),):
                    newUser==true? RichText(
                        text: TextSpan(children: [
                      TextSpan(
                          text: StringConstant.rupeesTitle,
                          style: TextThemeFile.white14BoldLineThrough(context)),
                      TextSpan(
                          text: discountedEntryFee,
                          style: TextThemeFile.white14BoldLineThrough(context)) ,
                          TextSpan(
                              text: StringConstant.rupeesTitle,
                              style: TextThemeFile.white14Bold(context)),
                          TextSpan(
                              text: contestEntryUserAmount,
                              style: TextThemeFile.white14BoldKunnari(context))
                    ])): RichText(
                        text: TextSpan(children: [
                          TextSpan(
                              text: StringConstant.rupeesTitle,
                              style: TextThemeFile.white14Bold(context)),
                          TextSpan(
                              text: contestEntryUserAmount,
                              style: TextThemeFile.white14BoldKunnari(context))
                        ])),
                    onPress: joinTap,
                    padding: const EdgeInsets.fromLTRB(0, 7, 0, 7),
                    margin: EdgeInsets.zero,
                    bgColor: green,
                    height: getHeight(42, context),
                    width: deviceWidth(context) * 0.2,
                    borderRadius: 8,
                    textStyle: TextThemeFile.white14Poppins(context),
                    /*fontColor: white,
                      fontSize: 14,
                      fontWeight: FontWeight.bold*/
                  ):Container()
                ],
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 16, right: 16),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress,
                  backgroundColor: lightRed,
                  color: mainColor2,
                  minHeight: 5,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(
                  left: 16, right: 16, top: 7, bottom: 12),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(totalSpots - sportsLeft != 0? '${totalSpots-sportsLeft} ${LocalizationService().getString('spotsLeft',StringConstant.spotsLeft)}':LocalizationService().getString('contestFull',StringConstant.contestFull) ,
                      style: TextThemeFile.textRed12Poppins(context)),
                  Text('$totalSpots ${LocalizationService().getString('spots',StringConstant.spots).toLowerCase()}',
                      style: TextThemeFile.activeText12Poppins(context)),
                ],
              ),
            ),
            Container(
              //height: 25,
              width: MediaQuery.of(context).size.width,
              padding: const EdgeInsets.fromLTRB(16, 5, 16, 5),
              decoration: const BoxDecoration(
                  color: fillColor,
                  borderRadius: BorderRadius.only(
                      bottomLeft: Radius.circular(10),
                      bottomRight: Radius.circular(10))),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                   Row(
                    children: [
                      SvgPicture.asset(
                        isFlexible?ImagePathConstant.flexibleImage:ImagePathConstant.rightRoundedImage,
                        height:isFlexible?12:20,
                      ),
                      sbw(2),
                      RichText(
                          text: TextSpan(children: [
                            TextSpan(
                                text:isFlexible?LocalizationService().getString('contestTypeFilter6',StringConstant.contestTypeFilter6):LocalizationService().getString('guaranteed',StringConstant.guaranteed),
                                style: TextThemeFile.activeText12MediumKunnari(
                                    context)),
                          ])),
                      sbw(2),
                    ],
                  ),
                  Row(
                    children: [
                      Icon(
                        Icons.emoji_events_outlined,
                        size: getIconSize(18, context),
                        color: blackBg,
                      ),
                      sbw(2),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: winningPercentage + StringConstant.percentage,
                            style: TextThemeFile.activeText12MediumKunnari(
                                context)),
                      ])),
                      sbw(2),
                    ],
                  ),
                  Row(
                    children: [
                      Container(
                        alignment: Alignment.center,
                        height: 20,
                        width: 20,
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            border: Border.all(color: blackBg, width: 1)),
                        child: Text((int.parse(upToCount) >1)?'M':'S',
                            style: TextThemeFile.black9SemiBoldPoppins(context)),
                      ),
                      sbw(3),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: (int.parse(upToCount) ==1)? LocalizationService().getString('single',StringConstant.single):LocalizationService().getString('upTo',StringConstant.upTo) + upToCount,
                            style: TextThemeFile.activeText12MediumKunnari(
                                context)),
                      ])),
                      sbw(2),
                    ],
                  ),

                  Row(
                    children: [
                      SvgPicture.asset(
                        ImagePathConstant.medalImage,
                        height: getHeight(20, context),
                        colorFilter: const ColorFilter.mode(blackBg, BlendMode.srcIn),
                      ),
                      sbw(1),
                      RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: StringConstant.rupeesTitle.trim(),
                            style: TextThemeFile.activeText12(context)),
                        TextSpan(
                            text: winningPrice,
                            style: TextThemeFile.activeText12MediumKunnari(context)),
                      ])),
                    ],
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
