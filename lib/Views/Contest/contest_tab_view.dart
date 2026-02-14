import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_switch.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/contest_view.dart';
import 'package:fantasy_app/Views/Contest/TabViews/GuruStatsTab/guru_stats_view.dart';
import 'package:fantasy_app/Views/Contest/TabViews/MyContestTab/my_contest_view.dart';
import 'package:fantasy_app/Views/Dashboard/dashboard_view.dart';
import 'package:fantasy_app/Views/MyMatches/MyMatchDetails/my_joined_team_list_view.dart';
import 'package:fantasy_app/Views/Wallet/add_cash_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';
import 'package:fantasy_app/bloc_files/home_bloc/cricket_bloc/cricket_cubit.dart';
import 'package:fantasy_app/main.dart';

int joinedContestCount=0;
int joinedTeamCount=0;
class ContestTabView extends StatefulWidget {
  final int index;
  final UpcomingMatchData upcomingMatchModel;
  final bool isOpenJoinContest;
  final String? contestId;
  final List<String>? teamIds;
  final String? contestEntryAmount;


  const ContestTabView(
      {super.key,
      required this.index,
      required this.upcomingMatchModel,
        required this.isOpenJoinContest,
        this.contestId,
        this.teamIds, this.contestEntryAmount,
       // required this.balance
      });

  @override
  State<ContestTabView> createState() => _ContestTabViewState();
}

