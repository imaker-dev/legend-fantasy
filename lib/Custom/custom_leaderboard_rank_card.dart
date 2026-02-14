import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomLeaderboardRankCard extends StatelessWidget {
  final String imageUrl;
  final String userName;
  final String teamName;
  final bool isPastMatch;
  final String wonAmount;
  final String rank;
  final String points;
  final Color bgColor;
  final bool isMatchLive;
  final VoidCallback onTap;
  final bool showWinningTagLine;


  const CustomLeaderboardRankCard({super.key,
    required this.imageUrl,
    required this.userName,
    required this.teamName,
    required this.isPastMatch,
    required this.wonAmount,
    required this.rank,
    required this.points,
    required this.bgColor,
    required this.isMatchLive,
    required this.onTap,
    required this.showWinningTagLine});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
          color: bgColor,
            border: Border(
                top: BorderSide(color: activeText.withOpacity(0.3), width: 1))),
        child: Row(
          children: [
            Expanded(
              child: Row(
                children: [
                  Container(
                    margin: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                    height: 45, width: 45,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      border: Border.all(color:arrowBackground,width: 1 )
                    ),
                    child: ClipOval(
                      child: CachedNetworkImage(
                          imageUrl: imageUrl == ''
                              ? ImagePathConstant.networkImage2
                              : imageUrl,fit: BoxFit.fill,
                          placeholder: (context, url) => Image.network(ImagePathConstant.networkImage2),
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                    ),
                  ),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                         // mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                          children: [
                             Flexible(
                               child: Text(
                                 softWrap: true,overflow: TextOverflow.ellipsis,
                                userName,
                                style: TextThemeFile.black14MediumPoppins(context),
                                                         ),
                             ),
                            isPastMatch ? Container(
                              margin: const EdgeInsets.only(left: 4,right: 5),
                              padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
                              decoration: BoxDecoration(
                                  color: fieldBoxBg, borderRadius: BorderRadius.circular(5)),
                              child: Text(
                                teamName,
                                style: TextThemeFile.activeText14Poppins(context)
                              ),
                            ) : Container(),
                          ],
                        ),
                        isPastMatch && showWinningTagLine
                            ? (isMatchLive && (rank == "1" || double.parse(wonAmount) > 0))
                            ? Text(
                          LocalizationService().getString('youAreInWinning', StringConstant.youAreInWinning),
                          style: TextThemeFile.green10Poppins(context),
                        )
                            : ((double.parse(wonAmount) == 0 && rank == '1') || double.parse(wonAmount) > 0)
                            ? RichText(
                          text: TextSpan(
                            children: [
                              TextSpan(
                                text: LocalizationService().getString('youWon', StringConstant.youWon),
                                style: TextThemeFile.green10Poppins(context),
                              ),
                              if (double.parse(wonAmount) > 0) ...[
                                TextSpan(
                                  text: StringConstant.rupeesTitle,
                                  style: TextThemeFile.green10(context),
                                ),
                                TextSpan(
                                  text: wonAmount,
                                  style: TextThemeFile.green10Poppins(context),
                                ),
                              ]
                            ],
                          ),
                        )
                            : Container()
                            : Container(),
                        // isPastMatch && showWinningTagLine
                        //     ? ((isMatchLive && double.parse(wonAmount)>0) || (isMatchLive && wonAmount == '0' && rank=="1"))
                        //     ? Text(LocalizationService().getString('youAreInWinning',StringConstant.youAreInWinning),style:TextThemeFile.green10Poppins(context))
                        //     : ((double.parse(wonAmount)==0 && rank=='1') || double.parse(wonAmount)>0)
                        //     ? RichText(text: TextSpan(
                        //   children: [
                        //     TextSpan(
                        //       text: LocalizationService().getString('youWon', StringConstant.youWon),
                        //       style: TextThemeFile.green10Poppins(context)
                        //     ),
                        //     if(double.parse(wonAmount)>0)...[
                        //       TextSpan(
                        //           text: StringConstant
                        //               .rupeesTitle,
                        //           style: TextThemeFile.green10(context)
                        //       ),TextSpan(
                        //           text: wonAmount,
                        //           style: TextThemeFile.green10Poppins(context)
                        //       ),
                        //     ]
                        //
                        //   ]
                        // )):Container()
                        //   : Container()
                      ],
                    ),
                  ),
                ],
              ),
            ),
            isPastMatch ? Container(
              margin:const EdgeInsets.only(right: 32),
              child: Text(points,style:const TextStyle(color: activeText),),
            ) : Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.fromLTRB(8, 4, 8, 4),
              decoration: BoxDecoration(
                  color: fieldBoxBg, borderRadius: BorderRadius.circular(5)),
              child: Text(
                teamName,
                style: TextThemeFile.activeText14Poppins(context)
              ),
            ),
            isPastMatch ? Container(
              margin:const EdgeInsets.only(right: 16),
              child: Text('#$rank',style:TextThemeFile.activeText14Poppins(context),),
            ) : Container()
          ],
        ),
      ),
    );
  }
}
