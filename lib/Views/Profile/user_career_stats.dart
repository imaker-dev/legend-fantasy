import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/api_constant.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_recently_played_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:share_plus/share_plus.dart';

class UserCareerStats extends StatefulWidget {
  final dynamic userId;
  final dynamic sportList;
  final dynamic fromScreen;
  const UserCareerStats({super.key,this.userId,this.sportList, this.fromScreen});

  @override
  State<UserCareerStats> createState() => _UserCareerStatsState();
}
class _UserCareerStatsState extends State<UserCareerStats> with SingleTickerProviderStateMixin {
  bool isExpand=false;
  DrawerRepo drawerRepo=DrawerRepo();
  UserStatsModel? userStatsModel;
  int contestCount=0;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    // TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(title: '',titleWidget: Text(LocalizationService().getString('careerStats', StringConstant.careerStats),style: TextThemeFile.white18BoldKunnari(context),),)),
    body: BlocProvider( 
  create: (context) => DrawerCubit(drawerRepo),
  child: BlocListener<DrawerCubit, DrawerState>(
  listener: (context, state) {
    if (state is DrawerAPI) {
      //fetchUserWithStats api calling
      context.read<DrawerCubit>().fetchUserWithStats(widget.userId,widget.sportList);
    }
    if (state is DrawerUserStatsLoaded) {
      //getting data from api success state
      userStatsModel=state.userStatsModel;
      int freeContest=userStatsModel?.data?.freeContestsCount??0;
      int paidContest=userStatsModel?.data?.paidContestsCount??0;
      int freeContestPrivate=userStatsModel?.data?.freePrivateContestsCount??0;
      int paidContestPrivate=userStatsModel?.data?.paidPrivateContestsCount??0;
      contestCount=paidContest+ freeContest + freeContestPrivate +paidContestPrivate;
    }
    if (state is DrawerError) {
      //throws error message
      showTopSnackBar(context, StringConstant.internalServerError, errorToast);
    }
  },
  child: BlocBuilder<DrawerCubit, DrawerState>(
  builder: (context, state) {
    if (state is DrawerInitial) {
      //get DrawerAPI state
      context.read<DrawerCubit>().api();
    }
    return (state is DrawerLoading) ? CustomLoaderSkeleton(
        widget: SingleChildScrollView(
          child: Column(
            children: [
              Container(
                padding: const EdgeInsets.only(top:8,bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: arrowBackground,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        sbw(8),
                        Container(height: 25,width: 45,color: devinderColor,),
                        Expanded(child: Container()),
                        Container(height: 25,width: 35,color: devinderColor,),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Padding(padding: const EdgeInsets.only(left: 8,right: 8),
                    child: Container(padding:const EdgeInsets.only(top: 2),
                      width: deviceWidth(context),color: lightGrey),),
                    sb(8),
                    Container(
                      decoration: BoxDecoration(color: lightGrey.withOpacity(0.1),),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          sbw(8),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.2,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                                sb(8),
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.1,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.2,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                                sb(8),
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.1,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.2,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                                sb(8),
                                Container(
                                  height: 25,width: deviceWidth(context) * 0.1,
                                  decoration: BoxDecoration(
                                      color: lightGrey.withOpacity(0.8),
                                      borderRadius: BorderRadius.circular(3)
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              sb(25),
              Container(padding: const EdgeInsets.only(top:8,bottom: 8),
                    decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: arrowBackground,width: 1.5)),
                    child: Column(
              children: [
                Row(
                  children: [
                    sbw(8),
                    Container(height: 25,width: 35,color: devinderColor,),
                    sbw(8),
                    Container(height: 25,width: 35,color: devinderColor,),
                    Expanded(child: Container()),
                    Container(height: 25,width: 85,
                      decoration: BoxDecoration(
                          color: lightGrey.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(30)
                      ),
                    ),
                    sbw(8),
                  ],
                ),
                sb(5),
                Row(
                  children: [
                    sbw(8),
                    Expanded(child: Container()),
                    Container(height: 25,width: deviceWidth(context) * 0.4,
                      decoration: BoxDecoration(
                          color: lightGrey.withOpacity(0.8),
                          borderRadius: BorderRadius.circular(3)
                      ),
                    ),
                    sbw(8),
                  ],
                ),
                sb(5),
                Container(
                  decoration: BoxDecoration(color: lightGrey.withOpacity(0.1),),
                  child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        height: 25,width: deviceWidth(context) * 0.3,
                        decoration: BoxDecoration(
                            color: lightGrey.withOpacity(0.8),
                            borderRadius: BorderRadius.circular(3)
                        ),
                      ),
                      Expanded(child: Container()),
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Container(
                            height: 25,width: deviceWidth(context) * 0.3,
                            decoration: BoxDecoration(
                                color: lightGrey.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(3)
                            ),
                          ),
                          sb(8),
                          Container(
                            height: 25,width: deviceWidth(context) * 0.1,
                            decoration: BoxDecoration(
                                color: lightGrey.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(3)
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                )
              ],
                    ),
                  ),
              sb(12),
              Container(
                padding: const EdgeInsets.only(top:8,bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: arrowBackground,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        Expanded(child: Container()),
                        Container(height: 25,width: 85,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(30)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Row(
                      children: [
                        sbw(8),
                        Expanded(child: Container()),
                        Container(
                          height: 25,width: deviceWidth(context) * 0.4,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(3)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Container(
                      decoration: BoxDecoration(
                        color: lightGrey.withOpacity(0.1),
                      ),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 25,width: deviceWidth(context) * 0.3,
                            decoration: BoxDecoration(
                                color: lightGrey.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(3)
                            ),
                          ),
                          Expanded(child: Container()),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                height: 25,width: deviceWidth(context) * 0.3,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                              sb(8),
                              Container(
                                height: 25,width: deviceWidth(context) * 0.1,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              sb(12),
              Container(
                padding: const EdgeInsets.only(top:8,bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: arrowBackground,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        Expanded(child: Container()),
                        Container(height: 25,width: 85,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(30)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Row(
                      children: [
                        sbw(8),
                        Expanded(child: Container()),
                        Container(
                          height: 25,width: deviceWidth(context) * 0.4,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(3)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Container(
                      decoration: BoxDecoration(
                        color: lightGrey.withOpacity(0.1),),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 25,width: deviceWidth(context) * 0.3,
                            decoration: BoxDecoration(
                                color: lightGrey.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(3)
                            ),
                          ),
                          Expanded(child: Container()),
                          Column(crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                height: 25,width: deviceWidth(context) * 0.3,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                              sb(8),
                              Container(
                                height: 25,width: deviceWidth(context) * 0.1,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
              sb(12),
              Container(
                padding: const EdgeInsets.only(top:8,bottom: 8),
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: arrowBackground,width: 1.5)
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        sbw(8),
                        Container(height: 25,width: 35,color: devinderColor,),
                        Expanded(child: Container()),
                        Container(
                          height: 25,width: 85,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(30)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Row(
                      children: [
                        sbw(8),
                        Expanded(child: Container()),
                        Container(
                          height: 25,width: deviceWidth(context) * 0.4,
                          decoration: BoxDecoration(
                              color: lightGrey.withOpacity(0.8),
                              borderRadius: BorderRadius.circular(3)
                          ),
                        ),
                        sbw(8),
                      ],
                    ),
                    sb(5),
                    Container(
                      decoration: BoxDecoration(
                        color: lightGrey.withOpacity(0.1),
                      ),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            height: 25,width: deviceWidth(context) * 0.3,
                            decoration: BoxDecoration(
                                color: lightGrey.withOpacity(0.8),
                                borderRadius: BorderRadius.circular(3)
                            ),
                          ),
                          Expanded(child: Container()),
                          Column(crossAxisAlignment: CrossAxisAlignment.end,
                            children: [
                              Container(
                                height: 25,width: deviceWidth(context) * 0.3,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                              sb(8),
                              Container(
                                height: 25,width: deviceWidth(context) * 0.1,
                                decoration: BoxDecoration(
                                    color: lightGrey.withOpacity(0.8),
                                    borderRadius: BorderRadius.circular(3)
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    )
                  ],
                ),
              ),
            ],
          ),
        ), listLength: 1) : SingleChildScrollView(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 23, 16, 10),
            child: Text(LocalizationService().getString('overAllStats', StringConstant.overAllStats),style: TextThemeFile.black14SemiBoldPoppins(context),),
          ),
          Container(
            margin:const EdgeInsets.fromLTRB(16,  0, 16, 0),
            decoration: BoxDecoration(
              color: white,borderRadius: BorderRadius.circular(10)
            ),
            child: Column(
              children: [
                Container(
                  padding:const EdgeInsets.fromLTRB(10.5, 8, 10.5, 0),
                  child: Row(
                    children: [
                      Expanded(
                        child: RichText(text: TextSpan(
                          children: [
                            TextSpan(
                              text: userStatsModel?.data?.series.toString()??'0',
                              style: TextThemeFile.black12SemiBoldPoppins(context)
                            ),
                            TextSpan(
                              text:LocalizationService().getString('series', StringConstant.series) ,
                              style: TextThemeFile.activeText12NormalPoppins(context)
                            )
                          ]
                        )),
                      ),
                      InkWell(onTap: (){
                        setState(() {
                          if(isExpand){
                            isExpand=false;
                          }else{
                            isExpand=true;
                          }
                        });
                      },
                        child: Icon(isExpand?Icons.expand_less:Icons.expand_more))
                    ],
                  ),
                ),
                sb(12),
                Padding(
                  padding:const EdgeInsets.fromLTRB(10.5, 0, 10.5,0  ),
                  child: dividerWithColor(myMatchCardBg),
                ),
                sb(2),
                Container(
                  padding:const EdgeInsets.fromLTRB(10.5, 0, 10.5,  8),
                  child: Row(
                    children: [
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('matches', StringConstant.matches),style: TextThemeFile.activeText12NormalPoppins(context),),
                          Text(userStatsModel?.data?.matches.toString()??'0',
                              style: TextThemeFile.black12SemiBoldPoppins(context)
                          ),
                        ],
                      )),
                      Expanded(
                          child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('contest', StringConstant.contest),style: TextThemeFile.activeText12NormalPoppins(context),),
                          Text('$contestCount', style: TextThemeFile.black12SemiBoldPoppins(context)
                          ),
                        ],
                      )),
                      Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('winRate', StringConstant.winRate),style: TextThemeFile.activeText12NormalPoppins(context),),
                          Text(userStatsModel?.data?.winRate.toString()??'0',
                              style: TextThemeFile.black12SemiBoldPoppins(context)
                          ),
                        ],
                      )),
                    ],
                  ),
                ),
                Material(
                  color: transparent,
                  child: AnimatedSize(
                    duration: const Duration(milliseconds: 300),
                    child:isExpand? Column(
                      children: [
                        Container(
                          width: deviceWidth(context),
                          padding:const EdgeInsets.fromLTRB(10.5, 8, 0, 8),
                          decoration:const BoxDecoration(
                            gradient: LinearGradient(begin: Alignment.topLeft, colors: [
                               selectPlayerShadow1  ,
                                selectPlayerShadow2
                            ])
                          ),
                          child: Text(LocalizationService().getString('contestDetails', StringConstant.contestDetails),style: TextThemeFile.black12SemiBoldPoppins(context),),
                        ),
                        Container(
                          padding:const EdgeInsets.fromLTRB(10.5, 8, 10.5, 8),
                          child: Row(
                          children: [
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LocalizationService().getString('contest', StringConstant.contest),style: TextThemeFile.activeText12NormalPoppins(context),),
                              ],
                            )),
                            Expanded(child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LocalizationService().getString('paid', StringConstant.paid),style: TextThemeFile.activeText12NormalPoppins(context),),
                              ],
                            )),
                            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(LocalizationService().getString('free', StringConstant.free),style: TextThemeFile.activeText12NormalPoppins(context),),
                              ],
                            )),
                          ],
                        ),),
                        dividerWithColor(myMatchCardBg),
                        Container(padding:const EdgeInsets.fromLTRB(10.5, 8, 10.5, 8),
                          child: Row(
                            children: [
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(LocalizationService().getString('private', StringConstant.private),style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userStatsModel?.data?.paidPrivateContestsCount.toString()??'0',style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userStatsModel?.data?.freePrivateContestsCount.toString()??'0',style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                            ],
                          ),),
                        dividerWithColor(myMatchCardBg),
                        Container(
                          padding:const EdgeInsets.fromLTRB(10.5, 8, 10.5, 8),
                          child: Row(
                            children: [
                              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(LocalizationService().getString('public', StringConstant.public),style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userStatsModel?.data?.paidContestsCount.toString()??'0',style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                              Expanded(child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(userStatsModel?.data?.freeContestsCount.toString()??'0',style: TextThemeFile.black12NormalPoppins(context),),
                                ],
                              )),
                            ],
                          ),),
                        dividerWithColor(myMatchCardBg),
                        sb(10)
                      ],
                    ):const SizedBox.shrink(),
                  ),
                )
              ],
            ),
          ),
          Container(
            padding:const EdgeInsets.fromLTRB(16, 23, 16, 10),
            child:Text(LocalizationService().getString('recentMatches', StringConstant.recentMatches),style: TextThemeFile.black14SemiBold(context),),
          ),
          ListView.builder(
            physics:const NeverScrollableScrollPhysics(),
            shrinkWrap: true,
              itemCount: userStatsModel?.data?.recentMatches?.length ?? 0,
              itemBuilder:  (context,index) {
                return Container(
                  margin:const EdgeInsets.only(left: 16,right: 6,bottom: 20),
                  child: CustomRecentlyPlayedCard(
                    shareTap: (){
                      if(widget.fromScreen=="winner"){
                        shareTeamWinner( userStatsModel?.data?.recentMatches?[index].teamData?.userTeamName??'', "${userStatsModel?.data?.recentMatches?[index]
                            .matchDetails?.team1?.teamName ?? ''} VS  ${userStatsModel?.data?.recentMatches?[index]
                            .matchDetails?.team2?.teamName ??''}",userStatsModel?.data?.recentMatches?[index].teamData?.sId??'');
                      } else{
                        shareTeam(userStatsModel?.data?.recentMatches?[index].teamData?.userTeamName??'',
                            "${userStatsModel?.data?.recentMatches?[index].matchDetails?.team1?.teamName??''} VS  ${userStatsModel?.data?.recentMatches?[index].matchDetails?.team1?.teamName ??''}",userStatsModel?.data?.recentMatches?[index].teamData?.sId??'');
                      }
                    },
                    userWinnerName: userStatsModel?.data?.userDetails?.fullName,
                      team1Name: userStatsModel
                          ?.data?.recentMatches?[index].matchDetails
                          ?.team1?.teamSName ?? '',
                      team2Name: userStatsModel?.data?.recentMatches?[index]
                          .matchDetails?.team2?.teamSName ?? '',
                      team2ImageUrl: userStatsModel?.data
                          ?.recentMatches?[index].matchDetails?.team2Image ??
                          ImagePathConstant.teamDummyImage,
                      team1ImageUrl: userStatsModel
                          ?.data?.recentMatches?[index].matchDetails
                          ?.team1Image ?? ImagePathConstant.teamDummyImage,
                      sportName: userStatsModel?.data?.recentMatches?[index].matchDetails?.sportId.toString()??'1',
                      winningTagLine: userStatsModel?.data
                          ?.recentMatches?[index].matchDetails?.status ?? '',
                      date: formatDateToIST(
                          int.parse(userStatsModel?.data?.recentMatches?[index].matchDetails?.startDate ?? ''),
                          format: 'dd MMM yyyy'),
                      createdTeamCount: userStatsModel?.data?.recentMatches?[index].teamCount.toString() ?? '',
                      highestPoint: userStatsModel?.data?.recentMatches?[index].maxTeamPoints,
                      highestPointTeamName: userStatsModel?.data?.recentMatches?[index].teamData?.userTeamName ?? '',
                      dreamTeamPoints: '0',
                    teamData: userStatsModel?.data?.recentMatches?[index].teamData??TeamData(),
                    upcomingMatchData: userStatsModel?.data?.recentMatches?[index].matchDetails??UpcomingMatchData(),),
                );
              }),
                  ],
      ),
    );
  },
),
),
),
    );
  }
  void shareTeamWinner(String teamName, String matchDetails,String teamId) {
    String message = '''
${LocalizationService().getString('teamWinnerTitle', '🏏 Check Out Recently Played Match Winner\'s Team on Legend11! 🏆')}

${LocalizationService().getString('teamName', '📋 Team Name:')} $teamName  
${LocalizationService().getString('matchDetails', '🔥 Match:')} $matchDetails  

${LocalizationService().getString('teamPlayers', '💪 My Team Players:')} ${ApiConstant.teamShareDeepLink+teamId}

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink}  
${LocalizationService().getString('useReferralCode', 'Don\'t forget to use my referral code for a bonus! 🎉')}
''';

    Share.share(message, subject: LocalizationService().getString('teamWinnerSubject', 'Winner\'s Team Performance on Legend11'));
  }
