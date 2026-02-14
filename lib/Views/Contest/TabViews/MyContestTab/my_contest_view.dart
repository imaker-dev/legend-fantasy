import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_my_join_contest_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Model/team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Contest/contest_tab_view.dart';
import 'package:fantasy_app/all_repo/contest_repo/contest_list_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/mycontest_bloc/my_contest_cubit.dart';

class MyContestView extends StatefulWidget {
  final UpcomingMatchData? upcomingMatchModel;
  final TabController? tabController;
  const MyContestView(
      {super.key, required this.upcomingMatchModel, this.tabController});

  @override
  State<MyContestView> createState() => _MyContestViewState();
}

class _MyContestViewState extends State<MyContestView> {
  ContestListRepo contestlistRepo = ContestListRepo();

  MySubscribeContestModel? mySubscribeContestModel;

  TeamModel? teamModel;
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyContestCubit(contestlistRepo),
      child: BlocListener<MyContestCubit, MyContestState>(
        listener: (context, state) {
          if (state is MyContestApiCalling) {
            context
                .read<MyContestCubit>()
                .getJoinedContest(widget.upcomingMatchModel?.matchId ?? '');
          }
          if (state is MyContestSucess) {
            mySubscribeContestModel = state.mySucbScribContestModel;
            joinedContestCount = mySubscribeContestModel?.data?.length ?? 0;
            teamModel = state.teamModel;
            joinedTeamCount = teamModel?.data?.length ?? 0;
          }
          if (state is MyContestFailure) {
            // if (kDebugMode) {
            //   print((state.error));
            // }
          }
        },
        child: BlocBuilder<MyContestCubit, MyContestState>(
          builder: (context, state) {
            if (state is MyContestInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<MyContestCubit>().callAPI();
            }
            return Container(
              margin: const EdgeInsets.only(top: 20),
              child: (state is MyContestLoading)
                  ? CustomLoaderSkeleton(
                      widget: Container(
                        // padding: EdgeInsets.all(4),
                        height: 200,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                            color: white.withOpacity(0.5)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              margin: const EdgeInsets.only(left: 10, top: 4),
                              height: 20,
                              width: 100,
                              color: devinderColor,
                            ),
                            sb(2),
                            Expanded(
                              child: Row(
                                children: [
                                  sbw(10),
                                  Container(
                                    height: 30,
                                    width: 150,
                                    color: devinderColor,
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding:
                                  const EdgeInsets.only(left: 10.0, right: 10),
                              child: Container(
                                padding:
                                    const EdgeInsets.only(top: 3, bottom: 3),
                                decoration:
                                    const BoxDecoration(color: devinderColor),
                              ),
                            ),
                            Container(
                              margin: const EdgeInsets.only(
                                  left: 10, right: 10, top: 4, bottom: 4),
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
                                )),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Container(
                                  margin:
                                      const EdgeInsets.only(left: 10, top: 4),
                                  height: 20,
                                  width: 150,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    color: devinderColor,
                                  ),
                                ),
                                Container(
                                  margin:
                                      const EdgeInsets.only(right: 10, top: 4),
                                  height: 20,
                                  width: 20,
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(3),
                                    color: devinderColor,
                                  ),
                                ),
                              ],
                            ),
                            Container(
                              margin: const EdgeInsets.only(left: 10, top: 4),
                              height: 20,
                              width: 20,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(3),
                                color: devinderColor,
                              ),
                            ),
                            sb(10)
                          ],
                        ),
                      ),
                      listLength: 10)
                  : (mySubscribeContestModel?.data?.isNotEmpty ?? false)
                      ? ListView.builder(
                          itemCount: mySubscribeContestModel?.data?.length ?? 0,
                          itemBuilder: (context, index) {
                            return CustomMyJoinContestCard(
                              isPrivateContest: mySubscribeContestModel
                                      ?.data?[index]
                                      .contest
                                      ?.IsPrivateContest ??
                                  false,
                              shareTap: () {
                                callNextScreen(
                                    context, AppRoute.privateContestShare,
                                    argument: {
                                      'contestData': mySubscribeContestModel
                                              ?.data?[index].contest ??
                                          ContestData(perUserTeams: 0),
                                      'upcomingMatchData':
                                          mySubscribeContestModel
                                                  ?.upcomingMatchData ??
                                              UpcomingMatchData(),
                                      'from': 'contest'
                                    });
                              },
                              onTap: () {
                                callNextScreenWithEnd(
                                    context, AppRoute.contestDetailPage,
                                    argument: {
                                      'upcomingMatchModel':
                                          widget.upcomingMatchModel,
                                      'contestModel': mySubscribeContestModel
                                          ?.data?[index].contest,
                                      'fromIndex': 1
                                    });
                                /*callNextScreen(
                                    context, AppRoute.contestDetailPage,
                                    argument: {
                                      'upcomingMatchModel': widget.upcomingMatchModel,
                                      'contestModel': mySubscribeContestModel?.data?[index].contest,
                                    });*/
                              },
                              winningPercentage: mySubscribeContestModel
                                      ?.data?[index]
                                      .contest
                                      ?.winnersPercentage ??
                                  '0',
                              upToCount: mySubscribeContestModel
                                      ?.data?[index].contest?.perUserTeams
                                      .toString() ??
                                  '0',
                              winningPrice: formatToIndianCurrency(int.parse(
                                  mySubscribeContestModel?.data?[index].contest
                                          ?.firstWinningAmount ??
                                      '0')),
                              contestTeamCount:
                                  '${mySubscribeContestModel?.data?[index].userTeams?.length}',
                              teamList: mySubscribeContestModel
                                      ?.data?[index].userTeams ??
                                  [],
                              upcomingMatchModel: widget.upcomingMatchModel ??
                                  UpcomingMatchData(),
                              contestData: mySubscribeContestModel
                                      ?.data?[index].contest ??
                                  ContestData(perUserTeams: 0),
                              userCreatedTeamLength:
                                  teamModel?.data?.length ?? 0,
                              isFlexible: mySubscribeContestModel
                                      ?.data?[index].contest?.isFlexible ??
                                  false,
                              switchTeamTap: (teamData) {
                                callNextScreenThen(context, AppRoute.switchTeam,
                                    (then) {
                                  if (then != null) {
                                    context.read<MyContestCubit>().callAPI();
                                  }
                                }, argument: {
                                  "upcomingMatchData":
                                      widget.upcomingMatchModel,
                                  "contestId": mySubscribeContestModel
                                          ?.data?[index].contest?.sId ??
                                      '',
                                  "currentTeamData": teamData
                                });
                              },
                            );
                          },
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
                                          'noContestJoined',
                                          StringConstant.noContestJoined),
                                      style: TextThemeFile.activeText12Poppins(
                                          context),
                                    ),
                                    CustomButton(
                                        margin: const EdgeInsets.only(top: 20),
                                        padding: const EdgeInsets.fromLTRB(
                                            19, 10, 19, 10),
                                        width: deviceWidth(context) * 0.45,
                                        title: LocalizationService()
                                            .getString('joinAContest',
                                                StringConstant.joinAContest)
                                            .toUpperCase(),
                                        onPress: () {
                                          widget.tabController?.animateTo(0);
                                        },
                                        bgColor: green,
                                        borderRadius: 4,
                                        textStyle:
                                            TextThemeFile.white14Bold(context)),
                                  ],
                                ),
                              )
                            ],
                          ),
                        ),
            );
          },
        ),
      ),
    );
  }
}
