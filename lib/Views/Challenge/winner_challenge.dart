import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Dashboard/home_tab_view.dart';
import 'package:fantasy_app/bloc_files/home_bloc/cricket_bloc/cricket_cubit.dart';
import 'package:fantasy_app/main.dart';

class WinnerChallenge extends StatefulWidget {
  final String userId;
  final String? groupChatId;

  const WinnerChallenge({
    super.key,
    required this.userId, this.groupChatId,
  });

  @override
  State<WinnerChallenge> createState() => _WinnerChallengeState();
}

class _WinnerChallengeState extends State<WinnerChallenge>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);
    _tabController = TabController(
        vsync: this,
        length: sportModel.data?.length ?? 0,
        initialIndex: sportTab);
    _tabController.addListener(handleTabChanges);
  }

  void handleTabChanges() {
    setState(() {
      sportTab=_tabController.index;
      initialTab=int.parse(sportModel.data?[_tabController.index].sportsType??'0')-1;
    });
  }

  @override
  Widget build(BuildContext context) {
    // print(userId);
    return DefaultTabController(
      length: sportModel.data?.length ?? 0,
      child: Scaffold(
        backgroundColor: white,
        appBar: PreferredSize(
            preferredSize: const Size.fromHeight(32),
            child: GradientAppBar(title:LocalizationService().getString('challenge',StringConstant.challenge).toUpperCase())),
        body: Column(
          children: [
            Container(
                decoration: const BoxDecoration(
                    gradient: LinearGradient(
                        end: Alignment.centerRight,
                        colors: [dashboardGradient1, dashboardGradient2],
                        stops: [0.2, 1.0])),
                child: HomeTabView(tabController: _tabController)),
            Expanded(
              child: TabBarView(
                  controller: _tabController,
                  children:
                      List.generate(sportModel.data?.length ?? 0, (index) {
                    return ChallengeSportView(
                      sportId: int.parse(sportModel.data?[index].sportsType ?? '0'),
                      userId: widget.userId,
                      groupChatId: widget.groupChatId,
                    );
                  })),
            )
          ],
        ),
      ),
    );
  }
}

class ChallengeSportView extends StatefulWidget {
  final int sportId;
  final String userId;
  final String? groupChatId;

  const ChallengeSportView({super.key, required this.sportId, required this.userId, this.groupChatId});

  @override
  State<ChallengeSportView> createState() => _ChallengeSportViewState();
}

