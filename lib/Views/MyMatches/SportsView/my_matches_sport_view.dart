import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_my_match_card.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/joined_match_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/cricket_repo.dart';
import 'package:fantasy_app/bloc_files/home_bloc/cricket_bloc/cricket_cubit.dart';
import 'package:fantasy_app/main.dart';

class MyMatchesSportView extends StatefulWidget {
  final Map<String, dynamic> formData;
  final String screenType;

  const MyMatchesSportView(
      {super.key, required this.formData, required this.screenType});

  @override
  State<MyMatchesSportView> createState() => _MyMatchesSportViewState();
}

class _MyMatchesSportViewState extends State<MyMatchesSportView> {
  CricketRepo cricketRepo = CricketRepo();
  JoinedMatchModel? joinedMatchModel;
  final _scrollController = ScrollController();
  int page = 1;
  bool callApi = true;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CricketCubit(),
      child: BlocListener<CricketCubit, CricketState>(
        listener: (context, state) {
          if (state is CricketInitialApiCalling) {
            if (page == 1) {
              context.read<CricketCubit>().getJoinedMatches(
                  widget.formData, UpcomingMatchModel(), initialTab + 1);
            } else {
              Map<String, dynamic> formData = {};
              if (widget.screenType == StringConstant.upcoming) {
                formData = {
                  "state": const ["Scheduled"],
                  "sportId": widget.formData['sportId'],
                  "stateTitle": "",
                  "pageSize": StringConstant.pageSize,
                  "page": page
                };
              } else if (widget.screenType == StringConstant.live) {
                formData = {
                  "state": const ["Live"],
                  "sportId": widget.formData['sportId'],
                  if (initialTab != 1) "stateTitle": "Play Ongoing",
                  "pageSize": StringConstant.pageSize,
                  "page": page
                };
              } else if (widget.screenType == StringConstant.completed) {
                formData = {
                  "state": const ["Completed", "Cancelled"],
                  "sportId": widget.formData['sportId'],
                  "stateTitle": "",
                  "pageSize": StringConstant.pageSize,
                  "page": page
                };
              }
              context.read<CricketCubit>().getJoinedMoreMatches(formData);
            }
          }
          if (state is CricketError) {
            showTopSnackBar(context, state.error, errorToast);
            // showToast(state.error, errorToast);
          }
          if (state is CricketGetUpcomingMatchSucess) {
            if (page == 1 || joinedMatchModel == null) {
              joinedMatchModel = state.joinedMatchModel;
            } else {
              callApi = true;
              joinedMatchModel?.data?.addAll(state.joinedMatchModel.data ?? []);
            }
            // _scrollController.addListener(() {
            //   if (_scrollController.position.pixels == _scrollController.position.maxScrollExtent) {
            //     if(callApi){
            //       callApi=false;
            //       page++;
            //       context.read<CricketCubit>().initialApiCall();
            //     }
            //   }
            // });
          }
        },
        child: BlocBuilder<CricketCubit, CricketState>(
          builder: (context, state) {
            if (state is CricketInitial) {
              context.read<CricketCubit>().initialApiCall();
            }
            return (state is CricketNoInternetConnection)
                ? CustomNoConnection(
                    onTap: () {
                      context.read<CricketCubit>().initialApiCall();
                    },
                  )
                : ((state is CricketLoading) || (state is CricketInitial))
                    ? CustomLoaderSkeleton(
                        widget: Container(
                          // padding: EdgeInsets.all(4),
                          height: 150,
                          decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(16),
                              color: Colors.red.withOpacity(0.2)),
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
                    : (joinedMatchModel?.data?.isNotEmpty ?? true)
                        ? Container(
                            margin: const EdgeInsets.fromLTRB(0, 8, 0, 0),
                            child: RefreshIndicator(
                              onRefresh: () {
                                return _handleRefresh(context);
                              },
                              child: ListView.builder(
                                controller: _scrollController,
                                itemCount: joinedMatchModel?.data?.length ?? 0,
                                itemBuilder: (context, index) {
                                  String status = '';
                                  if (joinedMatchModel
                                          ?.data?[index].matchDetails?.state ==
                                      'Live') {
                                    status = StringConstant.live;
                                  } else if (joinedMatchModel
                                          ?.data?[index].matchDetails?.state ==
                                      'Upcoming') {
                                    status = StringConstant.upcoming;
                                  } else if (joinedMatchModel
                                          ?.data?[index].matchDetails?.state ==
                                      'Completed') {
                                    status = StringConstant.completed;
                                  } else if (joinedMatchModel
                                          ?.data?[index].matchDetails?.state ==
                                      'Cancelled') {
                                    status = StringConstant.abandoned;
                                  }

                                  return Container(
                                    margin: EdgeInsets.only(
                                        bottom:
                                            joinedMatchModel?.data?.length ==
                                                    index + 1
                                                ? 65
                                                : 0),
                                    child: CustomMyMatchCard(
                                      isLineUpExist: joinedMatchModel
                                              ?.data?[index]
                                              .matchDetails
                                              ?.lineUpExist ??
                                          false,
                                      matchName: joinedMatchModel?.data?[index]
                                              .matchDetails?.seriesName ??
                                          '',
                                      teamCount: joinedMatchModel
                                              ?.data?[index].joinedTeamsCount
                                              .toString() ??
                                          '0',
                                      contestCount: joinedMatchModel
                                              ?.data?[index].joinedContestsCount
                                              .toString() ??
                                          '0',
                                      wonAmount: joinedMatchModel
                                              ?.data![index].totalAmountWin
                                              .toString() ??
                                          '0',
                                      teamName1: joinedMatchModel?.data?[index]
                                              .matchDetails?.team1?.teamSName ??
                                          '',
                                      teamName2: joinedMatchModel?.data?[index]
                                              .matchDetails?.team2?.teamSName ??
                                          '',
                                      team1ImageUrl: joinedMatchModel
                                              ?.data?[index]
                                              .matchDetails
                                              ?.team1Image ??
                                          ImagePathConstant.networkImage2,
                                      team2ImageUrl: joinedMatchModel
                                              ?.data?[index]
                                              .matchDetails
                                              ?.team2Image ??
                                          ImagePathConstant.networkImage2,
                                      matchStatus: status,
                                      matchDateTime: formatDateToIST(int.parse(
                                          joinedMatchModel?.data?[index]
                                                  .matchDetails?.startDate ??
                                              '')),
                                      topBarColor: fillColor,
                                      margin: const EdgeInsets.fromLTRB(
                                          16, 8, 16, 8),
                                      bottomGradientColor1: white,
                                      bottomLineVisible: true,
                                      cardBorderColor: myMatchCardBg,
                                      cardBorderWidth: 2,
                                      cardWidth: deviceWidth(context),
                                      onTap: () async {
                                        if (widget.screenType ==
                                            StringConstant.upcoming) {
                                          String? balance =
                                              await AppPreference.getString(
                                                  StringConstant.balance);
                                          joinedContestCount = joinedMatchModel
                                                  ?.data?[index]
                                                  .joinedContestsCount ??
                                              0;
                                          joinedTeamCount = joinedMatchModel
                                                  ?.data?[index]
                                                  .joinedTeamsCount ??
                                              0;
                                          callNextScreenThen(context,
                                              AppRoute.contestTabViewPage,
                                              (then) {
                                            context
                                                .read<CricketCubit>()
                                                .initialApiCall();
                                          }, argument: {
                                            'balance': balance,
                                            'upcomingMatchModel':
                                                joinedMatchModel
                                                    ?.data?[index].matchDetails,
                                            'index': 0,
                                            'isOpenJoinContest': false
                                          });
                                        } else {
                                          callNextScreen(context,
                                              AppRoute.myMatchDetailsView1Page,
                                              argument: {
                                                'matchData': joinedMatchModel
                                                    ?.data?[index],
                                                'matchStatus': status,
                                              });
                                        }
                                      },
                                      startDate: joinedMatchModel?.data?[index]
                                              .matchDetails?.startDate ??
                                          '0',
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
                                    ),
                                  );
                                },
                              ),
                            ),
                          )
                        : Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Container(
                                  alignment: Alignment.bottomCenter,
                                  margin:
                                      const EdgeInsets.fromLTRB(53, 0, 53, 0),
                                  child: Text(
                                      LocalizationService().getString(
                                          'notJoinAnyContest',
                                          StringConstant.notJoinAnyContest),
                                      textAlign: TextAlign.center,
                                      style: TextThemeFile.black12Poppins(
                                          context))),
                              CustomButton(
                                title: LocalizationService()
                                    .getString('viewUpcomingMatches',
                                        StringConstant.viewUpcomingMatches)
                                    .toUpperCase(),
                                onPress: () {
                                  callNextScreenWithEnd(
                                      context, AppRoute.dashBoardViewPage,
                                      argument: {'index': 0});
                                },
                                padding:
                                    const EdgeInsets.fromLTRB(24, 12, 24, 12),
                                margin:
                                    const EdgeInsets.fromLTRB(16, 24, 16, 0),
                                bgColor: green,
                                //height: 55,
                                width: deviceWidth(context) * 0.7,
                                borderRadius: 25,
                                textStyle:
                                    TextThemeFile.white12BoldPoppins(context),
                              )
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
    context.read<CricketCubit>().getJoinedMatches(
        widget.formData, UpcomingMatchModel(), initialTab + 1);
  }
}
