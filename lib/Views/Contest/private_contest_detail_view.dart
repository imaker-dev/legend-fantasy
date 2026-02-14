import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_team_card_left.dart';
import 'package:fantasy_app/Custom/custom_team_card_right.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:share_plus/share_plus.dart';

class PrivateContestDetailView extends StatelessWidget {
  final String from;
  final ContestData contestData;
  final UpcomingMatchData upcomingMatchData;
  const PrivateContestDetailView({super.key, required this.contestData, required this.upcomingMatchData, required this.from});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: WillPopScope(
        onWillPop: () async {
          if(from=='contest'){
            pop(context);
          }else{
            Navigator.of(context).pushAndRemoveUntil(
              MaterialPageRoute(
                builder: (context) => ContestTabView(
                  index: 1,
                  upcomingMatchModel: upcomingMatchData,
                  isOpenJoinContest: false,
                  //  balance: state.commonModel.balance.toString(),
                ),
              ),
                  (Route<dynamic> route) => route.isFirst,
            );
          }
          return false;
        },
        child: Scaffold(
          backgroundColor: white,
          appBar: AppBar(
           // systemOverlayStyle: SystemUiOverlayStyle.light,
            titleSpacing: 8,
            backgroundColor: blackBg,
            title: Text(LocalizationService().getString('contestShare',StringConstant.contestShare), style: TextThemeFile.white18BoldKunnari(context),),
            leading: Padding(
              padding: const EdgeInsets.only(left: 15.0),
              child: GestureDetector(
                onTap: () {
                  if(from=='contest'){
                    pop(context);
                  }else{
                    Navigator.of(context).pushAndRemoveUntil(
                      MaterialPageRoute(
                        builder: (context) => ContestTabView(
                          index: 1,
                          upcomingMatchModel: upcomingMatchData,
                          isOpenJoinContest: false,
                          //  balance: state.commonModel.balance.toString(),
                        ),
                      ),
                          (Route<dynamic> route) => route.isFirst,
                    );
                  }

                    },
                child: const CircleAvatar(
                  radius: 24,
                  backgroundColor: transparent/*white.withOpacity(.25)*/,
                  child:  Icon(Icons.clear,color: white,size: 28,)
                ),
              ),
            ),

          ),
          body: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  margin:const EdgeInsets.only(top: 16,left: 16,right: 16),
                  padding:const EdgeInsets.fromLTRB(0, 16, 0, 16),
                  decoration: BoxDecoration(
                    color:white,
                    borderRadius:const BorderRadius.only(topLeft: Radius.circular(8,),topRight: Radius.circular(8)),
                    border: Border.all(color: arrowBackground,width: 1)),
                  child: Row(
                    children: [
                      CustomTeamCardLeft(teamImageUrl: upcomingMatchData.team1Image??ImagePathConstant.teamDummyImage, teamName: upcomingMatchData.team1?.teamSName??''),
                      Expanded(child: Align(alignment: Alignment.center,child: CustomTimer(startDate: upcomingMatchData.startDate??'0', textStyle: TextThemeFile.red12SemiBoldPoppins(context))))  ,
                      CustomTeamCardRight(teamImageUrl: upcomingMatchData.team2Image??ImagePathConstant.teamDummyImage, teamName: upcomingMatchData.team2?.teamSName??'')

                    ],
                  ),
                ),
                Container(
                  alignment: Alignment.topLeft,
                  width: deviceWidth(context),
                  margin: const EdgeInsets.only(left: 16,right: 16),
                  padding: const EdgeInsets.fromLTRB(15, 8, 10, 8),
                  decoration: BoxDecoration(
                    color: arrowBackground,
                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8),bottomRight: Radius.circular(8))
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("Contest by ${contestData.privatecontestName??''}",style: TextThemeFile.black12NormalPoppins(context),),
                      sb(12),
                      Row(
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                StringConstant.pricePoolSmall,
                                style: TextThemeFile.activeText12Poppins(
                                    context),
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                    TextSpan(
                                        text: StringConstant.rupeesTitle.trim(),
                                        style: TextThemeFile.black14Bold(
                                            context)),
                                    TextSpan(
                                        text: formatToIndianCurrency(contestData.totalWinnigAmount??0),
                                        style: TextThemeFile.black14BoldPoppins(
                                            context)),
                                  ])),
                            ],
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Text(
                                  StringConstant.spots,
                                  style: TextThemeFile.activeText12Poppins(
                                      context),
                                ),
                                Text(contestData.maxParticipants.toString(),
                                    style:
                                    TextThemeFile.activeText14BoldPoppins(
                                        context))
                              ],
                            ),
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Text(
                                StringConstant.entrySmall,
                                style: TextThemeFile.activeText12Poppins(
                                    context),
                              ),
                              RichText(
                                  text: TextSpan(children: [
                                    TextSpan(
                                        text: StringConstant.rupeesTitle.trim(),
                                        style: TextThemeFile.activeText14SemiBold(
                                            context)),
                                    TextSpan(
                                        text: formatToIndianCurrency(int.parse(contestData.entryFee??'0')),
                                        style:
                                        TextThemeFile.activeText14BoldPoppins(context))
                                  ]))
                            ],
                          )
                        ],
                      ),
                    ],
                  ),
                ),
                Container(
                  margin:const EdgeInsets.only(left: 16,right: 16,top: 20),
                  padding:const EdgeInsets.fromLTRB(16, 12, 16, 12),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(5),
                    border: DashedBorder(dashLength: 5,top: BorderSide(color: activeText.withOpacity(0.8)),right: BorderSide(color: activeText.withOpacity(0.8)),left: BorderSide(color: activeText.withOpacity(0.8)),bottom: BorderSide(color: activeText.withOpacity(0.8)))
                  ),
                  child: Row(
                    children: [
                      Expanded(child: Text(LocalizationService().getString('copyInviteCode',StringConstant.copyInviteCode),style: TextThemeFile.activeText14BoldPoppins(context),)),
                      InkWell(
                        overlayColor: WidgetStateColor.transparent,
                        borderRadius: BorderRadius.circular(32),
                        onTap: (){
                        Clipboard.setData(ClipboardData(text: contestData.contestCode??''));
                         showTopSnackBar(context, 'The Invite code has been copied Successfully', sucessToast);
                      },
                      child:const Icon(Icons.file_copy_outlined,color: black,),)
                    ],
                  ),
                ),
                InkWell(
                  overlayColor: WidgetStateColor.transparent,
                  onTap: (){
                    //Clipboard.setData(ClipboardData(text: contestData.contestCode??''));
                    sharePrivateContest(contestData.matchDesc ??"",contestData.contestCode??'',contestData.entryFee ??"",
                        formatToIndianCurrency(contestData.totalWinnigAmount??0) ??"",formatDateToIST(int.parse(contestData.startDate ??"")),
                        contestData.spotsLeft.toString(),upcomingMatchData.matchId??'',contestData.sId??"");
                  //  shareContest(contestData.contestCode??'');
                    //contestData.maxParticipants.toString()
                    //showTopSnackBar(context, 'Contest Code Copy${contestData.contestCode}', sucessToast);
                  },
                  child: Container(
                    margin:const EdgeInsets.only(left: 16,right: 16,top: 20),
                    padding:const EdgeInsets.fromLTRB(16, 12, 16, 12),
                    decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(5),
                        border: Border.all(color: activeText,width: 1)
                    ),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SvgPicture.asset(ImagePathConstant.shareIcon,color: black,),
                        sbw(8),
                        Text(LocalizationService().getString('moreOptions',StringConstant.moreOptions),style: TextThemeFile.black16SemiBold(context),),

                      ],
                    ),
                  ),
                ),

                Container(
                  margin: const EdgeInsets.only(top: 25),
                  width: deviceWidth(context),
                  padding: const EdgeInsets.only(top: 8,bottom: 8),
                  color: arrowBackground.withOpacity(0.5),
                )
              ],
            ),
          ),
        ),
      ),
    );
  }

  void sharePrivateContest(String contestName, String contestCode, String entryFee, String prizePool, String deadline, String spot,String matchId,String contestId) {
   final String contestLink = "${ApiConstant.privateContestShareDeepLink}$matchId/$contestId/$contestCode"; // Replace with dynamic contest link
  //   final String contestLink = StringConstant.playStoreLink; // Replace with dynamic contest link

    String message = '''
${LocalizationService().getString('privateContestTitle', StringConstant.privateContestTitle)}

${LocalizationService().getString('contestNameShare',StringConstant.contestNameShare )} $contestName  
${LocalizationService().getString('contestCode', StringConstant.contestCode)} $contestCode  
${LocalizationService().getString('entryFeeShare', StringConstant.entryFeeShare)} ₹$entryFee  
${LocalizationService().getString('prizePoolShare',StringConstant.prizePoolShare )} ₹$prizePool  
${LocalizationService().getString('deadline',StringConstant.deadline )} $deadline  
${LocalizationService().getString('spotsLeftShare', StringConstant.spotsLeftShare)} $spot  

${LocalizationService().getString('challengeText',StringConstant.challengeText )}  
${LocalizationService().getString('joinLink', StringConstant.joinLink)} $contestLink  

${LocalizationService().getString('gameStart', StringConstant.gameStart)}
''';

    Share.share(message, subject: LocalizationService().getString('privateContestSubject',StringConstant.privateContestSubject));
  }

}
