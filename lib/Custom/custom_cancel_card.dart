import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomCancelCard extends StatelessWidget {
  final ContestData contestData;

  const CustomCancelCard({super.key, required this.contestData});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: const EdgeInsets.only(bottom: 16),
          alignment: Alignment.centerLeft,
          width: MediaQuery.of(context).size.width,
          decoration: BoxDecoration(
              color: white,
              borderRadius: BorderRadius.circular(8),
              border:
                  Border.all(color: transparent.withOpacity(0.3), width: 1)),
          child: Column(
            children: [
              Container(
                width: deviceWidth(context),
                decoration: BoxDecoration(
                    border: Border(
                        bottom: BorderSide(color: arrowBackground, width: 1))),
                padding: const EdgeInsets.only(bottom: 10),
                margin: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                child: (contestData.IsPrivateContest ?? false)
                    ? Text(
                  'Contest by ${contestData.privatecontestName }',
                        style: TextThemeFile.black16MediumPoppins(context),
                      )
                    : contestData.totalWinnigAmount == 0
                        ? Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(LocalizationService().getString('practiceContest',StringConstant.practiceContest),
                                style:
                                    TextThemeFile.black16MediumPoppins(context),
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                TextSpan(
                                    text:
                                        contestData.maxParticipants.toString(),
                                    style: TextThemeFile.activeText12Poppins(
                                        context)),
                                const TextSpan(
                                  text: ' ',
                                ),
                                TextSpan(
                                    text: LocalizationService().getString('spots',StringConstant.spots),
                                    style: TextThemeFile.activeText12Poppins(
                                        context)),
                              ]))
                            ],
                          )
                        : Text(
                            '${StringConstant.rs}${contestData.totalWinnigAmount.toString()}',
                            style: TextThemeFile.black16MediumPoppins(context),
                          ),
              ),
              contestData.totalWinnigAmount == 0
                  ? Container()
                  : Container(
                      margin: const EdgeInsets.fromLTRB(16, 8, 16, 16),
                      child: Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(LocalizationService().getString('pricePoolSmall',StringConstant.pricePoolSmall),
                                style: TextThemeFile.activeText12Poppins(context),
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                TextSpan(
                                    text: StringConstant.rupeesTitle.trim(),
                                    style:
                                        TextThemeFile.black14Regular(context)),
                                TextSpan(
                                    text: formatToIndianCurrency(
                                        contestData.totalWinnigAmount ?? 0),
                                    style: TextThemeFile.black14RegularPoppins(
                                        context)),
                              ])),
                            ],
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text( LocalizationService().getString('spots',StringConstant.spots),
                                  style: TextThemeFile.activeText12Poppins(
                                      context),
                                ),
                                Text(contestData.maxParticipants.toString(),
                                    style: TextThemeFile.black14RegularPoppins(
                                        context))
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(LocalizationService().getString('entrySmall',StringConstant.entrySmall),
                                style: TextThemeFile.activeText12Poppins(context),
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                TextSpan(
                                    text: StringConstant.rupeesTitle.trim(),
                                    style:
                                        TextThemeFile.black14Regular(context)),
                                TextSpan(
                                    text: formatToIndianCurrency(
                                        int.parse(contestData.entryFee ?? '0')),
                                    style: TextThemeFile.black14RegularPoppins(
                                        context))
                              ]))
                            ],
                          )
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
                      bottomLeft: Radius.circular(8),
                      bottomRight: Radius.circular(8)),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        SvgPicture.asset(
                          (contestData.isFlexible ?? false)
                              ? ImagePathConstant.flexibleImage
                              : ImagePathConstant.rightRoundedImage,
                          height: (contestData.isFlexible ?? false) ? 12 : 20,
                        ),
                        sbw(2),
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                              text: (contestData.isFlexible ?? false)
                                  ? LocalizationService().getString('contestTypeFilter6',StringConstant.contestTypeFilter6)
                                  : LocalizationService().getString('contestTypeFilter5',StringConstant.contestTypeFilter5),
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
                        Text(
                          contestData.winnersPercentage ??
                              StringConstant.percentage,
                          style: /*TextStyle(
                              fontSize: ResponsiveUtil.textSize(context, 12),
                              color: activeText,
                              fontWeight: FontWeight.w500)*/
                              TextThemeFile.activeText12MediumKunnari(context),
                        ),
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
                          child: Text(
                            int.parse(contestData.perUserTeams.toString()) >
                                    1
                                ? 'M'
                                : 'S',
                            style: TextThemeFile.black9SemiBoldPoppins(context),
                          ),
                        ),
                        sbw(3),
                        Text(
                            int.parse(contestData.perUserTeams.toString()) ==
                                    1
                                ? LocalizationService().getString('single',StringConstant.single)
                                : LocalizationService().getString('upTo',StringConstant.upTo) +
                                        contestData.perUserTeams.toString(),
                            style: TextThemeFile.activeText12MediumKunnari(
                                context)),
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
                              text: formatToIndianCurrency(
                                  contestData.totalWinnigAmount ?? 0),
                              style: TextThemeFile.activeText12MediumKunnari(
                                  context)),
                        ])),
                      ],
                    )
                  ],
                ),
              ),
            ],
          ),
        ),
        Positioned(
            top: 0,
            bottom: 0,
            left: 0,
            right: 0,
            child: Container(
              color: white.withOpacity(0.4),
            ))
      ],
    );

  }
}
