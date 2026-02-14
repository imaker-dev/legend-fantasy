import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_contest_card.dart';
import 'package:fantasy_app/Custom/custom_filter_tiles.dart';
import 'package:fantasy_app/Custom/custom_join_contest_bottom_sheet.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/contest_bottom_sheet.dart';
import 'package:fantasy_app/Views/Contest/TabViews/ContestTab/filter_bottom_sheet.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/contestlist_bloc/contestlist_cubit.dart';
import 'package:fantasy_app/main.dart';

class ContestView extends StatefulWidget {
  final UpcomingMatchData upcomingMatchModel;
  final TabController tabController;
  final bool isOpenJoinContest;
  final List<String>? teamIds;
  final String? contestId;
  final String? amount;
  final Function(List<String> teamIds, String contestId, double amount,
      String matchId, String appyDiscount) joinContestCallback;

  const ContestView(
      {super.key,
      required this.upcomingMatchModel,
      required this.tabController,
      required this.isOpenJoinContest,
      this.teamIds,
      this.contestId,
      this.amount,
      required this.joinContestCallback});

  @override
  State<ContestView> createState() => _ContestViewState();
}

class _ContestViewState extends State<ContestView> {
  List<String> entryFilterItem = [];
  List<String> spotFilterItem = [];
  List<String> pricePoolFilterItem = [];
  List<String> contestFilterItem = [];
  ContestModel? contestModel;
  TeamModel? teamModel;

  ContestListRepo contestlistRepo = ContestListRepo();