class _ChallengeSportViewState extends State<ChallengeSportView> {
  final _scrollController = ScrollController();
  int page = 1;
  bool callApi = true;
  UpcomingMatchModel? upcomingMatchModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CricketCubit(),
      child: BlocListener<CricketCubit, CricketState>(
        listener: (context, state) {
          if (state is CricketInitialApiCalling) {
            if (page == 1) {
              if (widget.sportId == StringConstant.cricketSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.cricketSportId
                }, {
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.footballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.footballSportId
                }, {
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.basketballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.basketballSportId
                }, {
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.baseballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.baseballSportId
                }, {
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              }else if (widget.sportId == StringConstant.kabaddiSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.kabaddiSportId
                }, {
                  "sportId": StringConstant.kabaddiSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              }
            } else {
              if (widget.sportId == StringConstant.cricketSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.cricketSportId
                }, {
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, JoinedMatchModel());
              } else if (widget.sportId == StringConstant.footballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.footballSportId
                }, {
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, JoinedMatchModel());
              } else if (widget.sportId == StringConstant.basketballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.basketballSportId
                }, {
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, JoinedMatchModel());
              } else if (widget.sportId == StringConstant.baseballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.baseballSportId
                }, {
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, JoinedMatchModel());
              }else if (widget.sportId == StringConstant.kabaddiSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.kabaddiSportId
                }, {
                  "sportId": StringConstant.kabaddiSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, JoinedMatchModel());
              }
            }
          }
          if (state is CricketGetUpcomingMatchSucess) {
            if (upcomingMatchModel == null || page == 1) {
              // print('object');
              upcomingMatchModel = state.upcomingMatchModel;
            } else {
              upcomingMatchModel?.data
                  ?.addAll(state.upcomingMatchModel.data ?? []);
              callApi = true;
            }
            // print(upcomingMatchModel?.data?.length.toString());
            _scrollController.addListener(() {
              if (_scrollController.position.pixels ==
                  _scrollController.position.maxScrollExtent) {
                if (callApi) {
                  callApi = false;
                  page++;
                  context.read<CricketCubit>().initialApiCall();
                }
              }
            });
          }
          if (state is CricketError) {
            // if (kDebugMode) {
            //   print(state.error);
            // }
          }
        },
        child: BlocBuilder<CricketCubit, CricketState>(
          builder: (context, state) {
            if (state is CricketInitial) {
              context.read<CricketCubit>().initialApiCall();
            }
            return (state is CricketLoading)
                ? CustomLoaderSkeleton(
                widget: Container(
                  // padding: EdgeInsets.all(4),
                  height: 100,
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(16),
                      color: arrowBackground.withOpacity(0.2)),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                          height: 25,
                          decoration: const BoxDecoration(
                              color: devinderColor,
                              borderRadius: BorderRadius.only(
                                  topLeft: Radius.circular(16),
                                  topRight: Radius.circular(16)))),
                      sb(10),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(height: 15, width: deviceWidth(context) * 0.4, color: devinderColor,),
                          Container(height: 15, width: deviceWidth(context) * 0.4, color: devinderColor,),
                        ],
                      ),
                      Expanded(
                        child: Row(
                          children: [
                            sbw(10),
                            Container(height: 35, width: 35, color: devinderColor,),
                            Expanded(
                                child: Row(
                                  children: [
                                    sbw(10),
                                    Container(height: 25, width: 60, color: devinderColor,),
                                    Expanded(child: Container(
                                      alignment: Alignment.center,
                                    )),
                                    Container(height: 25, width: 60, color: devinderColor,),
                                    sbw(10),
                                  ],
                                )),
                            Container(height: 35, width: 35, color: devinderColor,),
                            sbw(10),
                          ],
                        ),
                      ),

                    ],
                  ),
                ),
                listLength: 10)
                : (upcomingMatchModel?.data?.isEmpty??true)
                ? Container(
              alignment: Alignment.center,
              margin: const EdgeInsets.fromLTRB(20, 0, 20, 0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Align(
                    alignment: Alignment.bottomCenter,
                    child: SvgPicture.asset(
                      ImagePathConstant.noResultFound,
                      fit: BoxFit.contain,
                    ),
                  ),
                  sb(35),
                  Text(  LocalizationService().getString('noUpcomingMatches',StringConstant.noUpcomingMatches),
                    textAlign: TextAlign.center,
                    style: TextThemeFile.black14BoldPoppins(context),
                  ),
                  sb(16)
                ],
              ),
            )
                : Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  color: white,
                  margin: const EdgeInsets.fromLTRB(16, 10, 16, 16),
                  child: Text( LocalizationService().getString('selectMatch',StringConstant.selectMatch),
                    style: TextThemeFile.blackBold20Kunnari(context),
                  ),
                ),
                Expanded(
                    child: RefreshIndicator(
                  onRefresh: () {
                    page = 1;
                    return _handleRefresh(context);
                  },
                  child:(state is CricketLoading)
                      ? CustomLoaderSkeleton(
                      widget: Container(
                        // padding: EdgeInsets.all(4),
                        height: 100,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: arrowBackground.withOpacity(0.2)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                                height: 25,
                                decoration: const BoxDecoration(
                                    color: devinderColor,
                                    borderRadius: BorderRadius.only(
                                        topLeft: Radius.circular(8),
                                        topRight: Radius.circular(8)))),
                            sb(10),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(height: 15, width: 60, color: devinderColor,),
                                Container(height: 15, width: 60, color: devinderColor,),
                              ],
                            ),
                            Expanded(
                              child: Row(
                                children: [
                                  sbw(10),
                                  Container(height: 35, width: 35, color: devinderColor,),
                                  Expanded(
                                      child: Row(
                                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                        children: [
                                          sbw(10),
                                          Container(height: 25, width: 60, color: devinderColor,),
                                          Container(height: 15,width: 35,color: devinderColor,),
                                          Container(height: 25, width: 60, color: devinderColor,),
                                          sbw(10),
                                        ],
                                      )),
                                  Container(height: 35, width: 35, color: devinderColor,),
                                  sbw(10),
                                ],
                              ),
                            ),
                            sb(8),

                          ],
                        ),
                      ),
                      separatorBuilderHeight:16,
                      listLength: 10)
                      : SingleChildScrollView(
                    padding: const EdgeInsets.only(bottom: 16),
                    controller: _scrollController,
                    child: ListView.builder(
                        itemCount: upcomingMatchModel?.data?.length ?? 0,
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Container(
                            margin: const EdgeInsets.only(
                                left: 16, right: 16, bottom: 16),
                            decoration: BoxDecoration(
                                color: white,
                                border: Border.all(
                                    color: arrowBackground, width: 1),
                                borderRadius: BorderRadius.circular(8),
                                boxShadow: <BoxShadow>[
                                  BoxShadow(
                                      color: transparent.withOpacity(0.15),
                                      blurRadius: 6.0,
                                      offset: const Offset(0, 2)),
                                ]),
                            child: InkWell(
                              onTap: () {
                                callNextScreen(context, AppRoute.createContestViewPage,
                                    argument: {'upcomingMatchData':upcomingMatchModel?.data?[index],'from':2,'challengeUserId':widget.userId,'groupChatId':widget.groupChatId});
                              },
                              overlayColor: WidgetStateColor.transparent,
                              child: Column(
                                children: [
                                  Container(
                                    padding: const EdgeInsets.only(
                                        left: 12, right: 12, top: 4, bottom: 4),
                                    width: deviceWidth(context),
                                    decoration: BoxDecoration(
                                        color: myMatchCardBottomBg3
                                            .withOpacity(0.3)),
                                    child: Text(
                                      upcomingMatchModel
                                              ?.data?[index].seriesName ??
                                          '',
                                      style: TextThemeFile
                                          .activeText14MediumPoppins(context),
                                    ),
                                  ),
                                  Container(
                                    padding: const EdgeInsets.only(
                                        top: 8, left: 12, right: 12, bottom: 10),
                                    child: Column(
                                      children: [
                                        Row(
                                          // mainAxisAlignment:
                                          //     MainAxisAlignment.spaceBetween,
                                          children: [
                                            Expanded(flex:1,
                                              child: Text(textAlign: TextAlign.start,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                upcomingMatchModel?.data?[index]
                                                        .team1?.teamName ??
                                                    '',
                                                style: TextThemeFile
                                                    .black10PoppinsRegularLogin(
                                                        context),
                                              ),
                                            ),
                                            Expanded(flex:1,
                                              child: Text(  textAlign: TextAlign.end,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                                upcomingMatchModel?.data?[index]
                                                        .team2?.teamName ??
                                                    '',
                                                style: TextThemeFile
                                                    .black10PoppinsRegularLogin(
                                                        context),
                                              ),
                                            )
                                          ],
                                        ),
                                        sb(5),
                                        Row(
                                          children: [
                                            Expanded(
                                              child: Row(
                                                children: [
                                                  ClipOval(
                                                    child: CachedNetworkImage(
                                                        imageUrl: upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team1Image ==
                                                                ''
                                                            ? ImagePathConstant
                                                                .teamDummyImage
                                                            : upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team1Image ??
                                                                ImagePathConstant
                                                                    .teamDummyImage,
                                                        fit: BoxFit.fill,
                                                        height: 30,
                                                        width: 30,
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Image.network(
                                                                ImagePathConstant
                                                                    .teamDummyImage)),
                                                  ),
                                                  sbw(8),
                                                  Text(
                                                    upcomingMatchModel
                                                            ?.data?[index]
                                                            .team1
                                                            ?.teamSName ??
                                                        '',
                                                    style: TextThemeFile
                                                        .black14SemiBold(
                                                            context),
                                                  )
                                                ],
                                              ),
                                            ),
                                            CustomTimer(
                                                startDate: upcomingMatchModel
                                                        ?.data?[index]
                                                        .startDate ??
                                                    '0',
                                                textStyle:
                                                    TextThemeFile.textRed14Bold(
                                                        context)),
                                            Expanded(
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment.end,
                                                children: [
                                                  Text(
                                                    upcomingMatchModel
                                                            ?.data?[index]
                                                            .team2
                                                            ?.teamSName ??
                                                        '',
                                                    style: TextThemeFile
                                                        .black14SemiBold(
                                                            context),
                                                  ),
                                                  sbw(8),
                                                  ClipOval(
                                                    child: CachedNetworkImage(
                                                        imageUrl: upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team2Image ==
                                                                ''
                                                            ? ImagePathConstant
                                                                .teamDummyImage
                                                            : upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team2Image ??
                                                                ImagePathConstant
                                                                    .teamDummyImage,
                                                        fit: BoxFit.fill,
                                                        height: 30,
                                                        width: 30,
                                                        errorWidget: (context,
                                                                url, error) =>
                                                            Image.network(
                                                                ImagePathConstant
                                                                    .teamDummyImage)),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  )
                                ],
                              ),
                            ),
                          );
                        }),
                  ),
                ))
              ],
            );
          },
        ),
      ),
    );
  }

  Future<void> _handleRefresh(BuildContext context) async {
    // Simulate network fetch or database query
    await Future.delayed(const Duration(seconds: 1));
    // Update the list of items and refresh the UI
    context.read<CricketCubit>().initialApiCall();
  }
}


