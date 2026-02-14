import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/main.dart';

class CustomChallengeContestCard extends StatelessWidget {
  final String oppositeUserProfile;
  final bool isOppositeMessage;
  final ContestData contestData;
  final UpcomingMatchData upcomingMatchData;
  final String createdDate;
  final Widget joinBtn;
  final String oppositeUserName;
  final VoidCallback onTap;

  const CustomChallengeContestCard(
      {super.key,
      required this.oppositeUserProfile,
      required this.isOppositeMessage,
      required this.contestData,
      required this.upcomingMatchData,
        required this.createdDate, required this.joinBtn, required this.oppositeUserName, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onTap();
      },
      overlayColor: WidgetStateColor.transparent,
      child: Container(
        margin:const EdgeInsets.only(top: 10),
        child: Row(
          mainAxisAlignment: isOppositeMessage?MainAxisAlignment.start:MainAxisAlignment.end,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if(isOppositeMessage)...[
              Container(
                height: 40,
                width: 40,
                decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                        color: arrowBackground,
                        width: 1)),
                child: ClipOval(
                    child: CachedNetworkImage(
                      fit: BoxFit.cover,
                      imageUrl:oppositeUserProfile,
                      errorWidget: (context, url, err) =>
                          Image.network(ImagePathConstant
                              .networkImage2),
                    )),
              ),
              sbw(5),
            ],
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if(isOppositeMessage)Text(oppositeUserName.toUpperCase(),style: TextThemeFile.black12SemiBoldPoppins(context),),
                Container(
                  width: deviceWidth(context) * 0.7,
                  padding: const EdgeInsets.all(5),
                  decoration: BoxDecoration(
                      color:isOppositeMessage?white: darkGreen,
                      borderRadius: BorderRadius.circular(8)),
                  child: Column(
                    children: [
                      Container(
                        padding: const EdgeInsets.only(top: 8, bottom: 0),
                        decoration: BoxDecoration(
                            color: white,
                            borderRadius: BorderRadius.circular(8)),
                        child: Column(
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 8, right: 8),
                              padding: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                  border: Border(bottom: BorderSide(
                                          color: arrowBackground, width: 1))),
                              child: Row(
                                children: [
                                  Expanded(
                                      child: Text(
                                        upcomingMatchData.seriesName??'',
                                        maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                        style: TextThemeFile.activeText12MediumPoppins(context),
                                      )),
                                  Container(
                                    padding: const EdgeInsets.fromLTRB(4, 3, 4, 3),
                                    decoration: BoxDecoration(
                                        borderRadius: BorderRadius.circular(68),
                                        color: arrowBackground),
                                    child: Text(
                                      getSportNameById(sportModel.data??[],upcomingMatchData.sportId.toString())??'',
                                      style: TextThemeFile.black10PoppinsRegularLogin(context),
                                    ),
                                  )
                                ],
                              ),
                            ),
                            sb(5),
                            Row(
                              children: [
                                sbw(8),
                                Expanded(
                                  child: Row(
                                    children: [
                                      ClipOval(
                                        child: CachedNetworkImage(
                                            imageUrl:upcomingMatchData.team1Image??
                                            ImagePathConstant.teamDummyImage,
                                            fit: BoxFit.fill,
                                            height: 30, width: 30,
                                            errorWidget: (context, url, error) =>
                                                Image.network(ImagePathConstant.teamDummyImage)),
                                      ),
                                      sbw(8),
                                      Expanded(
                                        child: Text(
                                          upcomingMatchData.team1?.teamSName??'',
                                          maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.black14SemiBold(context),
                                        ),
                                      )
                                    ],
                                  ),
                                ),
                                (calculateTimeUntilMatchStart(int.parse(upcomingMatchData.startDate??'0'))=='Complete')
                                  ? Text(LocalizationService().getString('completed',StringConstant.completed),style: TextThemeFile.green14BoldPoppins(context),)
                                  : CustomTimer(
                                    startDate: upcomingMatchData.startDate??'0',
                                    textStyle: TextThemeFile.textRed14Bold(context)),
                                Expanded(
                                  child: Row(mainAxisAlignment: MainAxisAlignment.end,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          upcomingMatchData.team2?.teamSName??'',
                                          textAlign: TextAlign.right,
                                          maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                          style: TextThemeFile.black14SemiBold(context),
                                        ),
                                      ),
                                      sbw(8),
                                      ClipOval(
                                        child: CachedNetworkImage(
                                            imageUrl:upcomingMatchData.team2Image??
                                            ImagePathConstant.teamDummyImage,
                                            fit: BoxFit.fill,
                                            height: 30, width: 30,
                                            errorWidget: (context, url,
                                                error) => Image.network(
                                                    ImagePathConstant.teamDummyImage)),
                                      ),
                                    ],
                                  ),
                                ),
                                sbw(8),
                              ],
                            ),
                            sb(5),
                            Container(padding:
                              const EdgeInsets.only(left: 8, right: 8, top: 8),
                              decoration: BoxDecoration(
                                  color: arrowBackground,
                                  borderRadius: const BorderRadius.only(
                                      bottomLeft: Radius.circular(8),
                                      bottomRight: Radius.circular(8))),
                              child: Column(
                                children: [
                                  Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Text(
                                          (contestData.IsPrivateContest??false)? contestData.privatecontestName??'':contestData.contestType??'',
                                          style: TextThemeFile.black10PoppinsRegularLogin(
                                              context),maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
                                        ),
                                      ),
                                      Row(
                                        children: [
                                          Container(height: 15, width: 15,
                                            alignment: Alignment.center,
                                            decoration: BoxDecoration(
                                                shape: BoxShape.circle,
                                                border: Border.all(color: activeText)),
                                            child: Text((contestData.perUserTeams <=1)?'S':'M',
                                              style: TextThemeFile.activeText9Poppins(context),
                                            ),
                                          ),
                                          sbw(5),
                                          Text(
                                            (contestData.perUserTeams <=1)?'Single':'Multi',
                                            style: TextThemeFile.black10PoppinsRegularLogin(context),
                                          ),
                                        ],
                                      )
                                    ],
                                  ),
                                  sb(10),
                                  Row(
                                    children: [
                                      Expanded(child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text( LocalizationService().getString('prizePool',StringConstant.prizePool),
                                            style: TextThemeFile.activeText10Poppins(context),
                                          ),
                                          sb(2),
                                          RichText(
                                              text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                        text: StringConstant.rupeesTitle.trim(),
                                                        style: TextThemeFile.black12SemiBold(context)),
                                                    TextSpan(
                                                        text: formatToIndianCurrency(contestData.totalWinnigAmount ?? 0),
                                                        style: TextThemeFile.black12SemiBoldPoppins(context))
                                                  ])),
                                        ],
                                      )),
                                      Expanded(child: Column(
                                        children: [
                                          Text(LocalizationService().getString('spots',StringConstant.spots),
                                            style: TextThemeFile.activeText10Poppins(context),
                                          ),
                                          sb(2),
                                          Text(contestData.maxParticipants.toString(),
                                            style: TextThemeFile.black12SemiBoldPoppins(context),
                                          ),
                                        ],
                                      )),
                                      Expanded(child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.end,
                                        children: [
                                          Text(LocalizationService().getString('entry',StringConstant.entry),
                                            style: TextThemeFile.activeText10Poppins(context),
                                          ),
                                          sb(2),
                                          RichText(
                                              text: TextSpan(
                                                  children: [
                                                    TextSpan(
                                                        text: StringConstant.rupeesTitle.trim(),
                                                        style: TextThemeFile.black12SemiBold(context)),
                                                    TextSpan(
                                                        text: formatToIndianCurrency(contestData.entryFee ?? 0),
                                                        style: TextThemeFile.black12SemiBoldPoppins(context))
                                                  ])),
                                        ],
                                      ))
                                    ],
                                  ),
                                  sb(10),
                                 joinBtn
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                      sb(5),
                      Row(mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            formatTimeInAMPM(createdDate),
                            style:isOppositeMessage? TextThemeFile.black12NormalPoppins(context) : TextThemeFile.white12NormalPoppins(context),
                          ),
                          sbw(4)
                        ],
                      )
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  String formatTimeInAMPM(String dateString) {
    // Parse the UTC date and convert to IST by adding 5 hours 30 minutes
    DateTime utcDate = DateTime.parse(dateString).toUtc();
    DateTime istDate = utcDate.add(const Duration(hours: 5, minutes: 30));
    // Format to AM/PM time
    return DateFormat('hh:mm a').format(istDate);
  }
}