  bool _isInitialLoad = true;
  bool isEntryFiltered = false;
  bool entryFirstTap = false;
  bool isSpotFiltered = false;
  bool spotFirstTap = false;
  bool isPricePoolFiltered = false;
  bool pricePoolFirstTap = false;
  bool isWinnersFiltered = false;
  bool winnersFirstTap = false;
  ScrollController scrollController = ScrollController();
  bool _isFabVisible = false;
  List<GlobalKey> _keys = [];
  int teamIdsLength = 0;

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    teamIdsLength = widget.teamIds?.length ?? 0;
    /*scrollController.addListener(() {
      if (scrollController.position.userScrollDirection == ScrollDirection.reverse) {
        // User is scrolling down, hide the FAB
        if (_isFabVisible) {
          setState(() {
            _isFabVisible = false;
          });
        }
      } else if (scrollController.position.userScrollDirection == ScrollDirection.forward) {
        // User is scrolling up, show the FAB
        if (!_isFabVisible) {
          setState(() {
            _isFabVisible = true;
          });
        }
      }
    });*/
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    if (_isInitialLoad) {
      context
          .read<ContestlistCubit>()
          .getContest(widget.upcomingMatchModel.matchId ?? '', {});
      _isInitialLoad = false;
    }
  }

  joinContestBottomSheet(
      BuildContext parentContext,
      ContestlistState state,
      String amount,
      String contestId,
      List<String> teamId,
      String matchId,
      dynamic appliedDiscount) {
    showModalBottomSheet(
      context: parentContext,
      backgroundColor: transparent,
      isDismissible: false,
      constraints: const BoxConstraints(maxWidth: double.infinity),
      builder: (context) {
        return WillPopScope(
          onWillPop: () async {
            Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(
                    builder: (context) => ContestTabView(
                          index: 0,
                          upcomingMatchModel: widget.upcomingMatchModel,
                          isOpenJoinContest: false,
                        )),
                (Route<dynamic> route) => route.isFirst);
            return false;
          },
          child: CustomJoinContestBottomSheet(
            amount: int.parse(amount) * teamId.length,
            payableAmount: ((double.parse(amount) * teamId.length) -
                double.parse(appliedDiscount.toString())),
            discount: appliedDiscount,
            cancelTap: () {
              Navigator.of(context).pushAndRemoveUntil(
                  MaterialPageRoute(
                      builder: (context) => ContestTabView(
                            index: 0,
                            upcomingMatchModel: widget.upcomingMatchModel,
                            isOpenJoinContest: false,
                          )),
                  (Route<dynamic> route) => route.isFirst);
            },
            joinTap: () async {
              widget.joinContestCallback(teamId, contestId,
                  double.parse(amount), matchId, appliedDiscount);
            },
          ),
        );
      },
    );
  }

  callAmountDiscountApi(
    BuildContext con,
    ContestlistState state,
  ) async {
    await context
        .read<ContestlistCubit>()
        .calculateDiscount(widget.contestId ?? '')
        .then((onValue) {
      if (onValue.isNotEmpty) {
        joinContestBottomSheet(
            context,
            state,
            widget.amount ?? '',
            widget.contestId ?? '',
            widget.teamIds ?? [],
            widget.upcomingMatchModel.matchId ?? '',
            onValue);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<ContestlistCubit, ContestlistState>(
      listener: (context, state) {
        if (state is ContestlistSucess) {
          //showTopSnackBar(context,'dsdsfidsfidsfdsiufdsufydsiufydsfydsifydsfiyussdsd',errorToast);
          contestModel = state.contestModel;
          teamModel = state.teamModel;
          _isFabVisible = true;
          _keys = List.generate(
              contestModel?.data?.length ?? 0, (index) => GlobalKey());

          if (widget.isOpenJoinContest && teamIdsLength > 0) {
            callAmountDiscountApi(context, state);
            /*joinContestBottomSheet(
                context,state,
                widget.amount ?? '',
                widget.contestId ?? '',
                widget.teamIds ?? [],
                widget.upcomingMatchModel.matchId ?? '');*/
          }
        }
        if (state is ContestListJoinContestSucess) {
          showTopSnackBar(
              context, state.commonModel.message ?? '', sucessToast);
          // showToast(state.commonModel.message ?? '', sucessToast);
          AppPreference.setString(
              StringConstant.balance, state.commonModel.balance.toString());
          _isInitialLoad = true;
          // Mark the flag to reload data when navigating back
          Navigator.of(context).pushAndRemoveUntil(
            MaterialPageRoute(
              builder: (context) => ContestTabView(
                index: 0,
                upcomingMatchModel: widget.upcomingMatchModel,
                isOpenJoinContest: false,
                //  balance: state.commonModel.balance.toString(),
              ),
            ),
            (Route<dynamic> route) => route.isFirst,
          );
        }

        if (state is ContestlistFailure) {
          showTopSnackBar(context, state.error, errorToast);
          // showToast(state.error, errorToast);
        }
        if (state is ContestlistFilter) {
          contestModel = state.contestModel;
        }
      },
      child: BlocBuilder<ContestlistCubit, ContestlistState>(
        builder: (context, state) {
          if (state is ContestlistInitial || _isInitialLoad) {
            context.read<ContestlistCubit>().initialApiCall();
          }
          return Scaffold(
            backgroundColor: white,
            body: RefreshIndicator(
              onRefresh: () {
                return _handleRefresh(context);
              },
              child: Column(
                children: [
                  Container(
                    decoration: const BoxDecoration(color: white),
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    child: Row(
                      children: [
                        Text(
                          LocalizationService()
                              .getString('sortBy', StringConstant.sortBy),
                          style: TextThemeFile.activeText12Poppins(context),
                        ),
                        Expanded(
                          child: SingleChildScrollView(
                            scrollDirection: Axis.horizontal,
                            child: Row(
                              children: [
                                CustomFilterTiles(
                                  title: LocalizationService()
                                      .getString('entry', StringConstant.entry)
                                      .trim()
                                      .toUpperCase(),
                                  onTap: () {
                                    entryFirstTap = true;
                                    spotFirstTap = false;
                                    pricePoolFirstTap = false;
                                    winnersFirstTap = false;
                                    if (isEntryFiltered) {
                                      isEntryFiltered = false;
                                    } else {
                                      isEntryFiltered = true;
                                    }
                                    context
                                        .read<ContestlistCubit>()
                                        .contestSorting(
                                            StringConstant.entry,
                                            contestModel ?? ContestModel(),
                                            isEntryFiltered);
                                  },
                                  isFilter: isEntryFiltered,
                                  firstTap: entryFirstTap,
                                ),
                                CustomFilterTiles(
                                  title: LocalizationService()
                                      .getString('spots', StringConstant.spots)
                                      .trim()
                                      .toUpperCase(),
                                  onTap: () {
                                    entryFirstTap = false;
                                    spotFirstTap = true;
                                    pricePoolFirstTap = false;
                                    winnersFirstTap = false;
                                    if (isSpotFiltered) {
                                      isSpotFiltered = false;
                                    } else {
                                      isSpotFiltered = true;
                                    }
                                    context
                                        .read<ContestlistCubit>()
                                        .contestSorting(
                                            StringConstant.spots,
                                            contestModel ?? ContestModel(),
                                            isSpotFiltered);
                                  },
                                  isFilter: isSpotFiltered,
                                  firstTap: spotFirstTap,
                                ),
                                CustomFilterTiles(
                                  title: LocalizationService()
                                      .getString(
                                          'prizePool', StringConstant.prizePool)
                                      .toUpperCase(),
                                  onTap: () {
                                    entryFirstTap = false;
                                    spotFirstTap = false;
                                    pricePoolFirstTap = true;
                                    winnersFirstTap = false;
                                    if (isPricePoolFiltered) {
                                      isPricePoolFiltered = false;
                                    } else {
                                      isPricePoolFiltered = true;
                                    }
                                    context
                                        .read<ContestlistCubit>()
                                        .contestSorting(
                                            StringConstant.prizePool,
                                            contestModel ?? ContestModel(),
                                            isPricePoolFiltered);
                                  },
                                  isFilter: isPricePoolFiltered,
                                  firstTap: pricePoolFirstTap,
                                ),
                                CustomFilterTiles(
                                  title: LocalizationService()
                                      .getString(
                                          'winners', StringConstant.winners)
                                      .toUpperCase(),
                                  onTap: () {
                                    entryFirstTap = false;
                                    spotFirstTap = false;
                                    pricePoolFirstTap = false;
                                    winnersFirstTap = true;
                                    if (isWinnersFiltered) {
                                      isWinnersFiltered = false;
                                    } else {
                                      isWinnersFiltered = true;
                                    }
                                    context
                                        .read<ContestlistCubit>()
                                        .contestSorting(
                                            StringConstant.winners,
                                            contestModel ?? ContestModel(),
                                            isWinnersFiltered);
                                  },
                                  isFilter: isWinnersFiltered,
                                  firstTap: winnersFirstTap,
                                ),
                              ],
                            ),
                          ),
                        ),
                        InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              backgroundColor: transparent,
                              context: context,
                              useSafeArea: true,
                              constraints: const BoxConstraints(
                                maxWidth: double.infinity,
                              ),
                              isScrollControlled: true,
                              builder: (BuildContext contextpp) {
                                return FilterBottomSheet(
                                  applyClick: (List<String> entry,
                                      List<String> spot,
                                      List<String> price,
                                      List<String> contest) {
                                    entryFilterItem = entry;
                                    spotFilterItem = spot;
                                    pricePoolFilterItem = price;
                                    contestFilterItem = contest;

                                    Map<String, List<String>> formData = {
                                      "entryFee": entryFilterItem,
                                      "maxParticipants": spotFilterItem,
                                      "totalWinnigAmount": pricePoolFilterItem,
                                      "contestType": contestFilterItem
                                    };
                                    context.read<ContestlistCubit>().getContest(
                                        widget.upcomingMatchModel.matchId ?? '',
                                        formData);
                                  },
                                  entry: entryFilterItem,
                                  spot: spotFilterItem,
                                  price: pricePoolFilterItem,
                                  contest: contestFilterItem,
                                  clearTap: () {
                                    entryFilterItem.clear();
                                    spotFilterItem.clear();
                                    pricePoolFilterItem.clear();
                                    contestFilterItem.clear();
                                    context.read<ContestlistCubit>().getContest(
                                        widget.upcomingMatchModel.matchId ?? '',
                                        {});
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(top: 2, bottom: 2),
                            padding: const EdgeInsets.all(6),
                            decoration: BoxDecoration(
                                color: fieldBoxBg,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                    color: arrowBackground, width: 1)),
                            child: Icon(
                              Icons.filter_alt_outlined,
                              color: activeText,
                              size: getIconSize(23, context),
                            ),
                          ),
                        )
                      ],
                    ),
                  ),
                  Expanded(
                    child: (state is ContestlistLoading)
                        ? CustomLoaderSkeleton(
                            widget: Container(
                              // padding: EdgeInsets.all(4),
                              height: 130,
                              decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: white.withOpacity(0.2)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sb(10),
                                  Expanded(
                                    child: Row(
                                      children: [
                                        sbw(10),
                                        Container(
                                          height: 30,
                                          width: 100,
                                          color: devinderColor,
                                        ),
                                        Expanded(child: Container()),
                                        Container(
                                          height: 40,
                                          width: 70,
                                          decoration: BoxDecoration(
                                              color: devinderColor,
                                              borderRadius:
                                                  BorderRadius.circular(8)),
                                        ),
                                        sbw(10),
                                      ],
                                    ),
                                  ),
                                  Padding(
                                    padding: const EdgeInsets.only(
                                        left: 10.0, right: 10),
                                    child: Container(
                                      padding: const EdgeInsets.only(
                                          top: 3, bottom: 3),
                                      decoration: const BoxDecoration(
                                          color: devinderColor),
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 16, right: 16, top: 4, bottom: 4),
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
                                      height: 25,
                                      decoration: const BoxDecoration(
                                          color: devinderColor,
                                          borderRadius: BorderRadius.only(
                                              bottomRight: Radius.circular(8),
                                              bottomLeft: Radius.circular(8))))
                                ],
                              ),
                            ),
                            listLength: 10)
                        : (contestModel?.data?.isNotEmpty ?? false)
                            ? SingleChildScrollView(
                                controller: scrollController,
                                scrollDirection: Axis.vertical,
                                physics: const BouncingScrollPhysics(),
                                padding: const EdgeInsets.only(bottom: 35),
                                child: Column(
                                    children: List.generate(
                                        contestModel?.data?.length ?? 0,
                                        (mainIndex) {
                                  return Container(
                                    key: _keys[mainIndex],
                                    // margin: const EdgeInsets.only(bottom: 16),
                                    color: white,
                                    child: Column(
                                      children: [
                                        Container(
                                          height: 15,
                                          width: deviceWidth(context),
                                          color: bodyBg,
                                        ),
                                        Container(
                                          margin: const EdgeInsets.all(16),
                                          alignment: Alignment.topLeft,
                                          child: Row(
                                            children: [
                                              if ((contestModel
                                                          ?.data?[mainIndex]
                                                          .image ??
                                                      '') !=
                                                  '') ...[
                                                CachedNetworkImage(
                                                  //placeholder: (context,url)=> showProgressBar(),
                                                  errorWidget:
                                                      (context, err, url) =>
                                                          Image.asset(
                                                    ImagePathConstant
                                                        .appIconColor,
                                                    height: 24,
                                                    width: 24,
                                                    fit: BoxFit.cover,
                                                  ),
                                                  imageUrl: contestModel
                                                          ?.data?[mainIndex]
                                                          .image ??
                                                      '',
                                                  height: 24,
                                                  width: 24,
                                                  fit: BoxFit.cover,
                                                ),
                                                sbw(8),
                                              ],
                                              Text(
                                                contestModel?.data?[mainIndex]
                                                        .contestType ??
                                                    '',
                                                style: TextThemeFile
                                                    .black16SemiBoldPoppins(
                                                        context),
                                              ),
                                            ],
                                          ),
                                        ),
                                        ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemCount: contestModel
                                                    ?.data?[mainIndex]
                                                    .data
                                                    ?.length ??
                                                0,
                                            itemBuilder: (context, index) {
                                              return CustomContestCard(
                                                newUser: contestModel
                                                    ?.data?[mainIndex]
                                                    .data?[index]
                                                    .newUser,
                                                discountedEntryFee: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .discountedEntryFee ??
                                                    '',
                                                contestName: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .contestName ??
                                                    '',
                                                contestTotalAmount: (contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index]
                                                                .isFlexible ??
                                                            false) &&
                                                        double.parse(contestModel
                                                                    ?.data?[
                                                                        mainIndex]
                                                                    .data?[
                                                                        index]
                                                                    .flexTotalWinningAmount
                                                                    .toString() ??
                                                                '0') >
                                                            0
                                                    ? formatToIndianCurrency(
                                                        contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index]
                                                                .flexTotalWinningAmount ??
                                                            0)
                                                    : formatToIndianCurrency(
                                                        contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index]
                                                                .totalWinnigAmount ??
                                                            0),
                                                contestEntryUserAmount:
                                                    contestModel
                                                            ?.data?[mainIndex]
                                                            .data?[index]
                                                            .entryFee ??
                                                        '',
                                                totalSpots: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .maxParticipants ??
                                                    0,
                                                sportsLeft: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .currentParticipants ??
                                                    0,
                                                onTap: () {
                                                  callNextScreenWithEnd(
                                                      context,
                                                      AppRoute
                                                          .contestDetailPage,
                                                      argument: {
                                                        'upcomingMatchModel': widget
                                                            .upcomingMatchModel,
                                                        'contestModel':
                                                            contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index],
                                                        'fromIndex': 0
                                                      });
                                                },
                                                winningPercentage: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .winnersPercentage ??
                                                    '0',
                                                upToCount: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .perUserTeams
                                                        .toString() ??
                                                    '',
                                                winningPrice:
                                                    formatToIndianCurrency(
                                                        int.parse(contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index]
                                                                .firstWinningAmount ??
                                                            '0')),
                                                joinTap: () async {
                                                  int length =
                                                      teamModel?.data?.length ??
                                                          0;
                                                  int perUserTeam = contestModel
                                                          ?.data?[mainIndex]
                                                          .data?[index]
                                                          .perUserTeams ??
                                                      0;
                                                  if (length == 0) {
                                                    callNextScreen(
                                                        context,
                                                        AppRoute
                                                            .createTeamTabPage,
                                                        argument: {
                                                          'contestId':
                                                              contestModel
                                                                  ?.data?[
                                                                      mainIndex]
                                                                  .data?[index]
                                                                  .sId,
                                                          'amount': int.parse(
                                                              contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .entryFee ??
                                                                  "0"),
                                                          'teamId': '',
                                                          'upcomingmatchModel':
                                                              widget
                                                                  .upcomingMatchModel,
                                                          'mode': 'add'
                                                        });
                                                  } else if (length == 1) {
                                                    int teamJoinContestLength =
                                                        teamModel
                                                                ?.data?[0]
                                                                .contestId
                                                                ?.length ??
                                                            0;
                                                    if (teamJoinContestLength >
                                                        0) {
                                                      bool isJoinContest = teamModel
                                                              ?.data?[0]
                                                              .contestId
                                                              ?.contains(
                                                                  contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .sId) ??
                                                          false;
                                                      if (isJoinContest) {
                                                        if (perUserTeam > 1) {
                                                          callNextScreen(
                                                              context,
                                                              AppRoute
                                                                  .createTeamTabPage,
                                                              argument: {
                                                                'contestId':
                                                                    contestModel
                                                                        ?.data?[
                                                                            mainIndex]
                                                                        .data?[
                                                                            index]
                                                                        .sId,
                                                                'amount': int.parse(contestModel
                                                                        ?.data?[
                                                                            mainIndex]
                                                                        .data?[
                                                                            index]
                                                                        .entryFee ??
                                                                    ""),
                                                                'teamId': '',
                                                                'upcomingmatchModel':
                                                                    widget
                                                                        .upcomingMatchModel,
                                                                'mode': 'add'
                                                              });
                                                        } else {
                                                          showTopSnackBar(
                                                              context,
                                                              "You can Join With One team And You Already Join it.",
                                                              errorToast);
                                                        }
                                                      } else {
                                                        await context
                                                            .read<
                                                                ContestlistCubit>()
                                                            .calculateDiscount(
                                                                contestModel
                                                                        ?.data?[
                                                                            mainIndex]
                                                                        .data?[
                                                                            index]
                                                                        .sId ??
                                                                    '')
                                                            .then((onValue) {
                                                          if (onValue
                                                              .isNotEmpty) {
                                                            joinContestBottomSheet(
                                                                context,
                                                                state,
                                                                contestModel
                                                                        ?.data?[
                                                                            mainIndex]
                                                                        .data?[
                                                                            index]
                                                                        .entryFee ??
                                                                    '0',
                                                                contestModel
                                                                        ?.data?[
                                                                            mainIndex]
                                                                        .data?[
                                                                            index]
                                                                        .sId ??
                                                                    '',
                                                                [
                                                                  teamModel
                                                                          ?.data?[
                                                                              0]
                                                                          .sId ??
                                                                      ''
                                                                ],
                                                                widget.upcomingMatchModel
                                                                        .matchId ??
                                                                    '',
                                                                onValue);
                                                          }
                                                        });
                                                      }
                                                    } else {
                                                      await context
                                                          .read<
                                                              ContestlistCubit>()
                                                          .calculateDiscount(
                                                              contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .sId ??
                                                                  '')
                                                          .then((onValue) {
                                                        if (onValue
                                                            .isNotEmpty) {
                                                          joinContestBottomSheet(
                                                              context,
                                                              state,
                                                              contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .entryFee ??
                                                                  '0',
                                                              contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .sId ??
                                                                  '',
                                                              [
                                                                teamModel
                                                                        ?.data?[
                                                                            0]
                                                                        .sId ??
                                                                    ''
                                                              ],
                                                              widget.upcomingMatchModel
                                                                      .matchId ??
                                                                  '',
                                                              onValue);
                                                        }
                                                      });
                                                      /*joinContestBottomSheet(
                                                                context,state,
                                                                contestModel?.data?[mainIndex].data?[index]
                                                                    .entryFee ??
                                                                    '0',
                                                                contestModel
                                                                    ?.data?[mainIndex].data?[index].sId ??
                                                                    '',
                                                                [
                                                                  teamModel?.data?[0].sId ??
                                                                      ''
                                                                ],
                                                                widget.upcomingMatchModel
                                                                    .matchId ??
                                                                    '');*/
                                                    }
                                                  } else if (length > 1) {
                                                    if (checkJoinVisible(
                                                        contestModel
                                                                ?.data?[
                                                                    mainIndex]
                                                                .data?[index]
                                                                .sId ??
                                                            '',
                                                        perUserTeam,
                                                        teamModel?.data ??
                                                            [])) {
                                                      callNextScreen(context,
                                                          AppRoute.selectTeam,
                                                          argument: {
                                                            'upcomingMatchData':
                                                                widget
                                                                    .upcomingMatchModel,
                                                            'contestData':
                                                                contestModel
                                                                    ?.data?[
                                                                        mainIndex]
                                                                    .data?[index],
                                                            'isMultipleTeam':
                                                                perUserTeam > 1
                                                                    ? true
                                                                    : false,
                                                            'isFromPrivate':
                                                                false,
                                                          });
                                                    } else {
                                                      showTopSnackBar(
                                                          context,
                                                          "You can Join With One team And You Already Join it.",
                                                          errorToast);
                                                      // showToast("You can Join With One team And You Already Join it.", errorToast);
                                                    }
                                                  } else {
                                                    callNextScreen(
                                                        context,
                                                        AppRoute
                                                            .createTeamTabPage,
                                                        argument: {
                                                          'contestId':
                                                              contestModel
                                                                  ?.data?[
                                                                      mainIndex]
                                                                  .data?[index]
                                                                  .sId,
                                                          'amount': int.parse(
                                                              contestModel
                                                                      ?.data?[
                                                                          mainIndex]
                                                                      .data?[
                                                                          index]
                                                                      .entryFee ??
                                                                  ""),
                                                          'teamId': '',
                                                          'upcomingmatchModel':
                                                              widget
                                                                  .upcomingMatchModel,
                                                          'mode': 'add'
                                                        });
                                                  }
                                                },
                                                joinVisible: checkJoinVisible(
                                                    contestModel
                                                            ?.data?[mainIndex]
                                                            .data?[index]
                                                            .sId ??
                                                        '',
                                                    contestModel
                                                            ?.data?[mainIndex]
                                                            .data?[index]
                                                            .perUserTeams ??
                                                        0,
                                                    teamModel?.data ?? []),
                                                isFlexible: contestModel
                                                        ?.data?[mainIndex]
                                                        .data?[index]
                                                        .isFlexible ??
                                                    false,
                                              );
                                            }),
                                      ],
                                    ),
                                  );
                                })),
                              )
                            : Container(
                                margin: const EdgeInsets.fromLTRB(30, 0, 30, 0),
                                child: Column(
                                  children: [
                                    Expanded(
                                        flex: 1,
                                        child: Align(
                                          alignment: Alignment.bottomCenter,
                                          child: SvgPicture.asset(
                                            ImagePathConstant.noContestJoin,
                                            fit: BoxFit.contain,
                                          ),
                                        )),
                                    sb(35),
                                    Expanded(
                                      child: Column(
                                        children: [
                                          Text(
                                            textAlign: TextAlign.center,
                                            LocalizationService().getString(
                                                'noContestFound',
                                                StringConstant.noContestFound),
                                            style: TextThemeFile
                                                .activeText12Poppins(context),
                                          ),
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                              ),
                  ),
                ],
              ),
            ),
            floatingActionButtonLocation:
                FloatingActionButtonLocation.centerFloat,
            floatingActionButton: _isFabVisible
                ? Container(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
                    width: deviceWidth(context),
                    decoration: const BoxDecoration(color: transparent),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        InkWell(
                          onTap: () {
                            showModalBottomSheet(
                              backgroundColor: transparent,
                              isScrollControlled: true,
                              context: context,
                              builder: (BuildContext bContext) {
                                return ContestBottomSheet(
                                  onContestTypeTap: (index) {
                                    // print(index);
                                    pop(context);
                                    Scrollable.ensureVisible(
                                      _keys[index].currentContext!,
                                      duration:
                                          const Duration(milliseconds: 300),
                                      curve: Curves.easeInOut,
                                      alignment:
                                          0.0, // Scroll to the center (optional)
                                    );
                                  },
                                  contestTypeArray:
                                      contestModel?.contestTypeArray ?? [],
                                  upcomingMatchData: widget.upcomingMatchModel,
                                  createContestTap: () {
                                    if (aadharVerifyStatus == false) {
                                      pop(context);
                                      showTopSnackBar(
                                          context,
                                          "Please verify Aadhaar to access this section.",
                                          warnToast);
                                      Future.delayed(const Duration(seconds: 1),
                                          () async {
                                        callNextScreenThen(
                                            context, AppRoute.verifyDetails,
                                            (then) {
                                          callNextScreenAndClearStack(context,
                                              AppRoute.dashBoardViewPage,
                                              argument: {'index': 0});
                                        });
                                      });
                                    } else {
                                      callNextScreenThen(context,
                                          AppRoute.createContestViewPage,
                                          (then) {
                                        // pop(context);
                                        //  context.read<ContestlistCubit>().initialApiCall();
                                        context
                                            .read<ContestlistCubit>()
                                            .getContest(
                                                widget.upcomingMatchModel
                                                        .matchId ??
                                                    '',
                                                {});
                                      }, argument: {
                                        'upcomingMatchData':
                                            widget.upcomingMatchModel,
                                        'from': 1
                                      });
                                    }
                                  },
                                  joinContestTap: () {
                                    if (aadharVerifyStatus == false) {
                                      showTopSnackBar(
                                          context,
                                          "Please verify Aadhaar to access this section.",
                                          warnToast);
                                      Future.delayed(const Duration(seconds: 1),
                                          () async {
                                        callNextScreenThen(
                                            context, AppRoute.verifyDetails,
                                            (then) {
                                          callNextScreenAndClearStack(context,
                                              AppRoute.dashBoardViewPage,
                                              argument: {'index': 0});
                                        });
                                      });
                                    } else {
                                      callNextScreenThen(context,
                                          AppRoute.contestInviteCodeViewPage,
                                          (then) {
                                        context
                                            .read<ContestlistCubit>()
                                            .getContest(
                                                widget.upcomingMatchModel
                                                        .matchId ??
                                                    '',
                                                {});
                                      }, argument: {
                                        'upcomingMatchData':
                                            widget.upcomingMatchModel
                                      });
                                    }
                                  },
                                );
                              },
                            );
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            decoration: const BoxDecoration(
                                color: black,
                                borderRadius: BorderRadius.only(
                                    topLeft: Radius.circular(25),
                                    bottomLeft: Radius.circular(25))),
                            child: Row(
                              children: [
                                const Icon(
                                  Icons.emoji_events_outlined,
                                  color: white,
                                  size: 19,
                                ),
                                sbw(8),
                                Text(
                                    LocalizationService()
                                        .getString(
                                            'contest', StringConstant.contest)
                                        .toUpperCase(),
                                    style: TextThemeFile.white12w600Poppins(
                                        context))
                              ],
                            ),
                          ),
                        ),
                        sbw(1),
                        InkWell(
                          onTap: () async {
                            callNextScreen(context, AppRoute.createTeamTabPage,
                                argument: {
                                  'matchId': widget.upcomingMatchModel.matchId,
                                  'contestId': '',
                                  'teamId': '',
                                  'amount': 0,
                                  'upcomingmatchModel':
                                      widget.upcomingMatchModel,
                                  'mode': 'add'
                                });
                          },
                          child: Container(
                            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                            decoration: const BoxDecoration(
                                color: black,
                                borderRadius: BorderRadius.only(
                                    topRight: Radius.circular(25),
                                    bottomRight: Radius.circular(25))),
                            child: Row(
                              children: [
                                Container(
                                  decoration: BoxDecoration(
                                      borderRadius: BorderRadius.circular(25),
                                      border:
                                          Border.all(color: white, width: 2)),
                                  child: const Icon(
                                    Icons.add,
                                    color: white,
                                    size: 15,
                                  ),
                                ),
                                sbw(8),
                                Text(
                                  LocalizationService()
                                      .getString('createTeam',
                                          StringConstant.createTeam)
                                      .toUpperCase(),
                                  style:
                                      TextThemeFile.white12w600Poppins(context),
                                )
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  )
                : null,
          );
        },
      ),
    );
  }

  //refresh on scroll
  Future<void> _handleRefresh(BuildContext context) async {
    // Simulate network fetch or database query
    await Future.delayed(const Duration(seconds: 1));
    // Update the list of items and refresh the UI
    context.read<ContestlistCubit>().initialApiCall();
  }
}
