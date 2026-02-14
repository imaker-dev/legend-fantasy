import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_guru_team_card.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/guru_team_model.dart';
import 'package:fantasy_app/Model/upcoming_match_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/contest_repo/my_team_repo.dart';
import 'package:fantasy_app/bloc_files/contest_bloc/myteam_bloc/myteam_cubit.dart';

class GuruStatsView extends StatefulWidget {
  final UpcomingMatchData upcomingMatchData;

  const GuruStatsView({
    super.key,
    required this.upcomingMatchData,
  });

  @override
  State<GuruStatsView> createState() => _GuruStatsViewState();
}

class _GuruStatsViewState extends State<GuruStatsView> {
  MyTeamRepo myteamRepo = MyTeamRepo();

  GuruTeamModel? guruTeamModel;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MyteamCubit(myteamRepo),
      child: BlocListener<MyteamCubit, MyteamState>(
        listener: (context, state) {
          if (state is MyteamApiCalling) {
            context
                .read<MyteamCubit>()
                .getGuruTeam(widget.upcomingMatchData.matchId ?? '');
          }
          if (state is MyteamGuruTeamSucess) {
            guruTeamModel = state.guruTeamModel;
          }
          if (state is MyteamFailure) {
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<MyteamCubit, MyteamState>(
          builder: (context, state) {
            if (state is MyteamInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              context.read<MyteamCubit>().callApi();
            }
            return Container(
              margin: const EdgeInsets.only(top: 16, bottom: 16),
              child: Column(
                children: [
                  Expanded(
                    child: (state is MyteamLoading)
                        ? CustomLoaderSkeleton(
                            widget: Container(
                              // padding: EdgeInsets.all(4),
                              height: 180,
                              decoration: BoxDecoration(
                                  border: Border.all(
                                      color: lightGrey.withOpacity(0.5),
                                      width: 1),
                                  color: arrowBackground.withOpacity(0.1)),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  sb(10),
                                  Row(
                                    children: [
                                      sbw(10),
                                      Container(
                                        height: 50,
                                        width: 50,
                                        decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: devinderColor,
                                        ),
                                      ),
                                      sbw(10),
                                      Expanded(
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 20,
                                              width: 50,
                                              decoration: const BoxDecoration(
                                                color: devinderColor,
                                              ),
                                            ),
                                            Container(
                                              height: 20,
                                              width: 50,
                                              decoration: const BoxDecoration(
                                                color: devinderColor,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      sbw(10),
                                    ],
                                  ),
                                  sb(8),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        left: 16, right: 16),
                                    padding:
                                        const EdgeInsets.fromLTRB(16, 5, 16, 5),
                                    decoration: BoxDecoration(
                                        color: arrowBackground.withOpacity(0.3),
                                        border: Border.all(
                                            color: arrowBackground, width: 1),
                                        borderRadius: BorderRadius.circular(8)),
                                    child: Column(
                                      children: [
                                        Row(
                                          children: [
                                            Expanded(
                                                child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.start,
                                              children: [
                                                Container(
                                                  height: 35,
                                                  width: 35,
                                                  color: devinderColor,
                                                ),
                                                sbw(15),
                                                Container(
                                                  height: 35,
                                                  width: 35,
                                                  color: devinderColor,
                                                ),
                                              ],
                                            )),
                                            Expanded(
                                                child: Row(
                                              mainAxisAlignment:
                                                  MainAxisAlignment.end,
                                              children: [
                                                Column(
                                                  children: [
                                                    Container(
                                                      height: 20,
                                                      width: 40,
                                                      color: devinderColor,
                                                    ),
                                                    sb(10),
                                                    Container(
                                                      height: 20,
                                                      width: 20,
                                                      color: devinderColor,
                                                    ),
                                                  ],
                                                ),
                                                sbw(10),
                                                Column(
                                                  children: [
                                                    Container(
                                                      height: 20,
                                                      width: 40,
                                                      color: devinderColor,
                                                    ),
                                                    sb(10),
                                                    Container(
                                                      height: 20,
                                                      width: 20,
                                                      color: devinderColor,
                                                    ),
                                                  ],
                                                ),
                                              ],
                                            )),
                                          ],
                                        ),
                                        sb(15),
                                        Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Container(
                                              height: 15,
                                              width: 65,
                                              color: devinderColor,
                                            ),
                                            Container(
                                              height: 15,
                                              width: 65,
                                              decoration: BoxDecoration(
                                                  color: devinderColor,
                                                  borderRadius:
                                                      BorderRadius.circular(8)),
                                            )
                                          ],
                                        )
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            listLength: 10)
                        : (guruTeamModel?.data?.isNotEmpty ?? false)
                            ? ListView.builder(
                                itemCount: guruTeamModel?.data?.length ?? 0,
                                itemBuilder: (context, index) {
                                  return CustomGuruTeamCard(
                                    guruTeamData: guruTeamModel?.data?[index] ??
                                        GuruTeamData(),
                                    upcomingMatchData: widget.upcomingMatchData,
                                  );
                                },
                              )
                            : Container(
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
                                          'noExpertTeam',
                                          StringConstant.noExpertTeam),
                                      textAlign: TextAlign.center,
                                      style: TextThemeFile.black14BoldPoppins(
                                          context),
                                    ),
                                    sb(16)
                                  ],
                                ),
                              ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