//   void shareTeamWinner(String teamName, String matchDetails) {
//     String message = '''
// 🏏 Check Out Recently Played Match Winner's Team on Legend11! 🏆
//
// 📋 Team Name: $teamName
// 🔥 Match: $matchDetails
//
// 💪 My Team Players:  url
//
//
// Download the app: https://example.com
// Don't forget to use my referral code for a bonus! 🎉
// ''';
//
//     Share.share(message, subject: "Winner's Team Performance on Legend11");
//   }
  void shareTeam(String teamName, String matchDetails,String teamId) {
    String message = '''
    ${LocalizationService().getString(
        'checkOutTeam', '🏏 Check out my team on Legend11! 🏆')}  
${LocalizationService().getString('teamName', '📋 Team Name:')} $teamName  
${LocalizationService().getString('matchDetails', '🔥 Match:')} $matchDetails  

${LocalizationService().getString('teamPlayers', '💪 Team Players:')} ${ApiConstant.teamShareDeepLink+teamId}

${LocalizationService().getString('challengeShare',
        'Think you have what it takes to be the next champion? Join Legend11 now and prove your skills! 🚀')}  

${LocalizationService().getString('downloadApp', 'Download the app:')} ${StringConstant.playStoreLink} 
${LocalizationService().getString('useReferralCode',
        'Don\'t forget to use my referral code for a bonus! 🎉')} 
''';

    Share.share(message, subject: LocalizationService().getString(
        'subjectFantasy', 'My Fantasy Team on Legend11'));
  }

//     void shareTeam(String teamName, String matchDetails) {
//     String message = '''
// 🏏 Check Out My Recently Played Match on Legend11! 🏆
//
// 📋 Team Name: $teamName
// 🔥 Match: $matchDetails
//
// 💪 My Team Players:  url
//
//
// Download the app: https://example.com
// Don't forget to use my referral code for a bonus! 🎉
// ''';
//
//     Share.share(message, subject: "My Team's Performance on Legend11");
//   }
}