class _ContestTabViewState extends State<ContestTabView>
    with SingleTickerProviderStateMixin , WidgetsBindingObserver {
  late TabController tabController;
  ContestListRepo contestlistRepo = ContestListRepo();

  String? balance;
  bool isInitialLoad = true;
  bool isToggledMatch = false;

  bool isToggledTour = false;
  @override
  void initState() {
    super.initState();
    tabController =
        TabController(vsync: this, length: 4, initialIndex: widget.index);
    WidgetsBinding.instance.addObserver(this);
    getData();
  }
  @override
  void dispose() {
    tabController.dispose();
    WidgetsBinding.instance.removeObserver(this); // Unregister as an observer
    super.dispose();
  }
  // @override
  // void dispose() {
  //   WidgetsBinding.instance.removeObserver(this); // Unregister as an observer
  //   super.dispose();
  // }
  bool? aadhaarStatus;
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      getData();
      //print("did change $balance");
    }
  }
  UserDetailsModel? userDetailsModel;
  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
      //  pop(context);
        Navigator.pushAndRemoveUntil(
          context,
          MaterialPageRoute(builder: (context) => const DashBoardView(index: 0)),
              (Route<dynamic> route) => false, // This clears all previous screens
        );

        // callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
        //     argument: {'index': 0});
        return false;
      },
      child: Scaffold(
        backgroundColor: bodyBg,
        appBar: PreferredSize(
            preferredSize:   Size.fromHeight(widget.upcomingMatchModel.state?.toLowerCase()==StringConstant.delayed.toLowerCase()?85:65),
            child: GradientAppBar(
              toolbarHeight: widget.upcomingMatchModel.state?.toLowerCase()==StringConstant.delayed.toLowerCase()?150:null,
              title: '',
              onTap: (){
             //   pop(context);
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (context) => const DashBoardView(index: 0)),
                      (Route<dynamic> route) => false, // This clears all previous screens
                );
                // callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
                //     argument: {'index': 0});
              },
              titleWidget: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  RichText(
                    maxLines:1,
                      text: TextSpan(children: [
                    TextSpan(
                      text: widget.upcomingMatchModel.team1?.teamSName ?? '',
                      style: TextThemeFile.white18BoldKunnari(context),
                    ),
                    TextSpan(
                      text: ' vs ',
                      style: TextThemeFile.white14BoldKunnari(context),
                    ),
                    TextSpan(
                      text: widget.upcomingMatchModel.team2?.teamSName ?? '',
                      style: TextThemeFile.white18BoldKunnari(context),
                    ),
                  ])),
                  CustomTimer(isShowDeadlineBottomSheet: true,startDate: widget.upcomingMatchModel.startDate ?? '0', textStyle: TextThemeFile.white14BoldKunnari(context)),
                  if(widget.upcomingMatchModel.state?.toLowerCase()==StringConstant.delayed.toLowerCase())...[
                    sb(2),
                    Text(widget.upcomingMatchModel.status??'',style: TextThemeFile.white12Poppins(context),)
                  ]
                  /*Text(
                    calculateTimeUntilMatchStart(int.parse(widget.upcomingMatchModel.startDate ?? '0')),
                    style: TextThemeFile.white14BoldKunnari(context),
                  )*/
                ],
              ),
              actions: [
                aadhaarStatus==false?Container():   initialTab==2?Container():InkWell(
                  onTap: () {
                    bottomSheetReminder(
                      context,
                      widget.upcomingMatchModel.team1?.teamSName ?? '',
                      widget.upcomingMatchModel.team2?.teamSName ?? '',
                      widget.upcomingMatchModel.seriesName ?? '',
                      widget.upcomingMatchModel.toBeNotifiedMatch ?? false,
                      widget.upcomingMatchModel.toBeNotifiedSeries ?? false,
                      widget.upcomingMatchModel.matchId ?? "",
                      widget.upcomingMatchModel.seriesId ?? "",
                          (bool newValue) {
                        setState(() {
                          // Update the match notification status in the model
                          widget.upcomingMatchModel.toBeNotifiedMatch = newValue;
                        });
                      },
                          (bool newValue) {
                        setState(() {
                          // Update the series notification status in the model
                          widget.upcomingMatchModel.toBeNotifiedSeries = newValue;
                        });
                      },
                    );
                  },
                  overlayColor: WidgetStateColor.transparent,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      SvgPicture.asset(
                          ImagePathConstant.notificationIcon) ,
                       (widget.upcomingMatchModel.toBeNotifiedMatch == true ||
                          widget.upcomingMatchModel.toBeNotifiedSeries == true)
                      ?  SvgPicture.asset(
                            ImagePathConstant.notified): SvgPicture.asset(
                            ImagePathConstant.notify)
                    ],
                  ),
                ),
                aadhaarStatus==false?Container():  sbw(5),
                aadhaarStatus==false?Container():  GestureDetector(
                  onTap: () async {
                    Navigator.of(context).push(
                        MaterialPageRoute(
                            builder: (context) => AddCashView(
                            )),
                      ).then((val){
                        getData();
                      });
                  },
                  child: Container(
                    margin: const EdgeInsets.only(left: 5, right: 10),
                    padding: const EdgeInsets.fromLTRB(8, 8, 8, 8),
                    decoration: BoxDecoration(
                      color: white.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(5),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(ImagePathConstant.walletIcon),
                        sbw(4),
                        RichText(
                            text: TextSpan(
                          children: [
                            TextSpan(
                              text:StringConstant.rupeesTitle.trim(),
                              style: TextThemeFile.white14Bold(context)
                            ),
                            TextSpan(text: formatToIndianCurrencyShort(balance??'0'),
                                style: TextThemeFile.white14BoldKunnari(context))
                          ]
                        )),
                        Container(
                          margin: const EdgeInsets.only(left: 5),
                          decoration: BoxDecoration(
                              color: activeText,
                              borderRadius: BorderRadius.circular(20)),
                          child: const Icon(
                            Icons.add,
                            color: white,
                            size: 20,
                          ),
                        )
                      ],
                    ),
                  ),
                ),
                aadhaarStatus==false?Container():  sbw(10)
              ],
            )),
        body: Column(
          children: [
            Container(
              width: deviceWidth(context),
              color: white,
              child: TabBar(
                tabs: [
                  Tab(
                    text: LocalizationService().getString('contest',StringConstant.contest).trim(),
                  ),
                  Tab(
                    text:joinedContestCount>0? '${LocalizationService().getString('myContest',StringConstant.myContest).trim()}[$joinedContestCount]':LocalizationService().getString('myContest',StringConstant.myContest).trim(),
                  ),
                  Tab(
                    text:joinedTeamCount>0? '${LocalizationService().getString('myTeam',StringConstant.myTeam).trim()}[$joinedTeamCount]':LocalizationService().getString('myTeam',StringConstant.myTeam).trim(),
                  ),
                    Tab(
                    text: LocalizationService().getString('expert',StringConstant.expert).trim(),
                  ),
                ],

                indicatorColor: mainColor,
                labelColor: mainColor,
                unselectedLabelColor: activeText,
                indicatorWeight: 1,
                labelPadding: EdgeInsets.zero,
                //indicatorSize: TabBarIndicatorSize.tab,
                padding: EdgeInsets.zero,
                controller: tabController,
                labelStyle: TextThemeFile.tabBarStyle(context),
              ),
            ),
            Expanded(
                child: TabBarView(
              //physics: const NeverScrollableScrollPhysics(),
              controller: tabController,
              children: [
                BlocProvider(
                  create: (context) => ContestlistCubit(contestlistRepo),
                  child: BlocBuilder<ContestlistCubit, ContestlistState>(
                    builder: (context, state) {
                      if(state is ContestlistInitial){
                        // if(widget.isOpenJoinContest){
                        //   context.read<ContestlistCubit>().
                        // }
                      }
                      return ContestView(
                        upcomingMatchModel: widget.upcomingMatchModel,
                        tabController: tabController,
                        isOpenJoinContest: widget.isOpenJoinContest,
                        contestId: widget.contestId,
                        teamIds: widget.teamIds,
                        amount: widget.contestEntryAmount,
                        joinContestCallback: (List<String> teamIds,
                            String contestId,
                            double amount,
                            String matchId,String applyDiscount) async {
                          String? balance = await AppPreference.getString(
                              StringConstant.balance);

                          if (double.parse(balance ?? '0') >=
                              ((amount * teamIds.length) - double.parse(applyDiscount.toString()))) {
                            context.read<ContestlistCubit>().joinContest(
                                teamIds, contestId, amount.toString(), matchId,applyDiscount);
                          } else {
                            Navigator.of(context)
                                .push(
                              MaterialPageRoute(
                                  builder: (context) => AddCashView(from:"contestView",amountContest: amount.toString(),upcomingMatchModel:  widget.upcomingMatchModel,)),
                            )
                                .then((val) async {
                              balance = await AppPreference.getString(StringConstant.balance);

                              // Check if the balance is now sufficient
                              if (double.parse(balance ?? '0') >= amount * teamIds.length) {
                                // Retry joining the contest
                                context.read<ContestlistCubit>().joinContest(
                                  teamIds, contestId, amount.toString(), matchId,applyDiscount
                                );
                              } else {
                                // Handle insufficient balance after returning from AddCashView
                                ScaffoldMessenger.of(context).showSnackBar(
                                  SnackBar(content: Text('Insufficient balance. Please add more cash.')),
                                );
                              }
                              getData();
                            });
                          }
                        },
                      );
                    },
                  ),
                ),
                MyContestView(
                  upcomingMatchModel: widget.upcomingMatchModel,
                  tabController: tabController,
                ),
                MyJoinedTeamListView(
                  tabController: tabController,
                  upcomingMatchModel: widget.upcomingMatchModel, from: StringConstant.upcoming,
                ),
                GuruStatsView(
                   upcomingMatchData: widget.upcomingMatchModel,
                )
              ],
            )),

          ],
        ),
      ),
    );
  }
  Future<void> getData() async {
    balance = await AppPreference.getString(StringConstant.balance);
    aadhaarStatus = await AppPreference.getBool(StringConstant.aadharVerifyStatus);
    setState(() {

    });
  }
  void bottomSheetReminder(BuildContext context, String team1Name, String team2Name,
      String matchName,bool isActiveMatch, bool isActiveSeries,dynamic matchId, dynamic seriesId,
      Function(bool) onMatchNotificationChanged,
      Function(bool) onSeriesNotificationChanged
      ) {
    showModalBottomSheet(
      backgroundColor: white, isDismissible: true, context: context,
      builder: (BuildContext context) {
        return BlocProvider(
          create: (context) => CricketCubit(),
          child: BlocBuilder<CricketCubit, CricketState>(
  builder: (context, state) {
    return StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
                return Column(mainAxisSize: MainAxisSize.min,
                  children: [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          InkWell(
                              onTap: () {pop(context);},
                              child: const Icon(Icons.clear, size: 30,)),
                          Expanded(
                            child: Text(
                              LocalizationService().getString('setReminder', StringConstant.setReminder),
                              style: TextThemeFile.black12SemiBoldPoppins(context),
                              textAlign: TextAlign.center,
                            ),
                          ),
                          const Icon(Icons.clear, size: 30, color: transparent,),
                        ],
                      ),
                    ),
                    Text(
                      LocalizationService().getString('lineUpAnno', StringConstant.lineUpAnno),
                      style: TextThemeFile.activeText12Poppins(context), textAlign: TextAlign.center,
                    ),
                    sb(5),
                    divider(),
                    Padding(padding: const EdgeInsets.only(left: 16.0, right: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: RichText(
                              text: TextSpan(children: [
                                TextSpan(
                                  text: 'Match - $team1Name',
                                  style: TextThemeFile.black12SemiBoldPoppins(context),
                                ),
                                TextSpan(
                                  text: ' vs ', style: TextThemeFile.black10Bold(context),
                                ),
                                TextSpan(
                                  text: team2Name,
                                  style: TextThemeFile.black12SemiBoldPoppins(context),
                                ),
                              ]),
                            ),
                          ),
                          CustomSwitch(isActiveMatch, onChanged: (value) {
                            setState((){
                              isActiveMatch = value;
                            });
                            onMatchNotificationChanged(value);
                            Map<String, dynamic> formData = {'matchId': matchId};
                            context.read<CricketCubit>().notificationReminder(context,formData,1,widget.index);
                          })
                        ],
                      ),
                    ),
                    divider(),
                    Padding(
                      padding: const EdgeInsets.only(left: 16.0, right: 16),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text('Tour - $matchName',
                              style: TextThemeFile.black12SemiBoldPoppins(context),
                            ),
                          ),
                          CustomSwitch(
                            isActiveSeries,
                            onChanged: (value) {
                              setState((){
                                isActiveSeries = value;
                              });
                              onSeriesNotificationChanged(value);
                              Map<String, dynamic> formData = {'seriesId': seriesId};
                              context.read<CricketCubit>().notificationReminder(context,formData,1,widget.index);
                            },
                          )
                        ],
                      ),
                    ),
                  ],
                );
              }
          );
  },
),
        );
      },
    );
  }
}
