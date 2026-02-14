import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomSingleWinnerCard extends StatelessWidget {
  final String winnerImageUrl;
  final String wonTeamName;
  final String userName;
  final String fullName;
  final String playSince;
  final String rank;
  final String winningAmount;
  final void Function()? onTapUser;
   const CustomSingleWinnerCard(
      {super.key,
      required this.winnerImageUrl,
      required this.wonTeamName,
      required this.userName,
      required this.fullName,
      required this.playSince,
      required this.rank,
      required this.winningAmount,
      required this.onTapUser,
      });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:const EdgeInsets.fromLTRB(16, 8, 16, 8),
      decoration: BoxDecoration(
          border: Border.all(color: arrowBackground, width: 1),
          borderRadius: BorderRadius.circular(8),
          color: white),
      child: Column(
        children: [
          InkWell(  overlayColor: WidgetStateProperty.all(transparent),
            onTap:onTapUser,
            child: Container(
              padding:const EdgeInsets.fromLTRB(16, 16, 16, 8),
              child: Row(
                children: [
                  Container(
                    height: 60,width: 60,
                    decoration:  BoxDecoration(shape: BoxShape.circle, border: Border.all(color: arrowBackground, width: 2) ),
                    child: ClipOval(
                      child: CachedNetworkImage(imageUrl:winnerImageUrl == ''
                          ? ImagePathConstant.networkImage2
                          : winnerImageUrl,
                          fit: BoxFit.cover,
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                    ),
                  ),
                  sbw(5),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(userName,style:TextThemeFile.black16Poppins(context),),
                        sb(3),
                        Text(fullName,style: TextThemeFile.black14Regular(context),),
                        sb(3),
                        Text('${LocalizationService().getString('playingSince', StringConstant.playingSince)} $playSince',style: TextThemeFile.activeText10Poppins(context),)
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          Container(
            padding:const EdgeInsets.fromLTRB(16, 4, 16, 4),
            decoration: BoxDecoration(
              color: arrowBackground,
              borderRadius:const BorderRadius.only(bottomRight: Radius.circular(8),bottomLeft: Radius.circular(8))
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  children: [
                    Text(LocalizationService().getString('rank', StringConstant.rank),style: TextThemeFile.activeText12Poppins(context),),
                    Text('#$rank',style:TextThemeFile.black24Bold(context),),
                  ],
                ),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.end,
                  children: [
                    Text(LocalizationService().getString('amountWon', StringConstant.amountWon),style: TextThemeFile.activeText12Poppins(context),),
                    Text(winningAmount,style:TextThemeFile.blackBold24(context),),
                  ],
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
