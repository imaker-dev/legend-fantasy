import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_join_contest_bottom_sheet.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/TabViews/LeaderboardTab/leaderboard_view.dart';
import 'package:fantasy_app/Views/Contest/TabViews/WinningTab/winning_view.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/Views/Wallet/add_cash_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';

class ContestDetailView extends StatefulWidget {
  final ContestData contestModel;
  final UpcomingMatchData upcomingMatchModel;
  final int fromIndex;
  final String? chatId;
  final String? contestCode;

  const ContestDetailView({
    super.key,
    required this.contestModel,
    required this.upcomingMatchModel,
    required this.fromIndex,
    this.chatId, this.contestCode,
  });

  @override
  State<ContestDetailView> createState() => _ContestDetailViewState();
}

class _ContestDetailViewState extends State<ContestDetailView>
    with SingleTickerProviderStateMixin, WidgetsBindingObserver {
  late TabController tabController;
  bool isFlexible = false;

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    getData();
    tabController = TabController(vsync: this, length: 2);
  }

  List<dynamic> prizePool = [];
  String? balance;
  int totalSpot = 0;
  int leftSpot = 0;
  int perUserTeam = 0;
  ContestListRepo contestlistRepo = ContestListRepo();
  bool _isInitialLoad = true;
  ContestData? contestData;
  TeamModel? teamModel;
  bool? aadhaarStatus;
  joinContestBottomSheet(BuildContext parentContext, ContestlistState state,
      String amount, String contestId, List<String> teamId, String matchId,dynamic appliedDiscount) {
    showModalBottomSheet(
      context: parentContext,
      backgroundColor: transparent,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return CustomJoinContestBottomSheet(
                amount: int.parse(amount) * teamId.length,
                payableAmount: ((double.parse(amount.toString()) * teamId.length) - double.parse(appliedDiscount.toString())),
                discount: appliedDiscount.toString(),
                joinTap: () async {
                  String? balance =
                      await AppPreference.getString(StringConstant.balance);
                  if (double.parse(balance ?? '0') >=
                      double.parse(amount) * teamId.length) {
                    parentContext
                        .read<ContestlistCubit>()
                        .joinContest(teamId, contestId, amount, matchId,appliedDiscount.toString());
                  } else {
                    Navigator.of(context)
                        .push(
                      MaterialPageRoute(builder: (context) => AddCashView(from:"contestDetail",amountContest: (double.parse(amount) * teamId.length).toString())),
                    )
                        .then((val) {
                      getData();
                    });
                  }
                },
              );

      },
    );
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialLoad) {
      getData();
      //print("did change balance init $balance");
      _isInitialLoad = false;
    }
    //print("did change balance $balance");
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ContestlistCubit(contestlistRepo),
      child: BlocListener<ContestlistCubit, ContestlistState>(
        listener: (context, state) {
          if (state is ContestlistApiCalling) {
            // print('api call');
              context.read<ContestlistCubit>().getContestById(
                  widget.contestModel.sId ?? '',
                  widget.upcomingMatchModel.matchId ?? '',widget.contestCode);
          }
          if (state is ContestlistSucess) {
            contestData = state.contestModel.data?[0].data?[0];
            perUserTeam = contestData?.perUserTeams ?? 0;
            teamModel = state.teamModel;
            isFlexible = contestData?.isFlexible ?? false;
          }
          if (state is ContestListJoinContestSucess) {
            joinedContestCount++;
            showTopSnackBar(
                context, state.commonModel.message ?? '', sucessToast);
            // showToast(state.commonModel.message ??'', sucessToast);
            AppPreference.setString(
                StringConstant.balance, state.commonModel.balance.toString());
            balance = state.commonModel.balance.toString();
            pop(context);
            context.read<ContestlistCubit>().getContestById(
                widget.contestModel.sId ?? '',
                widget.upcomingMatchModel.matchId ?? '',widget.contestCode);

            //getData();
            //pop(context);
            /*Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (context) => ContestTabView(
                        index: 1,
                        upcomingMatchModel: widget.upcomingMatchModel, isOpenJoinContest: false,
                      )),
                      (Route<dynamic> route) => route.isFirst);*/
          }
          if (state is ContestlistFailure) {
            showTopSnackBar(context, state.error, errorToast);
            // showToast(state.error, errorToast);
          }
        },
        child: BlocBuilder<ContestlistCubit, ContestlistState>(
          builder: (context, state) {

            double progress = 0;
            if (state is ContestlistSucess) {
             // contestData=state.contestModel.data.first;
              totalSpot = contestData?.maxParticipants ?? 0;
              leftSpot = contestData?.currentParticipants ?? 0;
              progress = 1 - ((totalSpot - leftSpot) / totalSpot);
            }
            if (state is ContestlistInitial) {
              context.read<ContestlistCubit>().initialApiCall();
            }
            return WillPopScope(
              onWillPop: () async {
                if (widget.chatId == null) {
                  callNextScreenWithEnd(context, AppRoute.contestTabViewPage,
                      argument: {
                        'balance': balance,
                        'upcomingMatchModel': widget.upcomingMatchModel,
                        'isOpenJoinContest': false,
                        'index': widget.fromIndex,
                      });
                } else if (widget.chatId != null) {
                  pop(context);
                }
                return false;
              },
              child: Scaffold(
                  backgroundColor: white,
                  appBar: PreferredSize(
                      preferredSize: const Size.fromHeight(65),
                      child: GradientAppBar(
                        title: '',
                        onTap: () {
                          if (widget.chatId == null) {
                            callNextScreenWithEnd(
                                context, AppRoute.contestTabViewPage,
                                argument: {
                                  'balance': balance,
                                  'upcomingMatchModel':
                                      widget.upcomingMatchModel,
                                  'isOpenJoinContest': false,
                                  'index': widget.fromIndex,
                                });
                          } else if (widget.chatId != null) {
                            pop(context);
                          }
                        },
                        titleWidget: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            RichText(
                                maxLines: 1,
                                text: TextSpan(children: [
                                  TextSpan(
                                    text: widget
                                        .upcomingMatchModel.team1?.teamSName,
                                    style: TextThemeFile.white18BoldKunnari(
                                        context),
                                  ),
                                  TextSpan(
                                    text: ' ${StringConstant.vs} ',
                                    style: TextThemeFile.white14BoldKunnari(
                                        context),
                                  ),
                                  TextSpan(
                                    text: widget
                                        .upcomingMatchModel.team2?.teamSName,
                                    style: TextThemeFile.white18BoldKunnari(
                                        context),
                                  ),
                                ])),
                            CustomTimer(
                                isShowDeadlineBottomSheet: true,
                                startDate:
                                    widget.upcomingMatchModel.startDate ?? '',
                                textStyle:
                                    TextThemeFile.white14BoldKunnari(context))
                          ],
                        ),
                        actions: [
                          // GestureDetector(
                          //   onTap: () {},
                          //   child: Icon(
                          //     Icons.notifications_active_outlined,
                          //     color: white,
                          //     size: getIconSize(28, context),
                          //   ),
                          // ),
                          aadhaarStatus == false
                              ? Container()
                              : GestureDetector(
                                  onTap: () async {
                                    bool? aadhaarStatus =
                                        await AppPreference.getBool(
                                            StringConstant.aadharVerifyStatus);
                                    Navigator.of(context)
                                        .push(
                                      MaterialPageRoute(
                                          builder: (context) => AddCashView()),
                                    )
                                        .then((val) {
                                      getData();
                                    });
                                  },
                                  child: Container(
                                    margin: const EdgeInsets.only(left: 5),
                                    padding:
                                        const EdgeInsets.fromLTRB(8, 5, 8, 5),
                                    decoration: BoxDecoration(
                                      color: white.withOpacity(0.2),
                                      borderRadius: BorderRadius.circular(5),
                                    ),
                                    child: Row(
                                      children: [
                                        SvgPicture.asset(
                                            ImagePathConstant.walletIcon),
                                        sbw(4),
                                        RichText(
                                            text: TextSpan(children: [
                                          TextSpan(
                                              text: StringConstant.rupeesTitle
                                                  .trim(),
                                              style: TextThemeFile.white14Bold(
                                                  context)),
                                          TextSpan(
                                              text: formatToIndianCurrencyShort(
                                                  balance ?? '0'),
                                              style: TextThemeFile
                                                  .white14BoldKunnari(context))
                                        ])),
                                        Container(
                                          margin:
                                              const EdgeInsets.only(left: 5),
                                          decoration: BoxDecoration(
                                              color: activeText,
                                              borderRadius:
                                                  BorderRadius.circular(20)),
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
                          aadhaarStatus == false ? Container() : sbw(10)
                        ],
                      )),
                  body: (state is ContestlistLoading)
                      ? CustomLoaderSkeleton(
                          padding: const EdgeInsets.only(top: 16),
                          widget: SingleChildScrollView(
                            child: Column(
                              children: [
                                Container(
                                  // padding: EdgeInsets.all(4),
                                  height: 170,
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(8),
                                      color: white.withOpacity(0)),
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(left: 16),
                                        height: 15,
                                        width: 70,
                                        color: devinderColor,
                                      ),
                                      sb(10),
                                      Expanded(
                                        child: Row(
                                          children: [
                                            sbw(16),
                                            Container(
                                              height: 30,
                                              width: 100,
                                              color: devinderColor,
                                            ),
                                            Expanded(child: Container()),
                                            sbw(16),
                                          ],
                                        ),
                                      ),
                                      Padding(
                                        padding: const EdgeInsets.only(
                                            left: 16.0, right: 16),
                                        child: Container(
                                          padding: const EdgeInsets.only(
                                              top: 3, bottom: 3),
                                          decoration: const BoxDecoration(
                                              color: devinderColor),
                                        ),
                                      ),
                                      Container(
                                        margin: const EdgeInsets.only(
                                            left: 16,
                                            right: 16,
                                            top: 4,
                                            bottom: 4),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 20,
                                              width: 70,
                                              color: devinderColor,
                                            ),
                                            Container(
                                              height: 20,
                                              width: 70,
                                              color: devinderColor,
                                            ),
                                          ],
                                        ),
                                      ),
                                      sb(8),
                                      Container(
                                        margin: const EdgeInsets.only(
                                            left: 16, right: 16),
                                        height: 40,
                                        width: deviceWidth(context),
                                        decoration: BoxDecoration(
                                            color: devinderColor,
                                            borderRadius:
                                                BorderRadius.circular(6)),
                                      ),
                                      sb(5),
                                      Container(
                                          height: 25,
                                          decoration: const BoxDecoration(
                                            color: devinderColor,
                                          ))
                                    ],
                                  ),
                                ),
                                sb(10),
                                Container(
                                  padding: const EdgeInsets.only(bottom: 5),
                                  decoration: const BoxDecoration(
                                      border: Border(
                                          bottom: BorderSide(
                                              color: activeText, width: 2))),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceEvenly,
                                    children: [
                                      Container(
                                        margin: const EdgeInsets.only(top: 3),
                                        height: 25,
                                        width: 100,
                                        color: devinderColor,
                                      ),
                                      Container(
                                        margin: const EdgeInsets.only(top: 3),
                                        height: 25,
                                        width: 100,
                                        color: devinderColor,
                                      ),
                                    ],
                                  ),
                                )
                              ],
                            ),
                          ),
                          listLength: 1)
                      : Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 16, right: 16, top: 8),
                                    child: Row(
                                      children: [
                                        if(isFlexible)...[
                                          if(double.parse(contestData?.flexTotalWinningAmount.toString()??'0') > 0)...[
                                            Expanded(
                                              child: Text(
                                                contestData?.contestName ?? '',
                                                style: TextThemeFile
                                                    .activeText12Poppins(context),
                                              ),
                                            ),Expanded(
                                              child: Text(
                                                textAlign: TextAlign.right,
                                                LocalizationService().getString('maxPricePool', StringConstant.maxPricePool),
                                                style: TextThemeFile
                                                    .activeText12Poppins(context),
                                              ),
                                            ),
                                          ]else...[
                                            Expanded(
                                              child: Text(
                                                textAlign: TextAlign.left,
                                                LocalizationService().getString('maxPricePool', StringConstant.maxPricePool),
                                                style: TextThemeFile
                                                    .activeText12Poppins(context),
                                              ),
                                            )
                                          ]
                                        ]else...[
                                          Expanded(
                                            child: Text(
                                              contestData?.contestName ?? '',
                                              style: TextThemeFile
                                                  .activeText12Poppins(context),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 16,
                                        right: 16,
                                        top: 4,
                                        bottom: 16),
                                    child: Row(
                                      children: [
                                        if(isFlexible)...[
                                          if(double.parse(contestData?.flexTotalWinningAmount.toString()??'0') > 0)...[
                                            Expanded(
                                                child:   RichText(
                                                    text: TextSpan(children: [
                                                      TextSpan(
                                                          text: StringConstant
                                                              .rupeesTitle
                                                              .trim(),
                                                          style: TextThemeFile
                                                              .black24Bold(
                                                              context)),
                                                      TextSpan(
                                                          text: formatToIndianCurrency(
                                                              (contestData
                                                                  ?.flexTotalWinningAmount ??
                                                                  0)),
                                                          style: TextThemeFile
                                                              .black24BoldKunnari(
                                                              context)),
                                                    ]))),
                                            Expanded(
                                                child: RichText(
                                                    textAlign: TextAlign.right,
                                                    text: TextSpan(children: [
                                                      TextSpan(
                                                          text: StringConstant
                                                              .rupeesTitle
                                                              .trim(),
                                                          style: TextThemeFile
                                                              .black24Bold(
                                                              context)),
                                                      TextSpan(
                                                          text: formatToIndianCurrency(
                                                              (contestData
                                                                  ?.totalWinnigAmount ??
                                                                  0)),
                                                          style: TextThemeFile
                                                              .black24BoldKunnari(
                                                              context)),
                                                    ]))),
                                          ]else...[
                                            Expanded(
                                                child: (contestData
                                                    ?.totalWinnigAmount
                                                    .toString() ==
                                                    '0')
                                                    ? Text(  LocalizationService().getString('practiceContest',StringConstant.practiceContest),
                                                  style: TextThemeFile
                                                      .blackBold20Kunnari(
                                                      context),
                                                )
                                                    : RichText(
                                                    text: TextSpan(children: [
                                                      TextSpan(
                                                          text: StringConstant
                                                              .rupeesTitle
                                                              .trim(),
                                                          style: TextThemeFile
                                                              .black24Bold(
                                                              context)),
                                                      TextSpan(
                                                          text: formatToIndianCurrency((contestData
                                                              ?.totalWinnigAmount ??
                                                              0)),
                                                          style: TextThemeFile
                                                              .black24BoldKunnari(
                                                              context)),
                                                    ]))),
                                          ]
                                        ]else...[
                                          Expanded(
                                              child: (contestData
                                                  ?.totalWinnigAmount
                                                  .toString() ==
                                                  '0')
                                                  ? Text(  LocalizationService().getString('practiceContest',StringConstant.practiceContest),
                                                style: TextThemeFile
                                                    .blackBold20Kunnari(
                                                    context),
                                              )
                                                  : RichText(
                                                  text: TextSpan(children: [
                                                    TextSpan(
                                                        text: StringConstant
                                                            .rupeesTitle
                                                            .trim(),
                                                        style: TextThemeFile
                                                            .black24Bold(
                                                            context)),
                                                    TextSpan(
                                                        text: formatToIndianCurrency((contestData
                                                                ?.totalWinnigAmount ??
                                                                0)),
                                                        style: TextThemeFile
                                                            .black24BoldKunnari(
                                                            context)),
                                                  ]))),
                                        ],
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                      left: 16,
                                      right: 16,
                                    ),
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
                                        left: 16,
                                        right: 16,
                                        top: 7,
                                        bottom: 12),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                          totalSpot - leftSpot != 0
                                              ? '${totalSpot - leftSpot}${LocalizationService().getString('spotsLeft',StringConstant.spotsLeft)}'
                                              : StringConstant.contestFull,
                                          style: TextThemeFile.textRed12Poppins(
                                              context),
                                        ),
                                        Text(
                                            '$totalSpot ${LocalizationService().getString('spots',StringConstant.spots)}',
                                            style: TextThemeFile
                                                .activeText12Poppins(context)),
                                      ],
                                    ),
                                  ),
                                  (checkJoinVisible(
                                              contestData?.sId ?? '',
                                              contestData?.perUserTeams ?? 0,
                                              teamModel?.data ?? []) && progress < 1)
                                      ? CustomButton(
                                          titleWidget: Row(
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            children: [
                                              Text(LocalizationService().getString('join',StringConstant.join),
                                                style: TextThemeFile.white14BoldKunnari(context),
                                              ),
                                              sbw(5),
                                              contestData?.newUser == true
                                                  ? RichText(
                                                      text: TextSpan(children: [
                                                      TextSpan(
                                                          text: StringConstant.rupeesTitle,
                                                          style: TextThemeFile.white14BoldLineThrough(context)),
                                                      TextSpan(
                                                          text: contestData?.discountedEntryFee,
                                                          style: TextThemeFile.white14BoldLineThrough(context)),
                                                      TextSpan(
                                                          text: StringConstant.rupeesTitle,
                                                          style: TextThemeFile.white14Bold(context)),
                                                      TextSpan(
                                                          text: contestData?.entryFee,
                                                          style: TextThemeFile.white14BoldKunnari(context))
                                                    ]))
                                                  : RichText(
                                                      text: TextSpan(children: [
                                                      TextSpan(
                                                          text: StringConstant.rupeesTitle,
                                                          style: TextThemeFile.white14Bold(context)),
                                                      TextSpan(
                                                          text: contestData?.entryFee,
                                                          style: TextThemeFile.white14BoldKunnari(context))
                                                    ])),
                                            ],
                                          ),

                                          //   Center(
                                          //     child: RichText(
                                          //       text:
                                          //           TextSpan(children: <TextSpan>[
                                          //         TextSpan(
                                          //             text: StringConstant.join.toUpperCase(),
                                          //             style: TextThemeFile.white18BoldKunnari(context)),
                                          //         if (contestData?.totalWinnigAmount.toString() !=
                                          //             '0') ...[
                                          //           /* TextSpan(
                                          // text: '${StringConstant.rupeesTitle}59',
                                          // style: TextThemeFile.lineThroughWhite18(
                                          //     context)),*/
                                          //           if( contestData?.newUser==true) ...[
                                          //             TextSpan(
                                          //                 text: StringConstant.rupeesTitle,
                                          //                 style: TextThemeFile.white14BoldLineThrough(context)),
                                          //             TextSpan(
                                          //                 text: contestData?.entryFee,
                                          //                 style: TextThemeFile.white14BoldLineThrough(context)) ,
                                          //             TextSpan(
                                          //                 text: StringConstant.rupeesTitle,
                                          //                 style: TextThemeFile.white14Bold(context)),
                                          //             TextSpan(
                                          //                 text: contestData?.discountedEntryFee,
                                          //                 style: TextThemeFile.white14BoldKunnari(context))
                                          //           ],
                                          //           TextSpan(
                                          //               text: ' ${StringConstant.rupeesTitle}',
                                          //               style: TextThemeFile.white18Bold(context)),
                                          //           TextSpan(
                                          //               text: contestData?.entryFee,
                                          //               style: TextThemeFile.white18BoldKunnari(context))
                                          //         ]
                                          //       ]),
                                          //     ),
                                          //   ),
                                          onPress: () async {
                                            int teamLength =
                                                teamModel?.data?.length ?? 0;
                                            int perUserTeam =
                                                contestData!.perUserTeams;
                                            if (teamLength == 0) {
                                              callNextScreenThen(context,
                                                  AppRoute.createTeamTabPage,
                                                  (then) async {
                                                if (then != null) {
                                                  await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                    if(val.isNotEmpty){
                                                      joinContestBottomSheet(
                                                          context,
                                                          state,
                                                          contestData?.entryFee ??
                                                              '0',
                                                          contestData?.sId ?? '',
                                                          then['teamIds'],
                                                          widget.upcomingMatchModel
                                                              .matchId ??
                                                              '',val);
                                                    }

                                                  });

                                                }
                                              }, argument: {
                                                'contestId': contestData?.sId,
                                                'amount': int.parse(
                                                    contestData?.entryFee ??
                                                        "0"),
                                                'teamId': '',
                                                'upcomingmatchModel':
                                                    widget.upcomingMatchModel,
                                                'mode': 'add',
                                                'isFromPrivateContest': true
                                              });
                                            } else if (teamLength == 1) {
                                              int teamJoinContestLength =
                                                  teamModel?.data?[0].contestId
                                                          ?.length ??
                                                      0;
                                              if (teamJoinContestLength > 0) {
                                                //contest join by the other user
                                                bool isJoinContest = teamModel
                                                        ?.data?[0].contestId
                                                        ?.contains(
                                                            contestData?.sId) ??
                                                    false;
                                                if (isJoinContest) {
                                                  if (perUserTeam > 1) {
                                                    callNextScreenThen(
                                                        context,
                                                        AppRoute
                                                            .createTeamTabPage,
                                                        (then) async{
                                                      if (then != null) {
                                                        await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                          if(val.isNotEmpty){
                                                            joinContestBottomSheet(
                                                                context,
                                                                state,
                                                                contestData?.entryFee ??
                                                                    '0',
                                                                contestData?.sId ?? '',
                                                                then['teamIds'],
                                                                widget.upcomingMatchModel
                                                                    .matchId ??
                                                                    '',val);
                                                          }
                                                        });
                                                        /*joinContestBottomSheet(
                                                            context,
                                                            state,
                                                            contestData?.entryFee ??
                                                                '0',
                                                            contestData?.sId ??
                                                                '',
                                                            then['teamIds'],
                                                            widget.upcomingMatchModel
                                                                    .matchId ??
                                                                '');*/
                                                      }
                                                    }, argument: {
                                                      'contestId':
                                                          'contestData?.sId',
                                                      'amount': int.parse(
                                                          contestData
                                                                  ?.entryFee ??
                                                              ""),
                                                      'teamId': '',
                                                      'upcomingmatchModel': widget
                                                          .upcomingMatchModel,
                                                      'mode': 'add',
                                                      'isFromPrivateContest':
                                                          true
                                                    });
                                                  } else {
                                                    showTopSnackBar(
                                                        context,
                                                        "You can Join With One team And You Already Join it.",
                                                        errorToast);
                                                  }
                                                } else {
                                                  await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                    if(val.isNotEmpty){
                                                      joinContestBottomSheet(
                                                          context,
                                                          state,
                                                          contestData?.entryFee ??
                                                              '0',
                                                          contestData?.sId ?? '',
                                                          [
                                                            teamModel?.data?[0]
                                                                .sId ??
                                                                ''
                                                          ],
                                                          widget.upcomingMatchModel
                                                              .matchId ??
                                                              '',val);
                                                    }
                                                  });
                                                  /*joinContestBottomSheet(
                                                      context,
                                                      state,
                                                      contestData?.entryFee ??
                                                          '0',
                                                      contestData?.sId ?? '',
                                                      [
                                                        teamModel?.data?[0]
                                                                .sId ??
                                                            ''
                                                      ],
                                                      widget.upcomingMatchModel
                                                              .matchId ??
                                                          '');*/
                                                }
                                              } else {
                                                await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                  if(val.isNotEmpty){
                                                    joinContestBottomSheet(
                                                        context,
                                                        state,
                                                        contestData?.entryFee ??
                                                            '0',
                                                        contestData?.sId ?? '',
                                                        [
                                                          teamModel?.data?[0].sId ??
                                                              ''
                                                        ],
                                                        widget.upcomingMatchModel
                                                            .matchId ??
                                                            '',val);
                                                  }
                                                });
                                                /*joinContestBottomSheet(
                                                    context,
                                                    state,
                                                    contestData?.entryFee ??
                                                        '0',
                                                    contestData?.sId ?? '',
                                                    [
                                                      teamModel?.data?[0].sId ??
                                                          ''
                                                    ],
                                                    widget.upcomingMatchModel
                                                            .matchId ??
                                                        '');*/
                                              }
                                            } else if (teamLength > 1) {
                                              if (checkJoinVisible(
                                                  contestData?.sId ?? '',
                                                  perUserTeam,
                                                  teamModel?.data ?? [])) {
                                                callNextScreenThen(context,
                                                    AppRoute.selectTeam,
                                                    (then) async{
                                                  if (then != null) {
                                                    await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                      if(val.isNotEmpty){
                                                        joinContestBottomSheet(
                                                            context,
                                                            state,
                                                            contestData?.entryFee ??
                                                                '0',
                                                            contestData?.sId ?? '',
                                                            then['teamIds'],
                                                            widget.upcomingMatchModel
                                                                .matchId ??
                                                                '',val);
                                                      }
                                                    });
                                                    /*joinContestBottomSheet(
                                                        context,
                                                        state,
                                                        contestData?.entryFee ??
                                                            '0',
                                                        contestData?.sId ?? '',
                                                        then['teamIds'],
                                                        widget.upcomingMatchModel
                                                                .matchId ??
                                                            '');*/
                                                  }
                                                }, argument: {
                                                  'upcomingMatchData':
                                                      widget.upcomingMatchModel,
                                                  'contestData': contestData,
                                                  'isMultipleTeam':
                                                      perUserTeam > 1
                                                          ? true
                                                          : false,
                                                  'isFromPrivate':
                                                      (widget.chatId != null)
                                                          ? true
                                                          : true,
                                                });
                                              } else {
                                                showTopSnackBar(
                                                    context,
                                                    "You can Join With One team And You Already Join it.",
                                                    errorToast);
                                                // showToast("You can Join With One team And You Already Join it.", errorToast);
                                              }
                                            } else {
                                              callNextScreenThen(context,
                                                  AppRoute.createTeamTabPage,
                                                  (then) async{
                                                if (then != null) {
                                                  await context.read<ContestlistCubit>().calculateDiscount(contestData?.sId ?? '').then((val){
                                                    if(val.isNotEmpty){
                                                      joinContestBottomSheet(
                                                          context,
                                                          state,
                                                          contestData?.entryFee ??
                                                              '0',
                                                          contestData?.sId ?? '',
                                                          then['teamIds'],
                                                          widget.upcomingMatchModel
                                                              .matchId ??
                                                              '',val);
                                                    }
                                                  });
                                                  /*joinContestBottomSheet(
                                                      context,
                                                      state,
                                                      contestData?.entryFee ??
                                                          '0',
                                                      contestData?.sId ?? '',
                                                      then['teamIds'],
                                                      widget.upcomingMatchModel
                                                              .matchId ??
                                                          '');*/
                                                }
                                              }, argument: {
                                                'contestId': contestData?.sId,
                                                'amount': int.parse(
                                                    contestData?.entryFee ??
                                                        ""),
                                                'teamId': '',
                                                'upcomingmatchModel':
                                                    widget.upcomingMatchModel,
                                                'mode': 'add',
                                                'isFromPrivateContest': true
                                              });
                                            }
                                          },
                                          padding: const EdgeInsets.all(5),
                                          margin: const EdgeInsets.fromLTRB(
                                              16, 8, 16, 8),
                                          bgColor: green,
                                          height: getHeight(40, context),
                                          width:
                                              MediaQuery.of(context).size.width,
                                          borderRadius: 8,
                                          title: '',
                                          textStyle:
                                              TextThemeFile.white14Poppins(
                                                  context),
                                        )
                                      : Container(),
                                  Container(
                                    width: MediaQuery.of(context).size.width,
                                    padding: const EdgeInsets.only(
                                        left: 16, right: 16, top: 4, bottom: 4),
                                    decoration: const BoxDecoration(
                                        color: fillColor,
                                        borderRadius: BorderRadius.only(
                                            bottomLeft: Radius.circular(10),
                                            bottomRight: Radius.circular(10))),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              isFlexible
                                                  ? ImagePathConstant
                                                      .flexibleImage
                                                  : ImagePathConstant
                                                      .rightRoundedImage,
                                              height: isFlexible ? 12 : 20,
                                            ),
                                            sbw(5),
                                            Text(
                                              isFlexible
                                                  ? LocalizationService().getString('contestTypeFilter6',StringConstant.contestTypeFilter6)
                                                  : LocalizationService().getString('contestTypeFilter5',StringConstant.contestTypeFilter5),
                                              style: TextThemeFile
                                                  .activeText12MediumKunnari(
                                                      context),
                                            )
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            const Icon(
                                              Icons.emoji_events_outlined,
                                              size: 20,
                                              color: blackBg,
                                            ),
                                            sbw(5),
                                            Text(
                                                '${contestData?.winnersPercentage}${StringConstant.percentage}',
                                                style: TextThemeFile
                                                    .activeText12MediumKunnari(
                                                        context)),
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            Container(
                                              alignment: Alignment.center,
                                              height: 20,
                                              width: 20,
                                              decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: blackBg,
                                                      width: 1)),
                                              child: Text(
                                                perUserTeam > 1 ? 'M' : 'S',
                                                style: TextThemeFile
                                                    .black9SemiBoldPoppins(
                                                        context),
                                              ),
                                            ),
                                            sbw(5),
                                            Text(
                                                perUserTeam > 1
                                                    ? '${LocalizationService().getString('upTo',StringConstant.upTo)}${contestData?.perUserTeams}'
                                                    : LocalizationService().getString('single',StringConstant.single),
                                                style: TextThemeFile
                                                    .activeText12MediumKunnari(
                                                        context))
                                          ],
                                        ),
                                        Row(
                                          children: [
                                            SvgPicture.asset(
                                              ImagePathConstant.medalImage,
                                              height: 20,
                                              colorFilter: const ColorFilter.mode(blackBg, BlendMode.srcIn)
                                            ),
                                            sbw(1),
                                            Text(
                                              '${StringConstant.rupeesTitle.trim()}${formatToIndianCurrency(int.parse(contestData?.firstWinningAmount ?? '0'))}',
                                              style: TextThemeFile
                                                  .activeText12MediumKunnari(
                                                      context),
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            SizedBox(
                              height: deviceHeight(context) * .05,
                              child: TabBar(
                                  tabs: [
                                    Tab(
                                      text:LocalizationService().getString('winnings',StringConstant.winnings),
                                    ),
                                    Tab(
                                      text:LocalizationService().getString('leaderboard',StringConstant.leaderboard),
                                    ),
                                  ],
                                  indicatorColor: mainColor,
                                  labelColor: mainColor,
                                  unselectedLabelColor: activeText,
                                  indicatorWeight: 1,
                                  controller: tabController,
                                  overlayColor: WidgetStateColor.transparent,
                                  labelStyle: TextThemeFile.tabBarStyle(context)
                                  //bgColor: white,
                                  ),
                            ),
                            Expanded(
                                child: TabBarView(
                              controller: tabController,
                              children: [
                                WinningView(
                                  prizePool: contestData?.prizePool ?? [],
                                  flexPool: contestData?.flexPool ?? [],
                                  isFlexible: contestData?.isFlexible??false,
                                ),
                                LeaderboardView(
                                  isPastMatch: false,
                                  contestData: contestData ??
                                      ContestData(perUserTeams: 0),
                                  matchStatus: StringConstant.upcoming,
                                ),
                              ],
                            ))
                          ],
                        )),
            );
          },
        ),
      ),
    );
  }

  Future<void> getData() async {
    balance = await AppPreference.getString(StringConstant.balance);
    aadhaarStatus =
        await AppPreference.getBool(StringConstant.aadharVerifyStatus);
    setState(() {});
    //print("context details view $balance") ;
  }
}
