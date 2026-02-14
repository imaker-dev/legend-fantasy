import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_score_board_player_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/score_card_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/all_repo/dashboard_repo.dart';
import 'package:fantasy_app/bloc_files/live_score/live_score_cubit.dart';

class MyMatchScoreView extends StatefulWidget {
  final UpcomingMatchData matchData;
  final String matchStatus;
  const MyMatchScoreView({super.key, required this.matchData, required this.matchStatus});

  @override
  State<MyMatchScoreView> createState() => _MyMatchScoreViewState();
}

class _MyMatchScoreViewState extends State<MyMatchScoreView> {
  LiveScoreRepo liveScoreRepo = LiveScoreRepo();
  ScoreCardModel? scoreCardModel;
  bool isExpandTeam1=false;
  TeamModel? teamModel;
  TeamData? selectTeamData;


  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LiveScoreCubit(liveScoreRepo),
      child: BlocListener<LiveScoreCubit, LiveScoreState>(
        listener: (context, state) {
          if(state is LiveScoreAPI){
            context.read<LiveScoreCubit>().scoreBoard(widget.matchData.matchId??'');
          }
          if(state is LiveScoreGetTeam){
            scoreCardModel=state.data;
            teamModel=state.teamModel;
            if(teamModel?.data?.isNotEmpty??false){
              selectTeamData=teamModel?.data?[0];
            }
          }
          if(state is LiveScoreSelectTeam){
            selectTeamData=state.teamData;
          }
          if(state is LiveScoreError){
            if(widget.matchStatus==StringConstant.completed || widget.matchStatus==StringConstant.live){
              showTopSnackBar(context, state.error, errorToast);
              // showToast(state.error, errorToast);
            }
          }
        },
        child: BlocBuilder<LiveScoreCubit, LiveScoreState>(
          builder: (context, state) {
            if(state is LiveScoreInitial){
              context.read<LiveScoreCubit>().api();
              context.read<LiveScoreCubit>().initializeSocketScoreBoard(widget.matchData.matchId??'');
            }
            return (state is LiveScoreLoading) ? CustomLoaderSkeleton(
                padding: EdgeInsets.zero,
                widget: SingleChildScrollView(
                  child: Column(
                    children: [
                      Container(
                        height: 145,
                        decoration: BoxDecoration(
                            border: Border.all(color: arrowBackground,width: 1),
                  
                            color: white.withOpacity(0.2)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Expanded(
                              child: Row(
                                children: [
                                  sbw(10),
                                  Container(
                                    height: 20,
                                    width: 100,
                                    decoration: BoxDecoration(
                                      color: devinderColor,
                                      borderRadius: BorderRadius.circular(5)
                                    ),
                                  ),
                                  sbw(15),
                                  Container(
                                    height: 35,
                                    width: 70,
                                    decoration: BoxDecoration(
                                      color: devinderColor,
                                      borderRadius: BorderRadius.circular(30)
                                    ),
                                  ),
                                  sbw(10),
                                  Container(
                                    height: 35,
                                    width: 70,
                                    decoration: BoxDecoration(
                                      color: devinderColor,
                                      borderRadius: BorderRadius.circular(30)
                                    ),
                                  ),
                  
                                ],
                              ),
                            ),
                  
                            Container(
                                height: 45,
                                decoration:   BoxDecoration(
                                  color: devinderColor.withOpacity(0.2),
                                  border:const Border(top:BorderSide(color: lightGrey,width:2))
                                ),
                            child: Row(
                             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                sbw(16),
                                Container(
                                  height: 20,width: 35,
                                  color: devinderColor,
                                ),
                                Expanded(child: Container()),
                                Container(
                                  height: 20,width: 55,
                                  color: devinderColor,
                                ),
                                sbw(16),
                              ],
                            ),),
                            Container(
                                height: 45,
                                decoration:   BoxDecoration(
                                  color: devinderColor.withOpacity(0.2),
                                  border:const Border(top:BorderSide(color: lightGrey,width:2))
                                ),
                            child: Row(
                             // mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                sbw(16),
                                Container(
                                  height: 20,width: 35,
                                  color: devinderColor,
                                ),
                                Expanded(child: Container()),
                                Container(
                                  height: 20,width: 55,
                                  color: devinderColor,
                                ),
                                sbw(16),
                              ],
                            ),),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                listLength: 1): scoreCardModel?.data?.isNotEmpty??false
                ? Column(
                  children: [
                    Container(
                      decoration:const  BoxDecoration(
                          border: Border(bottom: BorderSide(color: scoreBoardDivider,width: 1))
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding:const EdgeInsets.fromLTRB(16, 14, 8, 14),
                            margin: const EdgeInsets.only(right: 15),
                            child: Row(
                              children: [
                                RichText(text: TextSpan(children: [
                                  TextSpan(
                                      text: 'Highlighting ',
                                      style: TextThemeFile.activeText12NormalPoppins(context)
                                  ),

                                ])),
                                SizedBox(
                                  width: 15,
                                  child: Text(
                                        selectTeamData?.userTeamName??'',
                                      style: TextThemeFile.black12Medium(context)
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Transform.rotate(
                            angle: 9.8,
                            origin: const Offset(0,0),
                            child: Container(
                              width: 1,
                              height: 50,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        scoreBoardDivider.withOpacity(0.1),
                                        scoreBoardDivider,
                                        scoreBoardDivider.withOpacity(0.1)
                                      ])),
                            ),
                          ),
                          sbw(18),
                          Expanded(

                              child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: List.generate(teamModel?.data?.length??0, (index){
                                return InkWell(
                                  overlayColor: WidgetStateProperty.all(transparent),
                                  onTap: (){
                                    context.read<LiveScoreCubit>().selectTeam(teamModel?.data?[index]??TeamData());
                                    //selectTeamData=teamModel?.data?[index];
                                  },
                                  child: Container(
                                    margin:const EdgeInsets.only(right: 8),
                                    padding:const EdgeInsets.fromLTRB(18, 4, 18, 4),
                                    decoration: BoxDecoration(
                                      color: (selectTeamData?.sId==teamModel?.data?[index].sId)?skillScoreMainGradient3.withOpacity(0.1):white,
                                        borderRadius: BorderRadius.circular(20),
                                        border: Border.all(color: skillScoreMainGradient3)
                                    ),
                                    child: Column(
                                      children: [
                                        Text(teamModel?.data?[index].userTeamName??'',style: TextThemeFile.lightGreen12MediumPoppins(context),),
                                        Text('${teamModel?.data?[index].totalPoints.toString()} Pts',style: TextThemeFile.lightGreen10MediumPoppins(context),)
                                      ],
                                    ),
                                  ),
                                );
                              }),
                            ),
                          ))
                        ],
                      ),
                    ),
                    Expanded(child: ListView.builder(
                      shrinkWrap: true,
                        itemCount:scoreCardModel?.data?.length??0, itemBuilder: (context,index){
                      return Column(
                        // mainAxisSize: MainAxisSize.min,
                        children: [
                          if(index != 0) dividerWithColor(scoreBoardDivider),
                          InkWell(
                            onTap: (){
                              setState(() {
                                if(scoreCardModel?.data?[index].isExpand??false){
                                  scoreCardModel?.data?.forEach((item) => item.isExpand=false);
                                  scoreCardModel?.data?[index].isExpand=false;
                                }else{
                                  scoreCardModel?.data?.forEach((item) => item.isExpand=false);
                                  scoreCardModel?.data?[index].isExpand=true;
                                }
                              });
                            },
                            child: Container(
                              padding:const EdgeInsets.fromLTRB(16, 12, 16, 12),
                              decoration:const BoxDecoration(
                                  color:pointBackupBg
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Expanded(child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(scoreCardModel?.data?[index].batTeamDetails?.batTeamShortName??'',style: TextThemeFile.black14MediumPoppins(context),),
                                      RichText(text: TextSpan(
                                          children: [
                                            TextSpan(
                                                text: '(${scoreCardModel?.data?[index].scoreDetails?.overs.toString()}) ',
                                                style: TextThemeFile.devinder12SemiBoldPoppins(context)
                                            ),
                                            TextSpan(
                                                text: '${scoreCardModel?.data?[index].scoreDetails?.runs.toString()}/${scoreCardModel?.data?[index].scoreDetails?.wickets.toString()} ',
                                                style: TextThemeFile.black16SemiBoldPoppins(context)
                                            ),
                                          ]
                                      ))
                                    ],
                                  )),
                                  sbw(9),
                                  Icon(scoreCardModel?.data?[index].isExpand??false?Icons.expand_less:Icons.expand_more,color: blackBg,size: 24,)
                                ],
                              ),
                            ),
                          ),
                          AnimatedSize(
                           curve: Curves.fastOutSlowIn,
                            duration: const Duration(milliseconds: 800),
                            reverseDuration: const Duration(milliseconds: 10),

                          child: (scoreCardModel?.data?[index].isExpand??false)?Column(
                            children: [
                              Container(
                                padding:const EdgeInsets.fromLTRB(16, 9, 16, 5),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [
                                    Expanded(child: Text('Batters',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                    Expanded(child: Row(
                                      children: [
                                        Expanded(child: Text('R',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                        sbw(8),
                                        Expanded(child: Text('B',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                        sbw(8),
                                        Expanded(child: Text('4s',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                        sbw(8),
                                        Expanded(child: Text('6s',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                        sbw(8),
                                        Expanded(child: Text('S/R',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                      ],
                                    ))
                                  ],
                                ),
                              ),
                              Column(
                                children: [
                                  ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: scoreCardModel?.data?[index].batTeamDetails?.batsmenData?.length??0,
                                      itemBuilder: (context, index1) {
                                        dynamic runs=scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].runs??0;
                                        dynamic balls=scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].balls??0;
                                        bool isCaptainIconShow=false;
                                        String iconLatter="";
                                        if(selectTeamData?.players?.any((player) => player.playerId == scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].batId.toString())??false){
                                          if(selectTeamData?.captain?.playerId==scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].batId.toString()){
                                            isCaptainIconShow=true;
                                            iconLatter='C';
                                          }else if(selectTeamData?.viceCaptain?.playerId==scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].batId.toString()){
                                            isCaptainIconShow=true;
                                            iconLatter='VC';
                                          }else{
                                            isCaptainIconShow=false;
                                            iconLatter='';
                                          }
                                        }else{
                                          isCaptainIconShow=false;
                                          iconLatter='';
                                        }
                                        return (runs != 0 && balls != 0)
                                            ? CustomScoreBoardPlayerCard(
                                          batsmenData: scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1]??BatsmenData(),
                                          selectedInMyTeam: selectTeamData?.players?.any((player) => player.playerId == scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index1].batId.toString())??false,
                                          isCaptainIconShow: isCaptainIconShow, iconLatter: iconLatter,):Container();
                                      }),
                                  Container(
                                    padding:const EdgeInsets.fromLTRB(13, 8, 13, 8),
                                    decoration:const BoxDecoration(
                                        color:white,
                                        border:  Border(
                                            bottom: BorderSide(color: devinderColor,width: 1)
                                        )
                                    ),
                                    child: Row(
                                      //crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Row(
                                          children: [
                                            Expanded(
                                              child: Column(
                                                crossAxisAlignment: CrossAxisAlignment.start,
                                                children: [
                                                  Text('EXTRAS',style: TextThemeFile.black10PoppinsRegular(context),),
                                                  Text('(nb ${scoreCardModel?.data?[index].extrasData?.noBalls.toString()}, wd ${scoreCardModel?.data?[index].extrasData?.wides.toString()}, b ${scoreCardModel?.data?[index].extrasData?.byes.toString()}, lb ${scoreCardModel?.data?[index].extrasData?.legByes.toString()}, pen ${scoreCardModel?.data?[index].extrasData?.penalty.toString()})',maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText11NormalPoppins(context),),
                                                ],
                                              ),
                                            )
                                          ],
                                        )),
                                        Expanded(child: Row(
                                          children: [
                                            Expanded(child: Text(scoreCardModel?.data?[index].extrasData?.totals.toString()??'0',textAlign: TextAlign.right,style: TextThemeFile.black12Medium(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                          ],
                                        ))
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding:const EdgeInsets.fromLTRB(13, 8, 13, 8),
                                    decoration: const BoxDecoration(
                                        color:white,
                                        border:Border(
                                            bottom: BorderSide(color: devinderColor,width: 1)
                                        )
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Row(
                                          children: [
                                            Column(
                                              crossAxisAlignment: CrossAxisAlignment.start,
                                              children: [
                                                Text('TOTAL',style: TextThemeFile.black10SemiBoldPoppins(context),),
                                                Text('(${scoreCardModel?.data?[index].scoreDetails?.wickets.toString()} wickets, ${scoreCardModel?.data?[index].scoreDetails?.overs.toString()} overs)',maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText10Poppins(context),),
                                              ],
                                            )
                                          ],
                                        )),
                                        Expanded(child: Row(
                                          children: [
                                            Expanded(child: Text(scoreCardModel?.data?[index].scoreDetails?.runs.toString()??'0',textAlign: TextAlign.right,style: TextThemeFile.black12SemiBoldPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('',maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                          ],
                                        ))
                                      ],
                                    ),
                                  ),
                                  Container(
                                    padding:const EdgeInsets.fromLTRB(16, 5, 16, 5),
                                    decoration: const BoxDecoration(
                                        color:white,
                                        border:Border(
                                            bottom: BorderSide(color: devinderColor,width: 1)
                                        )
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Row(
                                          children: [
                                            Text('Did Not Bat',style: TextThemeFile.activeText12MediumPoppins(context),),
                                          ],
                                        )),

                                      ],
                                    ),
                                  ),
                                  ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: scoreCardModel?.data?[index].batTeamDetails?.batsmenData?.length??0,
                                      itemBuilder: (context,index2){
                                        dynamic runs=scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index2].runs??0;
                                        dynamic balls=scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index2].balls??0;
                                        return (runs == 0 && balls == 0)?Container(
                                          padding:const EdgeInsets.fromLTRB(13, 8, 13, 8),
                                          decoration: BoxDecoration(
                                              color:selectTeamData?.players?.any((player) => player.playerId
                                                  == scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index2].batId.toString())??false?scoreBoardPlayerCardBg.withOpacity(0.2):white,
                                              border:const  Border(
                                                  bottom: BorderSide(color: devinderColor,width: 1)
                                              )
                                          ),
                                          child: Row(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              Expanded(child: Row(
                                                children: [
                                                  Image.network(scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index2].image??ImagePathConstant.networkImage2,height: 35,width: 35,),
                                                  sbw(7),
                                                  Column(
                                                    crossAxisAlignment: CrossAxisAlignment.start,
                                                    children: [
                                                      Text(scoreCardModel?.data?[index].batTeamDetails?.batsmenData?[index2].batName??'',style: TextThemeFile.black10PoppinsRegular(context),),
                                                    ],
                                                  )
                                                ],
                                              )),
                                              Expanded(child: Row(
                                                children: [
                                                  Expanded(child: Text('',style: TextThemeFile.black12Medium(context),)),
                                                  Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                                  Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                                  Expanded(child: Text('',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                                  Expanded(child: Text('',maxLines: 1, overflow: TextOverflow.ellipsis,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                                ],
                                              ))
                                            ],
                                          ),
                                        ):Container();
                                      }),

                                  Container(
                                    padding:const EdgeInsets.fromLTRB(16, 9, 16, 5),
                                    decoration: const BoxDecoration(
                                        border: Border(bottom: BorderSide(color: devinderColor,width: 1))
                                    ),
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(child: Text('Bowlers',style: TextThemeFile.activeText12MediumPoppins(context),)),
                                        Expanded(child: Row(
                                          children: [
                                            Expanded(child: Text('O',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('M',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('R',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('W',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                            sbw(8),
                                            Expanded(child: Text('Eco',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                          ],
                                        ))
                                      ],
                                    ),
                                  ),
                                  ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: scoreCardModel?.data?[index].bowlTeamDetails?.bowlersData?.length??0,
                                      itemBuilder: (context, index3) {
                                        return CustomScoreBoardBowlerCard(bowlersData: scoreCardModel?.data?[index].bowlTeamDetails?.bowlersData?[index3]??BowlersData(),);
                                      }),
                                  Container(
                                    padding:const EdgeInsets.fromLTRB(13, 30, 13, 8),
                                    decoration: const BoxDecoration(
                                        color:white,
                                        border:  Border(
                                            bottom: BorderSide(color: devinderColor,width: 1)
                                        )
                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                            flex: 2,
                                            child: Row(
                                              children: [
                                                Text('Fall of Wickets',style: TextThemeFile.activeText12MediumPoppins(context),)
                                              ],
                                            )),
                                        Expanded(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Expanded(child: Text('Score',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                                sbw(35),
                                                Expanded(child: Text('Over',textAlign: TextAlign.right,style: TextThemeFile.activeText12MediumPoppins(context),)),
                                              ],
                                            ))
                                      ],
                                    ),
                                  ),
                                  ListView.builder(
                                      physics: const NeverScrollableScrollPhysics(),
                                      shrinkWrap: true,
                                      itemCount: scoreCardModel?.data?[index].wicketsData?.length??0,
                                      itemBuilder: (context, index4) {
                                        return  CustomScoreBordWicket(wicketsData: scoreCardModel?.data?[index].wicketsData?[index4]??WicketsData(),);
                                      }),
                                  Container(
                                    padding:const EdgeInsets.fromLTRB(16, 10, 16, 5),
                                    decoration: const BoxDecoration(
                                      color:white,

                                    ),
                                    child: Row(
                                      crossAxisAlignment: CrossAxisAlignment.start,
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Expanded(
                                            flex: 2,
                                            child: Row(
                                              children: [
                                                Text('',style: TextThemeFile.black12NormalPoppins(context),)
                                              ],
                                            )),
                                        Expanded(
                                            child: Row(
                                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                              children: [
                                                Text('',style: TextThemeFile.black12NormalPoppins(context),),
                                                Text('',style: TextThemeFile.black12NormalPoppins(context),),
                                              ],
                                            ))
                                      ],
                                    ),
                                  )

                                ],
                              )
                            ],
                          ):const SizedBox.shrink(),)

                        ],
                      );
                    })),
                    Container(
                      width: deviceWidth(context),
                      padding:const  EdgeInsets.fromLTRB(16, 11, 16, 11),
                      decoration: BoxDecoration(
                        color: white,
                        boxShadow: [
                          BoxShadow(
                            color: transparent.withOpacity(0.1),
                            spreadRadius: 0,blurRadius: 4,offset: const Offset(0, -3)
                          )
                        ]
                      ),
                      child:Row(
                        children: [
                          Container(
                            padding:const EdgeInsets.fromLTRB(10, 2, 10, 2),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color:scoreBoardBottomCardBg
                            ),
                            child: Text(
                              'Players In Your Team - In This Match',style: TextThemeFile.black12MediumKunnari(context),
                            ),
                          ),Expanded(child: Container())
                        ],
                      ) ,
                    )
                  ],
                ):Container(
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Column(
                children: [
                  Expanded(
                      flex: 1,
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: SvgPicture.asset(
                          ImagePathConstant.noResultFound,
                          fit: BoxFit.contain,
                        ),
                      )),
                  sb(35),
                  Expanded(
                    child: Column(
                      children: [
                        Text(
                          'No ScoreCard Available',
                          style: TextThemeFile.black16BoldPoppins(context),
                        ),

                      ],
                    ),
                  )
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
