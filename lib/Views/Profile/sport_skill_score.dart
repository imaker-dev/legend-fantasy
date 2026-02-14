import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_gradient_text.dart';
import 'package:fantasy_app/Custom/custom_loader_skeleton.dart';
import 'package:fantasy_app/Custom/custom_skill_score_recent_matches_card.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/sport_model.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';
import 'package:fantasy_app/main.dart';

//ignore: must_be_immutable
class SportSkillScore extends StatelessWidget {
  final int sportId;
  final String sportName;
  final String imageLink;

  SportSkillScore(
      {super.key,
      required this.sportId,
      required this.sportName,
      required this.imageLink});
  DrawerRepo drawerRepo = DrawerRepo();
  UserStatsModel? userStatsModel;
  String skillScore = '000';
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: black,
      body: SafeArea(
        child: BlocProvider(
          create: (context) => DrawerCubit(drawerRepo),
          child: BlocListener<DrawerCubit, DrawerState>(
            listener: (context, state) {
              if (state is DrawerAPI) {
                //userSkillScore api calling
                context.read<DrawerCubit>().userSkillScore(userId);
              }
              if (state is DrawerUserStatsLoaded) {
                //getting data from api success state
                SportData sp = state.userStatsModel.data?.perSports?.firstWhere(
                        (sport) =>
                            sport.sportsType == (sportId + 1).toString()) ??
                    SportData();
                skillScore = sp.skillScore ?? '000';
                userStatsModel = state.userStatsModel;
              }
              if (state is DrawerError) {
                //throws error message
                showTopSnackBar(context, state.error, errorToast);
              }
            },
            child: BlocBuilder<DrawerCubit, DrawerState>(
              builder: (context, state) {
                if (state is DrawerInitial) {
                  //get DrawerAPI state
                  context.read<DrawerCubit>().api();
                }
                return Container(
                  color: bodyBg,
                  child: Column(
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                              begin: Alignment.topLeft,
                              end: Alignment.bottomRight,
                              colors: [
                                skillScoreGradient1.withOpacity(0.53),
                                skillScoreGradient2.withOpacity(0.371)
                              ]),
                        ),
                        child: Container(
                          padding: const EdgeInsets.fromLTRB(16, 15, 16, 15),
                          decoration: BoxDecoration(
                              color: transparent.withOpacity(0.53)),
                          child: Row(
                            children: [
                              GestureDetector(
                                onTap: () {
                                  pop(context);
                                },
                                child: CircleAvatar(
                                  radius: 18,
                                  backgroundColor: transparent,
                                  child: SvgPicture.asset(
                                    ImagePathConstant.backArrow,
                                    colorFilter: const ColorFilter.mode(
                                        white, BlendMode.srcIn),
                                  ),
                                ),
                              ),
                              Container(
                                padding: const EdgeInsets.only(left: 16),
                                child: Text(
                                  sportName.toUpperCase(),
                                  style:
                                      TextThemeFile.white18BoldKunnari(context),
                                ),
                              )
                            ],
                          ),
                        ),
                      ),
                      Expanded(
                        child: Container(
                          width: deviceWidth(context),
                          decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                skillScoreGradient1.withOpacity(0.53),
                                skillScoreGradient2.withOpacity(0.37)
                              ]),
                              image: const DecorationImage(
                                image:
                                    AssetImage(ImagePathConstant.skillScoreBg),
                                filterQuality: FilterQuality.low,
                                fit: BoxFit.contain,
                              )),
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    alignment: Alignment.center,
                                    margin: const EdgeInsets.fromLTRB(
                                        17, 21, 17, 1),
                                    padding:
                                        const EdgeInsets.fromLTRB(17, 3, 17, 3),
                                    decoration: BoxDecoration(
                                        color: blackBg,
                                        borderRadius: BorderRadius.circular(10),
                                        border: const GradientBoxBorder(
                                            gradient: LinearGradient(colors: [
                                          skillScoreGradient2,
                                          skillScoreGradient1
                                        ]))),
                                    child: Row(
                                      mainAxisSize: MainAxisSize.min,
                                      children: [
                                        //match PlayedCount
                                        Container(
                                          padding:
                                              const EdgeInsets.only(right: 16),
                                          child: CustomGradientText(
                                              skillScore.substring(0, 1),
                                              style:
                                                  TextThemeFile.bold40Kunnari(
                                                      context),
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    playerSkillGradient1
                                                        .withOpacity(0.43),
                                                    playerSkillGradient2
                                                  ])),
                                        ),
                                        Container(
                                          width: 2,
                                          height: 30,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                dividerGradient1
                                                    .withOpacity(0.1),
                                                dividerGradient2,
                                                dividerGradient3
                                                    .withOpacity(0.1)
                                              ])),
                                        ),
                                        Container(
                                          padding: const EdgeInsets.only(
                                              right: 16, left: 16),
                                          child: CustomGradientText(
                                              skillScore.substring(1, 2),
                                              style:
                                                  TextThemeFile.bold40Kunnari(
                                                      context),
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    playerSkillGradient1
                                                        .withOpacity(0.43),
                                                    playerSkillGradient2
                                                  ])),
                                        ),
                                        Container(
                                          width: 2,
                                          height: 30,
                                          alignment: Alignment.center,
                                          decoration: BoxDecoration(
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                dividerGradient1
                                                    .withOpacity(0.1),
                                                dividerGradient2,
                                                dividerGradient3
                                                    .withOpacity(0.1)
                                              ])),
                                        ),
                                        Container(
                                          padding:
                                              const EdgeInsets.only(left: 16),
                                          child: CustomGradientText(
                                              skillScore.substring(2, 3),
                                              style:
                                                  TextThemeFile.bold40Kunnari(
                                                      context),
                                              gradient: LinearGradient(
                                                  begin: Alignment.topLeft,
                                                  end: Alignment.bottomRight,
                                                  colors: [
                                                    playerSkillGradient1
                                                        .withOpacity(0.43),
                                                    playerSkillGradient2
                                                  ])),
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                              Container(
                                  margin: const EdgeInsets.only(
                                      left: 16, right: 16, top: 22),
                                  child: Text(
                                    LocalizationService().getString(
                                        'skillScoreDetail',
                                        StringConstant.skillScoreDetail),
                                    textAlign: TextAlign.center,
                                    style: TextThemeFile.white13NormalPoppins(
                                        context),
                                  ))
                            ],
                          ),
                        ),
                      ),
                      Container(
                        width: deviceWidth(context),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(colors: [
                            skillScoreGradient1.withOpacity(0.53),
                            skillScoreGradient2.withOpacity(0.37)
                          ]),
                        ),
                        child: Container(
                            width: deviceWidth(context),
                            padding: const EdgeInsets.fromLTRB(16, 11, 16, 11),
                            color: transparent.withOpacity(0.16),
                            child: Row(
                              children: [
                                SvgPicture.network(
                                  imageLink,
                                  height: 24,
                                  width: 24,
                                ),
                                sbw(12),
                                Text(
                                  LocalizationService().getString(
                                      'recentMatches',
                                      StringConstant.recentMatches),
                                  style:
                                      TextThemeFile.white14w700Kunnari(context),
                                ),
                              ],
                            )),
                      ),
                      Expanded(
                          flex: 2,
                          child: Container(
                            decoration: BoxDecoration(
                              gradient: LinearGradient(colors: [
                                skillScoreGradient1.withOpacity(0.53),
                                skillScoreGradient2.withOpacity(0.37)
                              ]),
                            ),
                            child: Container(
                              width: deviceWidth(context),
                              padding:
                                  const EdgeInsets.fromLTRB(16, 20, 16, 20),
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                      transparent.withOpacity(.6),
                                      transparent.withOpacity(.8),
                                      transparent.withOpacity(.8),
                                      transparent.withOpacity(1)
                                    ]),
                              ),
                              child: (state is DrawerLoading)
                                  ? CustomLoaderSkeleton(
                                      padding: EdgeInsets.zero,
                                      widget: Container(
                                        padding: const EdgeInsets.only(
                                            left: 8,
                                            right: 8,
                                            top: 8,
                                            bottom: 8),
                                        decoration: BoxDecoration(
                                            color:
                                                devinderColor.withOpacity(0.5),
                                            borderRadius:
                                                BorderRadius.circular(8),
                                            border: Border.all(
                                                color: arrowBackground,
                                                width: 1.5)),
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Row(
                                              children: [
                                                Container(
                                                  height: 20,
                                                  width: 45,
                                                  color: lightGrey
                                                      .withOpacity(0.3),
                                                ),
                                                Expanded(child: Container()),
                                                Container(
                                                  height: 20,
                                                  width: deviceWidth(context) *
                                                      0.4,
                                                  color: lightGrey
                                                      .withOpacity(0.3),
                                                ),
                                              ],
                                            ),
                                            sb(8),
                                            Row(
                                              children: [
                                                Container(
                                                  height: 35,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                      shape: BoxShape.circle,
                                                      color: lightGrey
                                                          .withOpacity(0.3)),
                                                ),
                                                sbw(5),
                                                Container(
                                                  height: 15,
                                                  width: 25,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    color: lightGrey
                                                        .withOpacity(0.3),
                                                  ),
                                                ),
                                                sbw(5),
                                                Container(
                                                  height: 15,
                                                  width: 15,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    color: lightGrey
                                                        .withOpacity(0.3),
                                                  ),
                                                ),
                                                sbw(5),
                                                Container(
                                                  height: 35,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                    shape: BoxShape.circle,
                                                    color: lightGrey
                                                        .withOpacity(0.3),
                                                  ),
                                                ),
                                                sbw(5),
                                                Container(
                                                  height: 15,
                                                  width: 25,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    color: lightGrey
                                                        .withOpacity(0.3),
                                                  ),
                                                ),
                                                Expanded(child: Container()),
                                                Container(
                                                  height: 20,
                                                  width: 35,
                                                  decoration: BoxDecoration(
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            5),
                                                    color: lightGrey
                                                        .withOpacity(0.3),
                                                  ),
                                                )
                                              ],
                                            )
                                          ],
                                        ),
                                      ),
                                      listLength: 3)
                                  : ListView.builder(
                                      itemCount: userStatsModel
                                              ?.data?.recentMatches?.length ??
                                          0,
                                      itemBuilder: (context, index) {
                                        int currentSportId = userStatsModel
                                                ?.data
                                                ?.recentMatches?[index]
                                                .matchDetails
                                                ?.sportId ??
                                            1;
                                        return (sportId ==
                                                    (currentSportId - 1)) ||
                                                sportId == 0
                                            ? CustomSkillScoreRecentMatchesCard(
                                                recentMatches: userStatsModel
                                                            ?.data
                                                            ?.recentMatches?[
                                                        index] ??
                                                    RecentMatches())
                                            : const SizedBox();
                                      },
                                    ),
                            ),
                          ))
                    ],
                  ),
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
