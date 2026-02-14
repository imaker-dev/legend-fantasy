import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:gradient_borders/box_borders/gradient_box_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_gradient_text.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/user_stats_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/drawer_repo.dart';
import 'package:fantasy_app/bloc_files/drawer_cubit/drawer_cubit.dart';

//ignore: must_be_immutable
class SkillScore extends StatelessWidget {
  dynamic userId;
  bool isFromProfile;
  SkillScore({super.key, required this.userId, required this.isFromProfile});
  DrawerRepo drawerRepo = DrawerRepo();
  UserStatsModel? userStatsModel;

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
                  DeveloperModeChecker.checkAndShowDialog(context);
                  DeveloperModeChecker.closeDialog(context);
                  //get DrawerAPI state
                  context.read<DrawerCubit>().api();
                }
                return Container(
                  decoration: BoxDecoration(
                      gradient: (state is DrawerLoading)
                          ? null
                          : LinearGradient(
                              begin: Alignment.bottomLeft,
                              end: Alignment.topRight,
                              colors: [
                                  skillScoreMainGradient1,
                                  skillScoreMainGradient2.withOpacity(0.5),
                                  skillScoreMainGradient3,
                                  skillScoreMainGradient4
                                ])),
                  child: (state is DrawerLoading)
                      ? Container(
                          decoration: const BoxDecoration(color: white),
                          width: deviceWidth(context),
                          alignment: Alignment.center,
                          child: showProgressBar(),
                        )
                      : Column(
                          children: [
                            Container(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(colors: [
                                  skillScoreGradient1.withOpacity(0.53),
                                  skillScoreGradient2.withOpacity(0.37)
                                ]),
                              ),
                              child: Container(
                                padding:
                                    const EdgeInsets.fromLTRB(16, 15, 16, 15),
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
                                        LocalizationService().getString(
                                            'skillScore',
                                            StringConstant.skillScore
                                                .toUpperCase()),
                                        style: TextThemeFile.white18BoldKunnari(
                                            context),
                                      ),
                                    )
                                  ],
                                ),
                              ),
                            ),
                            if (state is DrawerUserStatsLoaded) ...[
                              Expanded(
                                child: Container(
                                  width: deviceWidth(context),
                                  decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        skillScoreGradient1.withOpacity(0.53),
                                        skillScoreGradient2.withOpacity(0.37)
                                      ]),
                                      image: const DecorationImage(
                                        image: AssetImage(
                                            ImagePathConstant.skillScoreBg),
                                        filterQuality: FilterQuality.low,
                                        fit: BoxFit.contain,
                                      )),
                                  child: Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    crossAxisAlignment:
                                        CrossAxisAlignment.center,
                                    children: [
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            alignment: Alignment.center,
                                            margin: const EdgeInsets.fromLTRB(
                                                17, 21, 17, 1),
                                            padding: const EdgeInsets.fromLTRB(
                                                17, 3, 17, 3),
                                            decoration: BoxDecoration(
                                                color: blackBg,
                                                borderRadius:
                                                    BorderRadius.circular(10),
                                                border: const GradientBoxBorder(
                                                    gradient: LinearGradient(
                                                        colors: [
                                                      skillScoreGradient2,
                                                      skillScoreGradient1
                                                    ]))),
                                            child: Row(
                                              mainAxisSize: MainAxisSize.min,
                                              children: [
                                                //match PlayedCount
                                                Container(
                                                  padding:
                                                      const EdgeInsets.only(
                                                          right: 16),
                                                  child: CustomGradientText(
                                                      userStatsModel
                                                              ?.data?.average
                                                              ?.substring(
                                                                  0, 1) ??
                                                          '0',
                                                      style: TextThemeFile
                                                          .bold40Kunnari(
                                                              context),
                                                      gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                          colors: [
                                                            playerSkillGradient1
                                                                .withOpacity(
                                                                    0.43),
                                                            playerSkillGradient2
                                                          ])),
                                                ),
                                                Container(
                                                  width: 2,
                                                  height: 30,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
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
                                                      const EdgeInsets.only(
                                                          right: 16, left: 16),
                                                  child: CustomGradientText(
                                                      userStatsModel
                                                              ?.data?.average
                                                              ?.substring(
                                                                  1, 2) ??
                                                          '0',
                                                      style: TextThemeFile
                                                          .bold40Kunnari(
                                                              context),
                                                      gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                          colors: [
                                                            playerSkillGradient1
                                                                .withOpacity(
                                                                    0.43),
                                                            playerSkillGradient2
                                                          ])),
                                                ),
                                                Container(
                                                  width: 2,
                                                  height: 30,
                                                  alignment: Alignment.center,
                                                  decoration: BoxDecoration(
                                                      gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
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
                                                      const EdgeInsets.only(
                                                          left: 16),
                                                  child: CustomGradientText(
                                                      userStatsModel
                                                              ?.data?.average
                                                              ?.substring(
                                                                  2, 3) ??
                                                          '0',
                                                      style: TextThemeFile
                                                          .bold40Kunnari(
                                                              context),
                                                      gradient: LinearGradient(
                                                          begin:
                                                              Alignment.topLeft,
                                                          end: Alignment
                                                              .bottomRight,
                                                          colors: [
                                                            playerSkillGradient1
                                                                .withOpacity(
                                                                    0.43),
                                                            playerSkillGradient2
                                                          ])),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      sb(12),
                                      Row(
                                        mainAxisAlignment:
                                            MainAxisAlignment.center,
                                        children: [
                                          Container(
                                            width: deviceWidth(context) * 0.36,
                                            height:
                                                5, // Height of the progress bar
                                            decoration: BoxDecoration(
                                              borderRadius:
                                                  BorderRadius.circular(10),
                                              color:
                                                  white, // Background color of the progress bar
                                            ),
                                            child: Stack(
                                              children: [
                                                Container(
                                                  width: deviceWidth(context) *
                                                      0.36 *
                                                      (double.parse(userStatsModel
                                                                  ?.data
                                                                  ?.average ??
                                                              '0') /
                                                          1000),
                                                  // Dynamic width based on progress value
                                                  decoration: BoxDecoration(
                                                    gradient: LinearGradient(
                                                      colors: [
                                                        borderGradient1,
                                                        transparent
                                                            .withOpacity(1)
                                                      ], // Gradient colors
                                                      begin:
                                                          Alignment.centerLeft,
                                                      end:
                                                          Alignment.centerRight,
                                                    ),
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                            10),
                                                  ),
                                                ),
                                              ],
                                            ),
                                          ),
                                        ],
                                      ),
                                      Container(
                                        margin:
                                            const EdgeInsets.only(bottom: 49),
                                        width: deviceWidth(context) * 0.36,
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.spaceBetween,
                                          children: [
                                            Text(
                                              '0',
                                              style: TextThemeFile
                                                  .white18BoldKunnari(context),
                                            ),
                                            Text(
                                              '1000',
                                              style: TextThemeFile
                                                  .white18BoldKunnari(context),
                                            )
                                          ],
                                        ),
                                      ),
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
                                    margin: const EdgeInsets.only(
                                        top: 5, bottom: 16),
                                    padding: const EdgeInsets.fromLTRB(
                                        16, 11, 16, 11),
                                    color: lightWhite.withOpacity(0.16),
                                    child: Text(
                                      LocalizationService().getString(
                                          'sport', StringConstant.sport),
                                      style: TextThemeFile.white14w700Kunnari(
                                          context),
                                    )),
                              ),
                              Expanded(
                                  flex: 2,
                                  child: Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        skillScoreGradient1.withOpacity(0.53),
                                        skillScoreGradient2.withOpacity(0.37),
                                      ]),
                                    ),
                                    child: Container(
                                      decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                              begin: Alignment.topCenter,
                                              end: Alignment.bottomCenter,
                                              stops: const [
                                            0.4,
                                            0.62
                                          ],
                                              colors: [
                                            transparent,
                                            transparent.withOpacity(1),
                                          ])),
                                      child: SingleChildScrollView(
                                        child: Column(
                                          children: [
                                            SizedBox(
                                              width: deviceWidth(context),
                                              child: ListView.builder(
                                                shrinkWrap: true,
                                                physics:
                                                    const NeverScrollableScrollPhysics(),
                                                itemCount: userStatsModel?.data
                                                        ?.perSports?.length ??
                                                    0,
                                                itemBuilder: (context, index) {
                                                  return (userStatsModel
                                                                  ?.data
                                                                  ?.perSports
                                                                  ?.isNotEmpty ??
                                                              false) &&
                                                          (userStatsModel
                                                                  ?.data
                                                                  ?.perSports?[
                                                                      index]
                                                                  .skillScore !=
                                                              'NaN') &&
                                                          (userStatsModel
                                                                  ?.data
                                                                  ?.perSports?[
                                                                      index]
                                                                  .skillScore !=
                                                              '000')
                                                      ? InkWell(
                                                          overlayColor:
                                                              WidgetStateProperty
                                                                  .all(
                                                                      transparent),
                                                          onTap: () {
                                                            if (isFromProfile ==
                                                                true) {
                                                              callNextScreen(
                                                                  context,
                                                                  AppRoute
                                                                      .sportSkillScore,
                                                                  argument: {
                                                                    'sportId':
                                                                        int.parse(userStatsModel?.data?.perSports?[index].sportsType ??
                                                                                '0') -
                                                                            1,
                                                                    'sportName': userStatsModel
                                                                            ?.data
                                                                            ?.perSports?[index]
                                                                            .name ??
                                                                        '',
                                                                    'imageLink': userStatsModel
                                                                            ?.data
                                                                            ?.perSports?[index]
                                                                            .imageLink ??
                                                                        ''
                                                                  });
                                                            }
                                                          },
                                                          child: Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .fromLTRB(
                                                                    16,
                                                                    0,
                                                                    16,
                                                                    12),
                                                            decoration: BoxDecoration(
                                                                borderRadius:
                                                                    BorderRadius
                                                                        .circular(
                                                                            5),
                                                                border: GradientBoxBorder(
                                                                    gradient:
                                                                        LinearGradient(
                                                                            colors: [
                                                                      skillScoreGradient2
                                                                          .withOpacity(
                                                                              0.8),
                                                                      skillScoreGradient1
                                                                          .withOpacity(
                                                                              0.8)
                                                                    ]))),
                                                            child: Row(
                                                              children: [
                                                                Container(
                                                                    padding:
                                                                        const EdgeInsets.fromLTRB(
                                                                            10,
                                                                            12,
                                                                            12,
                                                                            12),
                                                                    decoration: BoxDecoration(
                                                                        borderRadius: const BorderRadius.only(
                                                                            topLeft: Radius.circular(
                                                                                4),
                                                                            bottomLeft: Radius.circular(
                                                                                4)),
                                                                        color: transparent.withOpacity(
                                                                            .6)),
                                                                    child: SvgPicture.network(userStatsModel
                                                                            ?.data
                                                                            ?.perSports?[index]
                                                                            .imageLink ??
                                                                        '') /*const Icon(Icons.sports_cricket,size: 24,color: white,)*/
                                                                    ),
                                                                Expanded(
                                                                    child:
                                                                        Container(
                                                                  padding: const EdgeInsets
                                                                      .only(
                                                                      left: 12,
                                                                      top: 14,
                                                                      bottom:
                                                                          14),
                                                                  decoration:
                                                                      BoxDecoration(
                                                                    color: transparent
                                                                        .withOpacity(
                                                                            .3),
                                                                    borderRadius: const BorderRadius
                                                                        .only(
                                                                        bottomRight:
                                                                            Radius.circular(
                                                                                5),
                                                                        topRight:
                                                                            Radius.circular(5)),
                                                                  ),
                                                                  child: Row(
                                                                    children: [
                                                                      Text(
                                                                        userStatsModel?.data?.perSports?[index].name ??
                                                                            '',
                                                                        style: TextThemeFile.white14MediumPoppins(
                                                                            context),
                                                                      ),
                                                                      Expanded(
                                                                        child:
                                                                            Container(
                                                                          margin: const EdgeInsets
                                                                              .fromLTRB(
                                                                              16,
                                                                              0,
                                                                              16,
                                                                              0),
                                                                          child:
                                                                              ClipRRect(
                                                                            borderRadius:
                                                                                BorderRadius.circular(20),
                                                                            child:
                                                                                LinearProgressIndicator(
                                                                              value: double.parse(userStatsModel?.data?.perSports?[index].skillScore ?? '0') / 1000,
                                                                              backgroundColor: lightRed,
                                                                              color: skillScoreMainGradient3,
                                                                              minHeight: 5,
                                                                            ),
                                                                          ),
                                                                        ),
                                                                      ),
                                                                      Container(
                                                                          padding: const EdgeInsets
                                                                              .only(
                                                                              right:
                                                                                  16),
                                                                          child:
                                                                              Text(
                                                                            userStatsModel?.data?.perSports?[index].skillScore?.substring(0, 3) ??
                                                                                '0',
                                                                            style:
                                                                                TextThemeFile.white14MediumPoppins(context),
                                                                          )),
                                                                    ],
                                                                  ),
                                                                ))
                                                              ],
                                                            ),
                                                          ),
                                                        )
                                                      : Container();
                                                },
                                              ),
                                            ),
                                            Container(
                                              width: deviceWidth(context),
                                              //height: deviceHeight(context)*0.5,
                                              decoration: BoxDecoration(
                                                gradient: LinearGradient(
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                    colors: [
                                                      transparent
                                                          .withOpacity(.6),
                                                      transparent
                                                          .withOpacity(.8),
                                                      transparent
                                                          .withOpacity(.8),
                                                      transparent.withOpacity(1)
                                                    ]),
                                              ),
                                              child: Column(
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .fromLTRB(16, 9, 16, 9),
                                                    decoration: BoxDecoration(
                                                        color: transparent
                                                            .withOpacity(0.25)),
                                                    child: Row(
                                                      children: [
                                                        SvgPicture.asset(
                                                          ImagePathConstant
                                                              .question,
                                                          colorFilter:
                                                              const ColorFilter
                                                                  .mode(
                                                                  white,
                                                                  BlendMode
                                                                      .srcIn),
                                                        ),
                                                        sbw(11),
                                                        Expanded(
                                                            child: Text(
                                                          LocalizationService().getString(
                                                              'howIsYourSkill',
                                                              StringConstant
                                                                  .howIsYourSkill
                                                                  .toUpperCase()),
                                                          style: TextThemeFile
                                                              .white14BoldKunnari(
                                                                  context),
                                                        ))
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .fromLTRB(
                                                        16, 25, 16, 20),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: getHeight(
                                                              6, context),
                                                          width: getWidth(
                                                              6, context),
                                                          margin:
                                                              const EdgeInsets
                                                                  .fromLTRB(
                                                                  4, 5, 4, 0),
                                                          decoration: BoxDecoration(
                                                              color: lightGrey,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                        ),
                                                        sbw(11),
                                                        Expanded(
                                                            child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'bestTeamJoined',
                                                                  StringConstant
                                                                      .bestTeamJoined),
                                                          style: TextThemeFile
                                                              .lightGrey13SemiBoldPoppins(
                                                                  context),
                                                        ))
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .fromLTRB(
                                                        16, 0, 16, 20),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: getHeight(
                                                              6, context),
                                                          width: getWidth(
                                                              6, context),
                                                          margin:
                                                              const EdgeInsets
                                                                  .fromLTRB(
                                                                  4, 5, 4, 0),
                                                          decoration: BoxDecoration(
                                                              color: lightGrey,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                        ),
                                                        sbw(11),
                                                        Expanded(
                                                            child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'itIsThenCompared',
                                                                  StringConstant
                                                                      .itIsThenCompared),
                                                          style: TextThemeFile
                                                              .lightGrey13SemiBoldPoppins(
                                                                  context),
                                                        ))
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    padding: const EdgeInsets
                                                        .fromLTRB(
                                                        16, 0, 16, 20),
                                                    child: Row(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      children: [
                                                        Container(
                                                          height: getHeight(
                                                              6, context),
                                                          width: getWidth(
                                                              6, context),
                                                          margin:
                                                              const EdgeInsets
                                                                  .fromLTRB(
                                                                  4, 5, 4, 0),
                                                          decoration: BoxDecoration(
                                                              color: lightGrey,
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          15)),
                                                        ),
                                                        sbw(11),
                                                        Expanded(
                                                            child: Text(
                                                          LocalizationService()
                                                              .getString(
                                                                  'last25Matches',
                                                                  StringConstant
                                                                      .last25Matches),
                                                          style: TextThemeFile
                                                              .lightGrey13SemiBoldPoppins(
                                                                  context),
                                                        ))
                                                      ],
                                                    ),
                                                  ),
                                                  Container(
                                                    alignment:
                                                        Alignment.centerLeft,
                                                    padding: const EdgeInsets
                                                        .fromLTRB(0, 10, 0, 0),
                                                    child: Container(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      padding: const EdgeInsets
                                                          .fromLTRB(
                                                          20, 35, 16, 20),
                                                      child: InkWell(
                                                        onTap: () {
                                                          callNextScreen(
                                                              context,
                                                              AppRoute.webView,
                                                              argument: {
                                                                'screenName':
                                                                    '19'
                                                              });
                                                        },
                                                        child: Container(
                                                            padding:
                                                                const EdgeInsets
                                                                    .fromLTRB(
                                                                    20,
                                                                    25,
                                                                    16,
                                                                    20),
                                                            child: Text(
                                                              LocalizationService().getString(
                                                                  'tapForLearnMore',
                                                                  StringConstant
                                                                      .tapForLearnMore),
                                                              style: TextThemeFile
                                                                  .darkRed12SemiBoldPoppins(
                                                                      context),
                                                            )),
                                                      ),
                                                    ),
                                                  ),
                                                ],
                                              ),
                                            )
                                          ],
                                        ),
                                      ),
                                    ),
                                  ))
                            ]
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
