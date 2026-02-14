import 'dart:io';
import 'package:carousel_indicator/carousel_indicator.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_cache_manager/flutter_cache_manager.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl/intl.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_my_match_card.dart';
import 'package:fantasy_app/Custom/custom_new_upcoming_match.dart';
import 'package:fantasy_app/Custom/custom_switch.dart';
import 'package:fantasy_app/Custom/custom_t20_match_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/banner_model.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Model/user_details_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/cricket_repo.dart';
import 'package:fantasy_app/all_repo/notification_repo.dart';
import 'package:fantasy_app/bloc_files/dashboard/dashboard_cubit.dart';
import 'package:fantasy_app/bloc_files/home_bloc/cricket_bloc/cricket_cubit.dart';
import 'package:fantasy_app/main.dart';
import 'package:video_player/video_player.dart';

class CricketView extends StatefulWidget {
  final int sportId;
  const CricketView({super.key, required this.sportId});

  @override
  State<CricketView> createState() => _CricketViewState();
}

class _CricketViewState extends State<CricketView> {
  CricketRepo cricketRepo = CricketRepo();
  CricketCubit cricketCubit = CricketCubit();
  UpcomingMatchModel? upcomingMatchModel;
  UpcomingMatchModel? featuredUpcomingMatchModel;
  JoinedMatchModel? joinedMatchModel;
  int joinedMatchLength = 0;
  final _scrollController = ScrollController();
  int page = 1;
  bool callApi = true;
  NotificationRepo notificationRepo = NotificationRepo();
  UserDetailsModel? userDetailsModel;
  CarouselSliderController carouselSliderController =
      CarouselSliderController();
  int scrollIndex = 0;

  int _currentIndex = 0;
  Map<int, VideoPlayerController> videoControllers = {};
  // List<VideoPlayerController> videoControllers = [];
  @override
  void initState() {
    super.initState();
    getProfileScore();
    _initializeVideoControllers(); // Call to initialize video controllers
  }

  void getProfileScore() async {
    profileCompletePercentage =
        await AppPreference.getString(StringConstant.profileCompletePercentage);
  }

  bool isVideoInitialized = false; // Track if any video is initialized

  void _initializeVideoControllers() async {
    for (int i = 0; i < (bannerModel.data?.length ?? 0); i++) {
      var mediaItem = bannerModel.data![i];

      if (mediaItem.mediaType == 'video') {
        final fileInfo = await DefaultCacheManager()
            .getFileFromCache(mediaItem.bannerLink ?? "");

        String videoUrl;
        if (fileInfo != null) {
          videoUrl = fileInfo.file.path;
        } else {
          final file = await DefaultCacheManager()
              .getSingleFile(mediaItem.bannerLink ?? "");
          videoUrl = file.path;
        }

        final controller = VideoPlayerController.file(File(videoUrl));
        await controller.initialize(); // Wait for initialization to complete
        controller.setLooping(true);
        controller.setVolume(0);

        videoControllers[i] = controller;

        if (!isVideoInitialized) {
          isVideoInitialized = true;
          controller.play();
        }

        if (mounted) {
          setState(() {}); // Update UI only if still mounted
        }
      }
    }
  }

