import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/winner_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/main.dart';

class CustomWinnerCard extends StatelessWidget {
  final String matchType;
  final String matchTime;
  final String team1Name;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String team2Name;
  final String team1ShortName;
  final String team2ShortName;
  final String winningAmount;
  final dynamic winnerUserId;
  final dynamic sportList;
  final void Function()? onTapMatchDetails;
  final void Function()? onTapUserDetails;
  final List<LeaderboardData>? leaderboardData;

   const CustomWinnerCard(
      {super.key,
      required this.matchType,
      required this.matchTime,
      required this.team1Name,
      required this.team2Name,
      required this.team1ShortName,
      required this.team2ShortName,
      required this.winningAmount,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.sportList,
        this.winnerUserId,
        this.onTapMatchDetails,
        this.onTapUserDetails,
      required this.leaderboardData});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTapMatchDetails,
      child: Container(
        padding: const EdgeInsets.fromLTRB(0, 8, 0, 14),
        margin:const EdgeInsets.only(bottom: 16),
        decoration: BoxDecoration(
            color: white,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: arrowBackground, width: 1)),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Text(
                      matchType,
                      style: TextThemeFile.activeText10Poppins(context),
                    ),
                  ),
                  Text(
                    matchTime,
                    style: TextThemeFile.activeText10Poppins(context),
                  )
                ],
              ),
            ),
            divider(),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.only(right: 6.0),
                      child: Text(
                        team1Name,
                        style:  TextThemeFile.black10PoppinsRegular(context),
                      ),
                    ),
                  ),
                  Flexible(
                    child: Padding(
                      padding: const EdgeInsets.only(left: 6.0),
                      child: Text(
                        team2Name,
                        style: TextThemeFile.black10PoppinsRegular(context),
                      ),
                    ),
                  )
                ],
              ),
            ),
            Container(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  SizedBox(
                      height: getHeight(40, context),
                      width: getWidth(40, context),
                      child: CachedNetworkImage(imageUrl: team1ImageUrl == ''
                          ? ImagePathConstant.teamDummyImage
                          : team1ImageUrl,
                        fit: BoxFit.contain,
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage))
                  ),
                  sbw(4),
                  Expanded(
                      child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        team1ShortName,
                        style:  TextThemeFile.black14BoldPoppins(context),
                      ),
                      Expanded(
                          child: Align(
                        alignment: Alignment.center,
                        child: Text(
                          StringConstant.vs,
                          style:  TextThemeFile.black14RegularPoppins(context),
                        ),
                      )),
                      Text(
                        team2ShortName,
                        style: TextThemeFile.black14BoldPoppins(context),
                      )
                    ],
                  )),
                  sbw(4),
                  SizedBox(
                      height: getHeight(40, context),
                      width: getWidth(40, context),
                      child: CachedNetworkImage(imageUrl: team2ImageUrl == ''
                          ? ImagePathConstant.teamDummyImage
                          : team2ImageUrl,
                          fit: BoxFit.contain,
                          errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)),
                   ),
                ],
              ),
            ),
            divider(),
            Column(
              children: [
                Container(
                  height: 2,
                  margin: const EdgeInsets.only(top: 8),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.topLeft,
                        colors: [white, greenGradient2Color],
                        stops: [0.6, 1]),
                  ),
                ),
                Container(
                    padding: const EdgeInsets.fromLTRB(16, 2, 0, 2),
                    alignment: Alignment.centerLeft,
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.topLeft,
                          colors: [white, greenGradient1Color],
                          stops: [0.6, 1]),
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.emoji_events_outlined,
                          size: getIconSize(20, context),
                          color: green,
                        ),
                        sbw(4),
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                            text: StringConstant.rupeesTitle,
                            style:  TextThemeFile.lightGreen16SemiBold(context),
                          ),
                          TextSpan(
                            text: formatToIndianCurrency(winningAmount),
                            style: TextThemeFile.textGreen16SemiBoldKunnari(context),
                          ),
                        ]))
                      ],
                    )),
                Container(
                  height: 2,
                  margin: const EdgeInsets.only(bottom: 0),
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        begin: Alignment.centerRight,
                        end: Alignment.topLeft,
                        colors: [white, greenGradient2Color],
                        stops: [0.6, 1]),
                  ),
                ),
              ],
            ),
            Container(
              alignment: Alignment.centerLeft,
              padding:const  EdgeInsets.fromLTRB(8, 0, 8, 0),
              child: SingleChildScrollView(
                scrollDirection: Axis.horizontal,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: List.generate(leaderboardData?.length ??0, (index) {
                    return leaderboardData?[index].userDetails?.sId==null?Container(): GestureDetector(
                      onTap:(){
                        if(leaderboardData?[index].userDetails?.sId!=userId) {
                          callNextScreen(
                              context, AppRoute.winnerProfile,argument: {'userId': leaderboardData?[index].userDetails?.sId, 'sportList': sportList}
                          );
                        } else{
                          callNextScreen(
                              context, AppRoute.myProfilePage,argument: {'userId': leaderboardData?[index].userDetails?.sId,'fromScreen':"Winner"}
                          );
                        }
                      },
                      child: Container(
                        margin: const EdgeInsets.only(left: 8, right: 8, top: 10),
                        width: deviceWidth(context) * 0.28,
                        alignment: Alignment.center,
                        decoration: BoxDecoration(
                            border: Border.all(color: arrowBackground, width: 1),
                            borderRadius: BorderRadius.circular(8)),
                        child: Column(
                          children: [
                            SizedBox(
                                width: getWidth(40, context),
                                child: Image.asset(ImagePathConstant.kingTajImage)),
                            Container(
                              transform: Matrix4.translationValues(0.0, -2.0, 0.0),
                              decoration: BoxDecoration(
                                  color: white, shape: BoxShape.circle,
                                  border: Border.all(color: arrowBackground, width: 1)),
                              child: Container(
                                height: 45,width: 45,
                                decoration:  BoxDecoration(shape: BoxShape.circle, border: Border.all(color: arrowBackground, width: 2) ),
                                child: ClipOval(
                                  child: CachedNetworkImage(imageUrl: leaderboardData?[index].userDetails?.profilePhoto == ''
                                      ? ImagePathConstant.networkImage2
                                      : leaderboardData?[index].userDetails?.profilePhoto??ImagePathConstant.networkImage2,
                                      fit: BoxFit.cover,
                                      errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                                ),
                              ),
                            ),
                            Text(
                              '${LocalizationService().getString('rank',StringConstant.rank)} #${leaderboardData?[index].rank}',
                              style: TextThemeFile.black14MediumPoppins(context),
                            ),
                            Text(
                              leaderboardData?[index].userDetails?.fullName?? "",
                              style: TextThemeFile.black8Poppins(context),
                            ),
                            sb(getHeight(5, context)),
                            Container(
                              alignment: Alignment.center,
                              padding: const EdgeInsets.only(top: 2, bottom: 2,left: 4,right: 4),
                              decoration: const BoxDecoration(
                                  color: blackBg,
                                  borderRadius: BorderRadius.only(
                                      bottomRight: Radius.circular(8),
                                      bottomLeft: Radius.circular(8))),
                              child: RichText(
                                text: TextSpan(children: [
                                  TextSpan(
                                      text: LocalizationService().getString('won',StringConstant.won),
                                      style: TextThemeFile.white10MediumPoppins(context)),
                                  TextSpan(
                                      text: StringConstant.rupeesTitle,
                                      style: TextThemeFile.white10Medium(context)),
                                  TextSpan(
                                      text:formatToIndianCurrency(leaderboardData?[index].prize??"") ,
                                      style:  TextThemeFile.white10MediumKunnari(context)),
                                ]),
                              ),
                            )
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