  @override
  void dispose() {
    // Clean up video controllers
    for (var controller in videoControllers.values) {
      controller.dispose();
    }
    videoControllers.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => cricketCubit,
      child: BlocListener<CricketCubit, CricketState>(
        listener: (context, state) {
          if (state is CricketInitialApiCalling) {
            if (page == 1) {
              if (widget.sportId == StringConstant.cricketSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.footballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.basketballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.baseballSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, widget.sportId);
              } else if (widget.sportId == StringConstant.kabaddiSportId) {
                context.read<CricketCubit>().getUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.kabaddiSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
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
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.cricketSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, joinedMatchModel ?? JoinedMatchModel());
              } else if (widget.sportId == StringConstant.footballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.footballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, joinedMatchModel ?? JoinedMatchModel());
              } else if (widget.sportId == StringConstant.basketballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.basketballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, joinedMatchModel ?? JoinedMatchModel());
              } else if (widget.sportId == StringConstant.baseballSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.baseballSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, joinedMatchModel ?? JoinedMatchModel());
              } else if (widget.sportId == StringConstant.kabaddiSportId) {
                context.read<CricketCubit>().getMoreUpcomingMatches({
                  "state": ["Scheduled", "Live", "Completed", "Cancelled"],
                  "sportId": StringConstant.kabaddiSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": 1
                }, {
                  "sportId": StringConstant.kabaddiSportId,
                  "pageSize": StringConstant.pageSize,
                  "page": page
                }, joinedMatchModel ?? JoinedMatchModel());
              }
            }
          }
          if (state is CricketGetUpcomingMatchSucess) {
            getProfileScore();
            if (upcomingMatchModel == null || page == 1) {
              upcomingMatchModel = state.upcomingMatchModel;
            } else {
              upcomingMatchModel?.data
                  ?.addAll(state.upcomingMatchModel.data ?? []);
              callApi = true;
            }
            joinedMatchLength = state.joinedMatchModel.data?.length ?? 0;
            featuredUpcomingMatchModel = state.featuredMatch;

            joinedMatchModel = state.joinedMatchModel;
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
          if (state is NotificationLoaded) {
            userDetailsModel = state.data;
            showTopSnackBar(
                context,
                userDetailsModel?.message ?? "Changed Notification preference",
                sucessToast);
          }
          if (state is NotificationCatchError) {
            showTopSnackBar(context, state.message, errorToast);
          }
          //throws error message
          if (state is CricketError) {
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<CricketCubit, CricketState>(
          builder: (context, state) {
            if (state is CricketInitial) {
              context.read<CricketCubit>().initialApiCall();
            }
            return state is CricketNoInternetConnection
                ? CustomNoConnection(
                    onTap: () {
                      context.read<CricketCubit>().initialApiCall();
                    },
                  )
                : (state is CricketLoading || state is CricketInitial)
                    ? CustomLoaderSkeleton(
                        widget: Container(
                          height: 150,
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
                              Expanded(
                                child: Row(
                                  children: [
                                    sbw(10),
                                    Container(
                                      height: 50,
                                      width: 50,
                                      color: devinderColor,
                                    ),
                                    Expanded(
                                        child: Row(
                                      children: [
                                        sbw(10),
                                        Container(
                                          height: 25,
                                          width: 60,
                                          color: devinderColor,
                                        ),
                                        Expanded(child: Container()),
                                        Container(
                                          height: 25,
                                          width: 60,
                                          color: devinderColor,
                                        ),
                                        sbw(10),
                                      ],
                                    )),
                                    Container(
                                      height: 50,
                                      width: 50,
                                      color: devinderColor,
                                    ),
                                    sbw(10),
                                  ],
                                ),
                              ),
                              sb(8),
                              dividerWithColor(devinderColor),
                              sb(8),
                              Container(
                                  height: 25,
                                  decoration: const BoxDecoration(
                                    color: devinderColor,
                                  )),
                              const SizedBox(
                                height: 10,
                                width: 10,
                              )
                            ],
                          ),
                        ),
                        listLength: 10)
                    : RefreshIndicator(
                        onRefresh: () {
                          page = 1;
                          return _handleRefresh(context);
                        },
                        child: (joinedMatchLength < 1 &&
                                (upcomingMatchModel?.data?.isEmpty ?? true) &&
                                (featuredUpcomingMatchModel?.data?.isEmpty ??
                                    true) &&
                                state is! CricketInitial)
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
                                    Text(
                                      LocalizationService().getString(
                                          'noUpcomingMatches',
                                          StringConstant.noUpcomingMatches),
                                      textAlign: TextAlign.center,
                                      style: TextThemeFile.black14BoldPoppins(
                                          context),
                                    ),
                                    sb(16)
                                  ],
                                ),
                              )
                            : SingleChildScrollView(
                                controller: _scrollController,
                                child: Column(children: [
                                  if (double.parse(profileCompletePercentage) <
                                      100) ...[
                                    InkWell(
                                      onTap: () {
                                        callNextScreenThen(
                                            context, AppRoute.pendingProfile,
                                            ((then) {
                                          context
                                              .read<CricketCubit>()
                                              .initialApiCall();
                                        }));
                                      },
                                      child: Container(
                                        margin: const EdgeInsets.only(
                                            top: 12, right: 16, left: 16),
                                        padding: const EdgeInsets.all(8),
                                        decoration: BoxDecoration(
                                          borderRadius:
                                              BorderRadius.circular(8),
                                          border: Border.all(
                                              color: arrowBackground, width: 1),
                                          gradient: const LinearGradient(
                                            colors: [
                                              pendingProfileGradient1,
                                              pendingProfileGradient2
                                            ],
                                            stops: [0, 1],
                                            begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,
                                          ),
                                        ),
                                        child: Row(
                                          children: [
                                            const Icon(
                                              Icons.verified_user_outlined,
                                              color: white,
                                              size: 24,
                                            ),
                                            sbw(10),
                                            Expanded(
                                                child: Column(
                                              crossAxisAlignment:
                                                  CrossAxisAlignment.start,
                                              children: [
                                                Text(
                                                  'Complete Your KYC $profileCompletePercentage%',
                                                  style: TextThemeFile
                                                      .white16SemiBoldPoppins(
                                                          context),
                                                ),
                                              ],
                                            )),
                                            const Icon(
                                              Icons.arrow_forward_ios,
                                              color: white,
                                              size: 22,
                                            )
                                          ],
                                        ),
                                      ),
                                    )
                                  ],
                                  _getFilteredBanners().isEmpty
                                      ? Container()
                                      : CarouselSlider.builder(
                                          itemCount:
                                              _getFilteredBanners().length,
                                          itemBuilder:
                                              (context, index, realIndex) {
                                            final mediaItem =
                                                _getFilteredBanners()[index];
                                            return Padding(
                                              padding: _getFilteredBanners()
                                                          .length ==
                                                      1
                                                  ? const EdgeInsets.fromLTRB(
                                                      16, 10, 16, 4)
                                                  : const EdgeInsets.fromLTRB(
                                                      4, 10, 4, 4),
                                              child: ClipRRect(
                                                borderRadius:
                                                    BorderRadius.circular(5.0),
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5.0),
                                                  ),
                                                  child: _buildMediaWidget(
                                                      mediaItem, index),
                                                ),
                                              ),
                                            );
                                          },
                                          options: CarouselOptions(
                                            scrollPhysics: _getFilteredBanners()
                                                        .length ==
                                                    1
                                                ? const NeverScrollableScrollPhysics()
                                                : const BouncingScrollPhysics(),
                                            viewportFraction:
                                                _getFilteredBanners().length ==
                                                        1
                                                    ? 1
                                                    : .95,
                                            // aspectRatio:16/4.8,
                                            height: 120,
                                            autoPlayInterval: Duration(
                                                milliseconds:
                                                    _getFilteredBanners()[
                                                            _currentIndex]
                                                        .scrollTime),
                                            autoPlay:
                                                _getFilteredBanners().length ==
                                                        1
                                                    ? false
                                                    : true,
                                            enlargeCenterPage: false,
                                            onPageChanged: (index, reason) {
                                              setState(() {
                                                // Handle video pause/play only if it's a video
                                                final previousMediaItem =
                                                    _getFilteredBanners()[
                                                        _currentIndex];
                                                if (previousMediaItem
                                                            .mediaType ==
                                                        'video' &&
                                                    _currentIndex <
                                                        videoControllers
                                                            .length) {
                                                  videoControllers[
                                                          _currentIndex]
                                                      ?.pause();
                                                }
                                                _currentIndex = index;
                                                final newMediaItem =
                                                    _getFilteredBanners()[
                                                        _currentIndex];
                                                if (newMediaItem.mediaType ==
                                                        'video' &&
                                                    _currentIndex <
                                                        videoControllers
                                                            .length) {
                                                  videoControllers[
                                                          _currentIndex]
                                                      ?.play();
                                                }
                                              });
                                            },
                                          ),
                                        ),
                                  _getFilteredBanners().length == 1
                                      ? Container()
                                      : Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: List.generate(
                                              _getFilteredBanners().length,
                                              (index) {
                                            return GestureDetector(
                                              onTap: () =>
                                                  _onCarouselTap(index),
                                              child: Container(
                                                width: 6.0,
                                                height: 6.0,
                                                margin:
                                                    const EdgeInsets.symmetric(
                                                        vertical: 8.0,
                                                        horizontal: 2.0),
                                                decoration: BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: _currentIndex == index
                                                      ? devinderColor
                                                      : devinderColor
                                                          .withOpacity(.5),
                                                ),
                                              ),
                                            );
                                          })),
                                  Padding(
                                    padding: const EdgeInsets.fromLTRB(
                                        16, 8, 16, 55),
                                    child: Column(
                                      children: [
                                        joinedMatchLength > 0
                                            ? Stack(
                                                children: [
                                                  aadharVerifyStatus == false
                                                      ? Container()
                                                      : Column(
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Expanded(
                                                                  child: Text(
                                                                    LocalizationService().getString(
                                                                        'myMatches',
                                                                        StringConstant
                                                                            .myMatches),
                                                                    style: TextThemeFile
                                                                        .blackBold20Kunnari(
                                                                            context),
                                                                  ),
                                                                ),
                                                                InkWell(
                                                                  onTap: () {
                                                                    context
                                                                        .read<
                                                                            DashboardCubit>()
                                                                        .updateIndex(
                                                                            1);
                                                                    callNextScreenWithEnd(
                                                                        context,
                                                                        AppRoute
                                                                            .dashBoardViewPage,
                                                                        argument: {
                                                                          'index':
                                                                              1
                                                                        });
                                                                  },
                                                                  child: Text(
                                                                    LocalizationService().getString(
                                                                        'viewAll',
                                                                        StringConstant
                                                                            .viewAll),
                                                                    style: TextThemeFile
                                                                        .activeText10Poppins(
                                                                            context),
                                                                  ),
                                                                ),
                                                                sbw(3),
                                                                Icon(
                                                                  Icons
                                                                      .arrow_forward_ios_outlined,
                                                                  size: getIconSize(
                                                                      14,
                                                                      context),
                                                                  color:
                                                                      activeText,
                                                                )
                                                              ],
                                                            ),
                                                            sb(8),
                                                            CarouselSlider(
                                                                items: List.generate(
                                                                    joinedMatchLength >
                                                                            5
                                                                        ? 5
                                                                        : joinedMatchModel?.data?.length ??
                                                                            0,
                                                                    (index) {
                                                                  String
                                                                      status =
                                                                      "";
                                                                  if ((joinedMatchModel
                                                                          ?.data?[
                                                                              index]
                                                                          .matchDetails
                                                                          ?.state ==
                                                                      "Live")) {
                                                                    status =
                                                                        StringConstant
                                                                            .live;
                                                                  } else if ((joinedMatchModel
                                                                          ?.data?[
                                                                              index]
                                                                          .matchDetails
                                                                          ?.state ==
                                                                      "Upcoming")) {
                                                                    status =
                                                                        StringConstant
                                                                            .upcoming;
                                                                  } else if ((joinedMatchModel
                                                                          ?.data?[
                                                                              index]
                                                                          .matchDetails
                                                                          ?.state ==
                                                                      "Completed")) {
                                                                    status =
                                                                        StringConstant
                                                                            .completed;
                                                                  } else if (joinedMatchModel
                                                                          ?.data?[
                                                                              index]
                                                                          .matchDetails
                                                                          ?.state ==
                                                                      'Cancelled') {
                                                                    status =
                                                                        StringConstant
                                                                            .abandoned;
                                                                  }
                                                                  return CustomMyMatchCard(
                                                                    cardWidth:
                                                                        deviceWidth(
                                                                            context),
                                                                    margin: const EdgeInsets
                                                                        .only(
                                                                        bottom:
                                                                            8,
                                                                        top: 4,
                                                                        right:
                                                                            8),
                                                                    matchName: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.seriesName ??
                                                                        '',
                                                                    teamCount: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .joinedTeamsCount
                                                                            .toString() ??
                                                                        '0',
                                                                    contestCount: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .joinedContestsCount
                                                                            .toString() ??
                                                                        '0',
                                                                    wonAmount: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .totalAmountWin
                                                                            .toString() ??
                                                                        '0',
                                                                    teamName1: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.team1
                                                                            ?.teamSName ??
                                                                        '',
                                                                    teamName2: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.team2
                                                                            ?.teamSName ??
                                                                        '',
                                                                    team1ImageUrl: joinedMatchModel
                                                                            ?.data?[
                                                                                index]
                                                                            .matchDetails
                                                                            ?.team1Image ??
                                                                        ImagePathConstant
                                                                            .networkImage2,
                                                                    team2ImageUrl: joinedMatchModel
                                                                            ?.data?[
                                                                                index]
                                                                            .matchDetails
                                                                            ?.team2Image ??
                                                                        ImagePathConstant
                                                                            .networkImage2,
                                                                    matchStatus:
                                                                        status,
                                                                    matchDateTime: formatDateToIST(int.parse(joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.startDate ??
                                                                        '0')),
                                                                    startDate: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.startDate ??
                                                                        '0',
                                                                    isLineUpExist: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.lineUpExist ??
                                                                        false,
                                                                    matchApiState: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.state ??
                                                                        '',
                                                                    matchApiStatus: joinedMatchModel
                                                                            ?.data?[index]
                                                                            .matchDetails
                                                                            ?.status ??
                                                                        '',
                                                                    onTap:
                                                                        () async {
                                                                      initialTab =
                                                                          widget.sportId -
                                                                              1;
                                                                      if (status ==
                                                                          StringConstant
                                                                              .live) {
                                                                        callNextScreen(
                                                                            context,
                                                                            AppRoute.myMatchDetailsView1Page,
                                                                            argument: {
                                                                              'matchData': joinedMatchModel?.data?[index],
                                                                              'matchStatus': StringConstant.live,
                                                                            });
                                                                      } else if (status ==
                                                                          StringConstant
                                                                              .upcoming) {
                                                                        String?
                                                                            balance =
                                                                            await AppPreference.getString(StringConstant.balance);
                                                                        joinedContestCount =
                                                                            joinedMatchModel?.data?[index].joinedContestsCount ??
                                                                                0;
                                                                        joinedTeamCount =
                                                                            joinedMatchModel?.data?[index].joinedTeamsCount ??
                                                                                0;
                                                                        callNextScreenThen(
                                                                            context,
                                                                            AppRoute.contestTabViewPage,
                                                                            (then) {
                                                                          context
                                                                              .read<CricketCubit>()
                                                                              .initialApiCall();
                                                                        }, argument: {
                                                                          'balance':
                                                                              balance,
                                                                          'upcomingMatchModel': joinedMatchModel
                                                                              ?.data?[index]
                                                                              .matchDetails,
                                                                          'isOpenJoinContest':
                                                                              false,
                                                                          'index':
                                                                              0,
                                                                        });
                                                                      } else if (status ==
                                                                              StringConstant
                                                                                  .completed ||
                                                                          status ==
                                                                              StringConstant.abandoned) {
                                                                        callNextScreen(
                                                                            context,
                                                                            AppRoute.myMatchDetailsView1Page,
                                                                            argument: {
                                                                              'matchData': joinedMatchModel?.data?[index],
                                                                              'matchStatus': status,
                                                                            });
                                                                      }
                                                                    },
                                                                  );
                                                                }),
                                                                options:
                                                                    CarouselOptions(
                                                                        height:
                                                                            155,
                                                                        viewportFraction:
                                                                            1.0,
                                                                        enlargeCenterPage:
                                                                            false,
                                                                        enableInfiniteScroll:
                                                                            false,
                                                                        onPageChanged:
                                                                            (index,
                                                                                p) {
                                                                          //print(index);
                                                                          setState(
                                                                              () {
                                                                            scrollIndex =
                                                                                index;
                                                                          });
                                                                        })),
                                                            joinedMatchLength ==
                                                                    1
                                                                ? Container()
                                                                : CarouselIndicator(
                                                                    color: devinderColor
                                                                        .withOpacity(
                                                                            .5),
                                                                    width: 6,
                                                                    animationDuration:
                                                                        0,
                                                                    activeColor:
                                                                        devinderColor,
                                                                    count: joinedMatchLength >
                                                                            5
                                                                        ? 5
                                                                        : joinedMatchModel?.data?.length ??
                                                                            0,
                                                                    index:
                                                                        scrollIndex,
                                                                  ),
                                                          ],
                                                        ),
                                                ],
                                              )
                                            : Container(),
                                        if (featuredUpcomingMatchModel
                                                ?.data?.isNotEmpty ??
                                            false) ...[
                                          Row(
                                            mainAxisAlignment:
                                                MainAxisAlignment.spaceBetween,
                                            children: [
                                              Text(
                                                featuredUpcomingMatchModel?.data
                                                        ?.first.seriesName ??
                                                    '',
                                                style: TextThemeFile
                                                    .blackBold20Kunnari(
                                                        context),
                                              ),
                                            ],
                                          ),
                                          Container(
                                            margin: const EdgeInsets.only(
                                                bottom: 8, top: 4),
                                            alignment: Alignment.centerLeft,
                                            child: SingleChildScrollView(
                                              physics:
                                                  const BouncingScrollPhysics(),
                                              scrollDirection: Axis.horizontal,
                                              child: Row(
                                                  children: List.generate(
                                                      featuredUpcomingMatchModel
                                                              ?.data?.length ??
                                                          0, (index) {
                                                return CustomT20MatchCard(
                                                  lengthOfList:
                                                      featuredUpcomingMatchModel
                                                          ?.data?.length,
                                                  team1CaptainImageUrl:
                                                      ImagePathConstant
                                                          .networkImage2,
                                                  team2CaptainImageUrl:
                                                      ImagePathConstant
                                                          .networkImage2,
                                                  team1ImageUrl:
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .team1Image ??
                                                          ImagePathConstant
                                                              .teamDummyImage,
                                                  team2ImageUrl:
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .team2Image ??
                                                          ImagePathConstant
                                                              .teamDummyImage,
                                                  team1Name:
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .team1
                                                              ?.teamSName ??
                                                          '',
                                                  team2Name:
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .team2
                                                              ?.teamSName ??
                                                          '',
                                                  megaPrice: formatToIndianCurrency(
                                                      int.parse(
                                                          featuredUpcomingMatchModel
                                                                  ?.data?[index]
                                                                  .largestTotalWinningAmount ??
                                                              '0')),
                                                  matchTime: convertToIST(int.parse(
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .startDate ??
                                                          '0')),
                                                  startDate:
                                                      featuredUpcomingMatchModel
                                                              ?.data?[index]
                                                              .startDate ??
                                                          '0',
                                                  onTap: () {
                                                    initialTab =
                                                        widget.sportId - 1;
                                                    joinedContestCount = 0;
                                                    joinedTeamCount = 0;
                                                    joinedContestCount =
                                                        featuredUpcomingMatchModel
                                                                ?.data?[index]
                                                                .joinedContestCounts ??
                                                            0;
                                                    joinedTeamCount =
                                                        featuredUpcomingMatchModel
                                                                ?.data?[index]
                                                                .joinedTeamsCounts ??
                                                            0;
                                                    callNextScreenThen(
                                                        context,
                                                        AppRoute
                                                            .contestTabViewPage,
                                                        (then) {
                                                      context
                                                          .read<CricketCubit>()
                                                          .initialApiCall();
                                                    }, argument: {
                                                      'upcomingMatchModel':
                                                          featuredUpcomingMatchModel
                                                              ?.data?[index],
                                                      'isOpenJoinContest':
                                                          false,
                                                      'index': 0,
                                                    });
                                                  },
                                                );
                                              })),
                                            ),
                                          ),
                                        ],
                                        if (upcomingMatchModel
                                                ?.data?.isNotEmpty ??
                                            false) ...[
                                          Container(
                                            alignment: Alignment.topLeft,
                                            margin: const EdgeInsets.only(
                                                bottom: 8, top: 4),
                                            child: Text(
                                              LocalizationService().getString(
                                                  "upcomingMatches",
                                                  StringConstant
                                                      .upcomingMatches),
                                              style: TextThemeFile
                                                  .blackBold20Kunnari(context),
                                            ),
                                          ),
                                          ListView.builder(
                                            physics:
                                                const NeverScrollableScrollPhysics(),
                                            shrinkWrap: true,
                                            itemCount: upcomingMatchModel
                                                    ?.data?.length ??
                                                0,
                                            itemBuilder: (context, index) {
                                              return (calculateTimeUntilMatchStart(
                                                          int.parse(
                                                              upcomingMatchModel
                                                                      ?.data?[
                                                                          index]
                                                                      .startDate ??
                                                                  '0')) !=
                                                      'Complete')
                                                  ? CustomNewUpcomingMatch(
                                                      seriesName:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .seriesName ??
                                                              '',
                                                      team1Name:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team1
                                                                  ?.teamSName ??
                                                              '',
                                                      team2Name:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team2
                                                                  ?.teamSName ??
                                                              '',
                                                      team1Image:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team1Image ??
                                                              ImagePathConstant
                                                                  .teamDummyImage,
                                                      team2Image:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team2Image ??
                                                              ImagePathConstant
                                                                  .teamDummyImage,
                                                      megaPrice: formatToIndianCurrency(
                                                          int.parse(
                                                              upcomingMatchModel
                                                                      ?.data?[
                                                                          index]
                                                                      .largestTotalWinningAmount ??
                                                                  '0')),
                                                      matchTime: convertToIST(
                                                          int.parse(
                                                              upcomingMatchModel
                                                                      ?.data?[
                                                                          index]
                                                                      .startDate ??
                                                                  '')),
                                                      onTap: () {
                                                        initialTab =
                                                            widget.sportId - 1;
                                                        joinedContestCount =
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .joinedContestCounts ??
                                                                0;
                                                        joinedTeamCount =
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .joinedTeamsCounts ??
                                                                0;
                                                        callNextScreenThen(
                                                            context,
                                                            AppRoute
                                                                .contestTabViewPage,
                                                            (then) {
                                                          context
                                                              .read<
                                                                  CricketCubit>()
                                                              .initialApiCall();
                                                        }, argument: {
                                                          'upcomingMatchModel':
                                                              upcomingMatchModel
                                                                      ?.data?[
                                                                  index],
                                                          'isOpenJoinContest':
                                                              false,
                                                          'index': 0,
                                                        });
                                                      },
                                                      isLineUpExist:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .lineUpExist ??
                                                              false,
                                                      startDate:
                                                          upcomingMatchModel
                                                              ?.data?[index]
                                                              .startDate,
                                                      team1Color:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team1
                                                                  ?.teamColor ??
                                                              teamDefaultColor,
                                                      team2Color:
                                                          upcomingMatchModel
                                                                  ?.data?[index]
                                                                  .team2
                                                                  ?.teamColor ??
                                                              teamDefaultColor,
                                                      onTapNotification: () {
                                                        bottomSheetHome(
                                                            context,
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team1
                                                                    ?.teamSName ??
                                                                '',
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .team2
                                                                    ?.teamSName ??
                                                                '',
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .seriesName ??
                                                                '',
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .toBeNotifiedMatch ??
                                                                false,
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .toBeNotifiedSeries ??
                                                                false,
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .matchId ??
                                                                "",
                                                            upcomingMatchModel
                                                                    ?.data?[
                                                                        index]
                                                                    .seriesId ??
                                                                "",
                                                            (bool newValue) {
                                                          setState(() {
                                                            // Update the match notification status in the model
                                                            upcomingMatchModel
                                                                    ?.data?[index]
                                                                    .toBeNotifiedMatch =
                                                                newValue;
                                                          });
                                                        }, (bool newValue) {
                                                          setState(() {
                                                            // Update the series notification status in the model
                                                            upcomingMatchModel
                                                                    ?.data?[index]
                                                                    .toBeNotifiedSeries =
                                                                newValue;
                                                          });
                                                        });
                                                      },
                                                      notificationIcon: (upcomingMatchModel
                                                                      ?.data?[
                                                                          index]
                                                                      .toBeNotifiedMatch ??
                                                                  false) ||
                                                              (upcomingMatchModel
                                                                      ?.data?[
                                                                          index]
                                                                      .toBeNotifiedSeries ??
                                                                  false)
                                                          ? ImagePathConstant
                                                              .notified
                                                          : ImagePathConstant
                                                              .notificationTimerImage,
                                                    )
                                                  : Container();
                                            },
                                          )
                                        ] else ...[
                                          Container(
                                            alignment: Alignment.center,
                                            margin: const EdgeInsets.fromLTRB(
                                                20, 55, 20, 0),
                                            child: Column(
                                              children: [
                                                Align(
                                                  alignment:
                                                      Alignment.bottomCenter,
                                                  child: SvgPicture.asset(
                                                    ImagePathConstant
                                                        .noResultFound,
                                                    fit: BoxFit.contain,
                                                  ),
                                                ),
                                                sb(35),
                                                Text(
                                                  LocalizationService().getString(
                                                      'noUpcomingMatches',
                                                      StringConstant
                                                          .noUpcomingMatches),
                                                  textAlign: TextAlign.center,
                                                  style: TextThemeFile
                                                      .black14BoldPoppins(
                                                          context),
                                                ),
                                                sb(16)
                                              ],
                                            ),
                                          ),
                                        ]
                                      ],
                                    ),
                                  ),
                                ])));
          },
        ),
      ),
    );
  }

  //bottomSheet notification active deActive
  void bottomSheetHome(
      BuildContext context,
      String team1Name,
      String team2Name,
      String matchName,
      bool isActiveMatch,
      bool isActiveSeries,
      dynamic matchId,
      dynamic seriesId,
      Function(bool) onMatchNotificationChanged,
      Function(bool) onSeriesNotificationChanged) {
    showModalBottomSheet(
      backgroundColor: white,
      isDismissible: true,
      context: context,
      builder: (BuildContext context) {
        return BlocProvider(
          create: (context) => CricketCubit(),
          child: StatefulBuilder(
              builder: (BuildContext context, StateSetter setState) {
            return Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 10, 12, 0),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      InkWell(
                          onTap: () {
                            pop(context);
                          },
                          child: const Icon(
                            Icons.clear,
                            size: 30,
                          )),
                      Expanded(
                        child: Text(
                          LocalizationService().getString(
                              'setReminder', StringConstant.setReminder),
                          style: TextThemeFile.black12SemiBoldPoppins(context),
                          textAlign: TextAlign.center,
                        ),
                      ),
                      const Icon(
                        Icons.clear,
                        size: 30,
                        color: transparent,
                      ),
                    ],
                  ),
                ),
                Text(
                  LocalizationService()
                      .getString('lineUpAnno', StringConstant.lineUpAnno),
                  style: TextThemeFile.activeText12Poppins(context),
                  textAlign: TextAlign.center,
                ),
                sb(5),
                divider(),
                Padding(
                  padding: const EdgeInsets.only(left: 16.0, right: 16),
                  child: Row(
                    children: [
                      Expanded(
                        child: RichText(
                          text: TextSpan(children: [
                            TextSpan(
                              text: 'Match - $team1Name',
                              style:
                                  TextThemeFile.black12SemiBoldPoppins(context),
                            ),
                            TextSpan(
                              text: ' vs ',
                              style: TextThemeFile.black10Bold(context),
                            ),
                            TextSpan(
                              text: team2Name,
                              style:
                                  TextThemeFile.black12SemiBoldPoppins(context),
                            ),
                          ]),
                        ),
                      ),
                      CustomSwitch(isActiveMatch, onChanged: (value) {
                        setState(() {
                          isActiveMatch = value;
                        });
                        onMatchNotificationChanged(value);
                        Map<String, dynamic> formData = {'matchId': matchId};
                        context.read<CricketCubit>().notificationReminder(
                            context, formData, page, widget.sportId);
                      })
                    ],
                  ),
                ),
                divider(),
                Padding(
                  padding:
                      const EdgeInsets.only(left: 16.0, right: 16, bottom: 10),
                  child: Row(
                    children: [
                      Expanded(
                        child: Text(
                          'Tour - $matchName',
                          style: TextThemeFile.black12SemiBoldPoppins(context),
                        ),
                      ),
                      CustomSwitch(
                        isActiveSeries,
                        onChanged: (value) {
                          setState(() {
                            isActiveSeries = value;
                            for (var match in upcomingMatchModel?.data ?? []) {
                              if (match.seriesId == seriesId) {
                                match.toBeNotifiedSeries = value;
                              }
                            }
                          });
                          onSeriesNotificationChanged(value);
                          Map<String, dynamic> formData = {
                            'seriesId': seriesId
                          };
                          context.read<CricketCubit>().notificationReminder(
                              context, formData, page, widget.sportId);
                        },
                      )
                    ],
                  ),
                ),
              ],
            );
          }),
        );
      },
    );
  }

  //refresh on scroll
  Future<void> _handleRefresh(BuildContext context) async {
    CacheManagerLocalData cache = CacheManagerLocalData();
    cache.removeCache();
    // Simulate network fetch or database query
    await Future.delayed(const Duration(seconds: 1));
    // Update the list of items and refresh the UI
    context.read<CricketCubit>().initialApiCall();
  }

  void _onCarouselTap(int index) {
    setState(() {
      if (videoControllers.containsKey(_currentIndex)) {
        videoControllers[_currentIndex]?.pause();
      }

      _currentIndex = index;

      if (videoControllers.containsKey(_currentIndex)) {
        videoControllers[_currentIndex]?.play();
        videoControllers[_currentIndex]?.setVolume(0);
      }
    });
  }

  // void _onCarouselTap(int index) {
  //   setState(() {
  //     // Pause the current video and play the tapped video
  //     videoControllers[_currentIndex].pause();
  //     _currentIndex = index;
  //     videoControllers[_currentIndex].play();
  //     videoControllers[_currentIndex].setVolume(0);
  //   });
  // }
  //banner widget
  Widget _buildMediaWidget(DataBanner mediaItem, int index) {
    if (mediaItem.mediaType == 'video') {
      final controller = videoControllers[index];

      if (controller != null && controller.value.isInitialized) {
        return SizedBox(
          width: deviceWidth(context),
          height: 120,
          child: VideoPlayer(controller),
        );
      } else {
        return const Center(child: CircularProgressIndicator());
      }
    } else {
      return Image.network(
        mediaItem.bannerLink.toString(),
        width: deviceWidth(context),
        height: 120,
        fit: BoxFit.cover,
      );
    }
  }

  // Widget _buildMediaWidget(DataBanner mediaItem, int index) {
  //
  //   if (mediaItem.mediaType == 'video') {
  //     // Ensure the controller exists and is initialized before accessing it
  //     final controller = videoControllers.length > index ? videoControllers[index] : null;
  //     return controller?.value.isInitialized ?? false
  //         ? SizedBox(
  //       width: deviceWidth(context),
  //       height: 120,
  //       child: VideoPlayer(controller!),
  //     )
  //         : const Center(child: CircularProgressIndicator());
  //   } else if (mediaItem.mediaType == 'image') {
  //     return Image.network(
  //       mediaItem.bannerLink.toString(),
  //       width: deviceWidth(context),
  //       height: 120,
  //       fit: BoxFit.cover,
  //     );
  //   } else if (mediaItem.mediaType == 'gif') {
  //     return Image.network(
  //       mediaItem.bannerLink.toString(),
  //       fit: BoxFit.cover,
  //       height: 120,
  //     );
  //   } else {
  //     return const Center(child: Text('Unsupported media type'));
  //   }
  // }
  List<DataBanner> _getFilteredBanners() {
    // Filter the banners based on the sportId
    return bannerModel.data
            ?.where((banner) =>
                banner.sportsId == widget.sportId || banner.sportsId == 0)
            .toList() ??
        [];
  }
}

//convert in IST date time
String convertToIST(int startDate) {
  try {
    DateTime gmtDateTime =
        DateTime.fromMillisecondsSinceEpoch(startDate, isUtc: true);
    DateTime istDateTime =
        gmtDateTime.add(const Duration(hours: 5, minutes: 30));
    String formattedISTTime = DateFormat('hh:mm a').format(istDateTime);
    return formattedISTTime;
  } catch (e) {
    return '';
  }
}
