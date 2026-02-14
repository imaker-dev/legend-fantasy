import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_gradient_text.dart';
import 'package:fantasy_app/Custom/custom_player_match_stats_card.dart';
import 'package:fantasy_app/Custom/custom_points_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/player_model.dart';
import 'package:fantasy_app/Model/player_stats_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/all_repo/player_stats_repo.dart';
import 'package:fantasy_app/bloc_files/player_stats_bloc/player_stats_cubit.dart';
import 'package:fantasy_app/main.dart';

//ignore: must_be_immutable
class PlayerInfo extends StatelessWidget {
  final Players player;
  final String matchId;
  final bool playerFullInfo;
  final String teamId;
  final dynamic sportId;

  PlayerInfo(
      {super.key,
      required this.player,
      required this.matchId,
      required this.playerFullInfo,
      required this.teamId,
      required this.sportId});

  PlayerStatsModel? playerStatsModel;
  PlayerStatsRepo playerStatsRepo = PlayerStatsRepo();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(40),
        child: GradientAppBar(
          title: '',
          titleSpacing: 10,
          titleWidget: Text(
            LocalizationService()
                .getString('playerInfo', StringConstant.playerInfo),
            style: TextThemeFile.white14SemiBoldPoppins(context),
          ),
          leadingIcon: const Icon(
            Icons.close,
            color: white,
            size: 28,
          ),
        ),
      ),
      body: BlocProvider(
        create: (context) => PlayerStatsCubit(playerStatsRepo),
        child: BlocListener<PlayerStatsCubit, PlayerStatsState>(
          listener: (context, state) {
            if (state is PlayerStatsFailure) {
              showTopSnackBar(context, state.error, errorToast);
              // showToast(state.error, errorToast);
            }
            if (state is PlayerStatsSucess) {
              playerStatsModel = state.playerStatsModel;
            }
            if (state is PlayerStatsApiCalling) {
              if (playerFullInfo) {
                context
                    .read<PlayerStatsCubit>()
                    .getPlayerStats(player.playerId ?? '', matchId);
              } else {
                context
                    .read<PlayerStatsCubit>()
                    .getTeamPlayerStats(player.playerId ?? '', teamId);
              }
            }
          },
          child: BlocBuilder<PlayerStatsCubit, PlayerStatsState>(
            builder: (context, state) {
              String playerTeamName = playerStatsModel?.data?.teamName ?? '';

              if (state is PlayerStatsInitial) {
                context.read<PlayerStatsCubit>().callApi();
              }
              if (state is PlayerStatsSucess) {
                playerStatsModel = state.playerStatsModel;
              }
              return (state is PlayerStatsLoading)
                  ? Center(
                      child: showProgressBar(),
                    )
                  : Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          padding: EdgeInsets.fromLTRB(
                              0, 0, playerFullInfo ? 16 : 0, 0),
                          decoration: const BoxDecoration(
                            gradient: LinearGradient(
                                end: Alignment.centerRight,
                                colors: [
                                  dashboardGradient1,
                                  dashboardGradient2
                                ],
                                stops: [
                                  0.2,
                                  1.0
                                ]),
                          ),
                          child: Column(
                            children: [
                              Row(
                                children: [
                                  Expanded(
                                      child: Align(
                                    alignment: Alignment.centerRight,
                                    child: CustomGradientText(
                                        // player.name!.length > 13
                                        //     ? '${player.name?.substring(0, 12)}..'
                                        player.name ?? '',
                                        style: TextThemeFile.semiBold28Poppins(
                                            context),
                                        gradient: const LinearGradient(colors: [
                                          playerNameGradient1,
                                          playerNameGradient2
                                        ])),
                                  )),
                                  if (!playerFullInfo) ...[
                                    if (webViewData['playerProfilePoints'] !=
                                        '') ...[
                                      sbw(10),
                                      GestureDetector(
                                        onTap: () {
                                          callNextScreen(
                                              context, AppRoute.webView,
                                              argument: {'screenName': '11'});
                                        },
                                        child: SvgPicture.asset(
                                            height: 30,
                                            width: 30,
                                            ImagePathConstant.pts,
                                            colorFilter: const ColorFilter.mode(
                                                white, BlendMode.srcIn)),
                                      ),
                                    ],
                                    sbw(16)
                                  ],
                                ],
                              ),
                              Row(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Stack(
                                    children: [
                                      Transform.translate(
                                        offset: const Offset(0, 8),
                                        child: SizedBox(
                                            height: 100,
                                            child: Image.asset(ImagePathConstant
                                                .playerBgImage)),
                                      ),
                                      Positioned(
                                          child: CachedNetworkImage(
                                              imageUrl: player.image == ''
                                                  ? ImagePathConstant
                                                      .networkImage2
                                                  : player.image ??
                                                      ImagePathConstant
                                                          .networkImage2,
                                              height: 100,
                                              width: 100,
                                              placeholder: (context, url) =>
                                                  Image.network(
                                                      ImagePathConstant
                                                          .networkImage2),
                                              errorWidget:
                                                  (context, url, error) =>
                                                      Image.network(
                                                          ImagePathConstant
                                                              .networkImage2)))
                                    ],
                                  ),
                                  Expanded(child: Container()),
                                  playerFullInfo
                                      ? Stack(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      32, 19, 32, 12),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: activeText
                                                          .withOpacity(.5),
                                                      width: 1),
                                                  gradient:
                                                      const LinearGradient(
                                                          end: Alignment
                                                              .centerRight,
                                                          colors: [
                                                        mainColor,
                                                        secondaryColor
                                                      ],
                                                          stops: [
                                                        0.2,
                                                        1.0
                                                      ]),
                                                  borderRadius:
                                                      const BorderRadius.only(
                                                          topLeft: Radius
                                                              .circular(16),
                                                          topRight:
                                                              Radius.circular(
                                                                  16))),
                                              child: Row(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'pts',
                                                                StringConstant
                                                                    .points),
                                                        style: TextThemeFile
                                                            .white05Opacity12MediumPoppins(
                                                                context),
                                                      ),
                                                      Text(
                                                        playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.playerId ==
                                                                ''
                                                            ? '-'
                                                            : playerStatsModel
                                                                    ?.data
                                                                    ?.totalPoints
                                                                    .toString() ??
                                                                '',
                                                        style: TextThemeFile
                                                            .white16SemiBoldPoppins(
                                                                context),
                                                      )
                                                    ],
                                                  ),
                                                  sbw(38),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'credits',
                                                                StringConstant
                                                                    .credits),
                                                        style: TextThemeFile
                                                            .white05Opacity12MediumPoppins(
                                                                context),
                                                      ),
                                                      Text(
                                                        playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.playerId ==
                                                                ''
                                                            ? '-'
                                                            : playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.credits
                                                                    .toString() ??
                                                                '',
                                                        style: TextThemeFile
                                                            .white16SemiBoldPoppins(
                                                                context),
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                                left: 0,
                                                right: 0,
                                                child: Transform.translate(
                                                  offset: const Offset(0, -8),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .fromLTRB(
                                                                10, 0, 10, 0),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration: BoxDecoration(
                                                            color: white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2)),
                                                        child: Text(
                                                          playerTeamName
                                                                      .length >
                                                                  8
                                                              ? '${playerTeamName.substring(0, 8)}..'
                                                              : playerTeamName,
                                                          style: TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ))
                                          ],
                                        )
                                      : Stack(
                                          children: [
                                            Container(
                                              padding:
                                                  const EdgeInsets.fromLTRB(
                                                      32, 19, 16, 12),
                                              decoration: BoxDecoration(
                                                  border: Border.all(
                                                      color: activeText
                                                          .withOpacity(.5),
                                                      width: 1),
                                                  gradient:
                                                      const LinearGradient(
                                                          end: Alignment
                                                              .centerRight,
                                                          colors: [
                                                        mainColor,
                                                        secondaryColor
                                                      ],
                                                          stops: [
                                                        0.2,
                                                        1.0
                                                      ]),
                                                  borderRadius:
                                                      const BorderRadius.only(
                                                    topLeft:
                                                        Radius.circular(16),
                                                  )),
                                              child: Row(
                                                children: [
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'selectedBy',
                                                                StringConstant
                                                                    .selectedBy),
                                                        style: TextThemeFile
                                                            .white05Opacity12MediumPoppins(
                                                                context),
                                                      ),
                                                      Text(
                                                        playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.playerId ==
                                                                ''
                                                            ? '-'
                                                            : '${playerStatsModel?.data?.selectionPercentage}${StringConstant.percentage}',
                                                        style: TextThemeFile
                                                            .white16SemiBoldPoppins(
                                                                context),
                                                      )
                                                    ],
                                                  ),
                                                  sbw(20),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'pts',
                                                                StringConstant
                                                                    .points),
                                                        style: TextThemeFile
                                                            .white05Opacity12MediumPoppins(
                                                                context),
                                                      ),
                                                      Text(
                                                        playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.playerId ==
                                                                ''
                                                            ? '-'
                                                            : playerStatsModel
                                                                    ?.data
                                                                    ?.totalPoints
                                                                    .toString() ??
                                                                '',
                                                        style: TextThemeFile
                                                            .white16SemiBoldPoppins(
                                                                context),
                                                      )
                                                    ],
                                                  ),
                                                  sbw(20),
                                                  Column(
                                                    crossAxisAlignment:
                                                        CrossAxisAlignment
                                                            .start,
                                                    children: [
                                                      Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'credits',
                                                                StringConstant
                                                                    .credits),
                                                        style: TextThemeFile
                                                            .white05Opacity12MediumPoppins(
                                                                context),
                                                      ),
                                                      Text(
                                                        playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.playerId ==
                                                                ''
                                                            ? '-'
                                                            : playerStatsModel
                                                                    ?.data
                                                                    ?.player
                                                                    ?.credits
                                                                    .toString() ??
                                                                '',
                                                        style: TextThemeFile
                                                            .white16SemiBoldPoppins(
                                                                context),
                                                      )
                                                    ],
                                                  )
                                                ],
                                              ),
                                            ),
                                            Positioned(
                                                left: 0,
                                                right: 0,
                                                child: Transform.translate(
                                                  offset: const Offset(0, -8),
                                                  child: Row(
                                                    mainAxisAlignment:
                                                        MainAxisAlignment
                                                            .center,
                                                    children: [
                                                      Container(
                                                        padding:
                                                            const EdgeInsets
                                                                .fromLTRB(
                                                                10, 0, 10, 0),
                                                        alignment:
                                                            Alignment.center,
                                                        decoration: BoxDecoration(
                                                            color: white,
                                                            borderRadius:
                                                                BorderRadius
                                                                    .circular(
                                                                        2)),
                                                        child: Text(
                                                          playerTeamName
                                                                      .length >
                                                                  8
                                                              ? '${playerTeamName.substring(0, 8)}..'
                                                              : playerTeamName,
                                                          style: TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                        ),
                                                      ),
                                                    ],
                                                  ),
                                                ))
                                          ],
                                        ),
                                ],
                              ),
                            ],
                          ),
                        ),
                        Expanded(
                            child: (playerStatsModel?.data?.player?.playerId ==
                                    '')
                                ? Column(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                          ImagePathConstant.noPlayerDataFound),
                                      Container(
                                        margin: const EdgeInsets.fromLTRB(
                                            52, 16, 52, 0),
                                        child: Text(
                                          LocalizationService().getString(
                                              'noData', StringConstant.noData),
                                          textAlign: TextAlign.center,
                                          style: TextThemeFile
                                              .noDataDesc18NormalPoppins(
                                                  context),
                                        ),
                                      )
                                    ],
                                  )
                                : SingleChildScrollView(
                                    child: playerFullInfo
                                        ? Column(
                                            children: [
                                              Container(
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                        16, 20, 16, 0),
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                        13, 20, 13, 20),
                                                decoration: BoxDecoration(
                                                  color: white,
                                                  borderRadius:
                                                      BorderRadius.circular(10),
                                                  border: Border.all(
                                                      color: myMatchCardBg,
                                                      width: 1),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: transparent
                                                          .withOpacity(0.06),
                                                      spreadRadius: 0,
                                                      blurRadius: 6,
                                                      // changes position of shadow
                                                    ),
                                                  ],
                                                ),
                                                child: Column(
                                                  mainAxisSize:
                                                      MainAxisSize.min,
                                                  children: [
                                                    playerStatsModel?.data?.player?.role==null?Container():   Row(
                                                      children: [
                                                        RichText(
                                                            text: TextSpan(
                                                                children: [
                                                              TextSpan(
                                                                  text: (playerStatsModel?.data?.player?.role !=
                                                                          '')
                                                                      ? /*(player.role!.length >
                                                                              3)
                                                                          ? '${player.role?.substring(0, 3).toUpperCase()},'
                                                                          :*/ "${playerStatsModel?.data?.player?.role?.toUpperCase() ??""},"
                                                                      : '',
                                                                  style: TextThemeFile
                                                                      .black12BoldPoppins(
                                                                          context)),
                                                              TextSpan(
                                                                  text: playerStatsModel?.data?.player?.role !=
                                                                          ''
                                                                      ? /*(player.role!.length >
                                                                              3)
                                                                          ? ' ${player.battingStyle} ${player.role?.substring(0, 3).toUpperCase()},${player.bowlingStyle}'*/
                                                                  ' ${playerStatsModel?.data?.player?.battingStyle ??""} ,${playerStatsModel?.data?.player?.bowlingStyle ??""}'
                                                                      : ' ${playerStatsModel?.data?.player?.battingStyle ??""} ,${playerStatsModel?.data?.player?.bowlingStyle ??""}',
                                                                  style: TextThemeFile
                                                                      .activeText12MediumPoppins(
                                                                          context)),
                                                            ]))
                                                      ],
                                                    ),
                                                    sb(8),
                                                    Row(
                                                      children: [
                                                        Expanded(
                                                            child: RichText(
                                                                text: TextSpan(
                                                                    children: [
                                                              TextSpan(
                                                                  text: LocalizationService().getString(
                                                                      'nationalityPlayer',
                                                                      StringConstant
                                                                          .nationalityPlayer),
                                                                  style: TextThemeFile
                                                                      .black12Medium(
                                                                          context)),
                                                              TextSpan(
                                                                  text: playerStatsModel
                                                                          ?.data
                                                                          ?.player
                                                                          ?.nationality ??
                                                                      '',
                                                                  style: TextThemeFile
                                                                      .activeText12MediumPoppins(
                                                                          context))
                                                            ]))),
                                                        Expanded(
                                                            child: RichText(
                                                                text: TextSpan(
                                                                    children: [
                                                              TextSpan(
                                                                  text: LocalizationService()
                                                                      .getString(
                                                                          'born',
                                                                          StringConstant
                                                                              .born),
                                                                  style: TextThemeFile
                                                                      .black12Medium(
                                                                          context)),
                                                              TextSpan(
                                                                  text: playerStatsModel
                                                                          ?.data
                                                                          ?.player
                                                                          ?.dOB ??
                                                                      '',
                                                                  style: TextThemeFile
                                                                      .activeText12MediumPoppins(
                                                                          context))
                                                            ])))
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                              Stack(
                                                children: [
                                                  Container(
                                                    margin: const EdgeInsets
                                                        .fromLTRB(
                                                        16, 20, 16, 0),
                                                    padding: const EdgeInsets
                                                        .fromLTRB(
                                                        11, 21, 11, 21),
                                                    decoration: BoxDecoration(
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                        gradient:
                                                            const LinearGradient(
                                                                colors: [
                                                              borderGradient1,
                                                              borderGradient2
                                                            ])),
                                                    child: Row(
                                                      mainAxisSize:
                                                          MainAxisSize.min,
                                                      children: [
                                                        //match PlayedCount
                                                        Expanded(
                                                            child: Column(
                                                          children: [
                                                            CustomGradientText(
                                                                playerStatsModel
                                                                        ?.data
                                                                        ?.matchesPlayed
                                                                        .toString() ??
                                                                    '0',
                                                                style: TextThemeFile
                                                                    .bold40Kunnari(
                                                                        context),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment
                                                                        .topLeft,
                                                                    end: Alignment.bottomRight,
                                                                    colors: [
                                                                      playerSkillGradient1
                                                                          .withOpacity(
                                                                              0.43),
                                                                      playerSkillGradient2
                                                                    ])),
                                                            Text(
                                                              LocalizationService().getString(
                                                                  'matchesPlayed',
                                                                  StringConstant
                                                                      .matchesPlayed),
                                                              style: TextThemeFile
                                                                  .activeText12NormalPoppins(
                                                                      context),
                                                            )
                                                          ],
                                                        )),
                                                        Container(
                                                          width: 2,
                                                          height: 65,
                                                          alignment:
                                                              Alignment.center,
                                                          decoration:
                                                              BoxDecoration(
                                                                  gradient: LinearGradient(
                                                                      begin: Alignment
                                                                          .topLeft,
                                                                      end: Alignment
                                                                          .bottomRight,
                                                                      colors: [
                                                                dividerGradient1
                                                                    .withOpacity(
                                                                        0.1),
                                                                dividerGradient2,
                                                                dividerGradient3
                                                                    .withOpacity(
                                                                        0.1)
                                                              ])),
                                                        ),
                                                        Expanded(
                                                            child: Column(
                                                          children: [
                                                            CustomGradientText(
                                                                playerStatsModel
                                                                        ?.data
                                                                        ?.averagePoints ??
                                                                    '0',
                                                                style: TextThemeFile
                                                                    .bold40Kunnari(
                                                                        context),
                                                                gradient: LinearGradient(
                                                                    begin: Alignment
                                                                        .topLeft,
                                                                    end: Alignment.bottomRight,
                                                                    colors: [
                                                                      playerSkillGradient1
                                                                          .withOpacity(
                                                                              0.43),
                                                                      playerSkillGradient2
                                                                    ])),
                                                            Text(
                                                              LocalizationService()
                                                                  .getString(
                                                                      'avgPoints',
                                                                      StringConstant
                                                                          .avgPoints),
                                                              style: TextThemeFile
                                                                  .activeText12NormalPoppins(
                                                                      context),
                                                            )
                                                          ],
                                                        )),
                                                        /*Container(
                            width: 2,
                            height: 65,
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                                gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: [
                                  dividerGradient1.withOpacity(0.1),
                                  dividerGradient2,
                                  dividerGradient3.withOpacity(0.1)
                                ])),
                          ),
                          Expanded(
                              child: Column(
                            children: [
                              CustomGradientText(
                                  '2${StringConstant.percentage}',
                                  style: TextThemeFile.bold40Kunnari(context),
                                  gradient:   LinearGradient(begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,colors: [
                                        playerSkillGradient1.withOpacity(0.43),
                                    playerSkillGradient2
                                  ])),
                              Text(
                                'Dream Team',
                                style: TextThemeFile.activeText12NormalPoppins(
                                    context),
                              )
                            ],
                          )),*/
                                                      ],
                                                    ),
                                                  ),
                                                  Positioned(
                                                    left: 0,
                                                    top: 0,
                                                    bottom: 0,
                                                    right: 0,
                                                    child: Container(
                                                      alignment:
                                                          Alignment.center,
                                                      /*margin:const EdgeInsets.fromLTRB(16, 20, 16, 0),
                  padding:const EdgeInsets.fromLTRB(13, 20, 13, 20),*/
                                                      margin: const EdgeInsets
                                                          .fromLTRB(
                                                          17, 21, 17, 1),
                                                      padding: const EdgeInsets
                                                          .fromLTRB(
                                                          11, 18, 11, 21),
                                                      decoration: BoxDecoration(
                                                        color: blackBg,
                                                        borderRadius:
                                                            BorderRadius
                                                                .circular(10),
                                                      ),
                                                      child: Row(
                                                        mainAxisSize:
                                                            MainAxisSize.min,
                                                        children: [
                                                          //match PlayedCount
                                                          Expanded(
                                                              child: Column(
                                                            children: [
                                                              CustomGradientText(
                                                                  playerStatsModel
                                                                          ?.data
                                                                          ?.matchesPlayed
                                                                          .toString() ??
                                                                      '0',
                                                                  style: TextThemeFile
                                                                      .bold40Kunnari(
                                                                          context),
                                                                  gradient: LinearGradient(
                                                                      begin: Alignment
                                                                          .topLeft,
                                                                      end: Alignment.bottomRight,
                                                                      colors: [
                                                                        playerSkillGradient1
                                                                            .withOpacity(0.43),
                                                                        playerSkillGradient2
                                                                      ])),
                                                              Text(
                                                                LocalizationService().getString(
                                                                    'matchesPlayed',
                                                                    StringConstant
                                                                        .matchesPlayed),
                                                                style: TextThemeFile
                                                                    .activeText12NormalPoppins(
                                                                        context),
                                                              )
                                                            ],
                                                          )),
                                                          Container(
                                                            width: 2,
                                                            height: 65,
                                                            alignment: Alignment
                                                                .center,
                                                            decoration:
                                                                BoxDecoration(
                                                                    gradient: LinearGradient(
                                                                        begin: Alignment
                                                                            .topLeft,
                                                                        end: Alignment
                                                                            .bottomRight,
                                                                        colors: [
                                                                  dividerGradient1
                                                                      .withOpacity(
                                                                          0.1),
                                                                  dividerGradient2,
                                                                  dividerGradient3
                                                                      .withOpacity(
                                                                          0.1)
                                                                ])),
                                                          ),
                                                          Expanded(
                                                              child: Column(
                                                            children: [
                                                              CustomGradientText(
                                                                  playerStatsModel
                                                                          ?.data
                                                                          ?.averagePoints ??
                                                                      '0',
                                                                  style: TextThemeFile
                                                                      .bold40Kunnari(
                                                                          context),
                                                                  gradient: LinearGradient(
                                                                      begin: Alignment
                                                                          .topLeft,
                                                                      end: Alignment.bottomRight,
                                                                      colors: [
                                                                        playerSkillGradient1
                                                                            .withOpacity(0.43),
                                                                        playerSkillGradient2
                                                                      ])),
                                                              Text(
                                                                LocalizationService().getString(
                                                                    'avgPoints',
                                                                    StringConstant
                                                                        .avgPoints),
                                                                style: TextThemeFile
                                                                    .activeText12NormalPoppins(
                                                                        context),
                                                              )
                                                            ],
                                                          )),
                                                          /*Container(
                              width: 2,
                              height: 65,
                              alignment: Alignment.center,
                              decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                      begin: Alignment.topLeft,
                                      end: Alignment.bottomRight,
                                      colors: [
                                        dividerGradient1.withOpacity(0.1),
                                        dividerGradient2,
                                        dividerGradient3.withOpacity(0.1)
                                      ])),
                            ),
                            Expanded(
                                child: Column(
                                  children: [
                                    CustomGradientText(
                                        '2${StringConstant.percentage}',
                                        style: TextThemeFile.bold40Kunnari(context),
                                        gradient:   LinearGradient(begin: Alignment.topLeft,
                                            end: Alignment.bottomRight,colors: [
                                              playerSkillGradient1.withOpacity(0.43),
                                              playerSkillGradient2
                                            ])),
                                    Text(
                                      'Dream Team',
                                      style: TextThemeFile.activeText12NormalPoppins(
                                          context),
                                    )
                                  ],
                                )),*/
                                                        ],
                                                      ),
                                                    ),
                                                  )
                                                ],
                                              ),
                                              Container(
                                                alignment: Alignment.centerLeft,
                                                margin: const EdgeInsets.only(
                                                    top: 20),
                                                padding: const EdgeInsets.only(
                                                    left: 16, right: 16),
                                                child: Text(
                                                  LocalizationService()
                                                      .getString(
                                                          'inMyTeams',
                                                          StringConstant
                                                              .inMyTeams),
                                                  style: TextThemeFile
                                                      .black16SemiBoldPoppins(
                                                          context),
                                                ),
                                              ),
                                              Container(
                                                width: deviceWidth(context),
                                                margin:
                                                    const EdgeInsets.fromLTRB(
                                                        16, 8, 16, 0),
                                                padding:
                                                    const EdgeInsets.fromLTRB(
                                                        16, 12, 13, 12),
                                                decoration: BoxDecoration(
                                                  color: white,
                                                  borderRadius:
                                                      BorderRadius.circular(5),
                                                  border: Border.all(
                                                      color: myMatchCardBg,
                                                      width: 1),
                                                  boxShadow: [
                                                    BoxShadow(
                                                      color: transparent
                                                          .withOpacity(0.06),
                                                      spreadRadius: 0,
                                                      blurRadius: 6,
                                                      // changes position of shadow
                                                    ),
                                                  ],
                                                ),
                                                child:
                                                    playerStatsModel
                                                                ?.data
                                                                ?.userTeamNames
                                                                ?.isNotEmpty ??
                                                            false
                                                        ? SingleChildScrollView(
                                                            scrollDirection:
                                                                Axis.horizontal,
                                                            child: Row(
                                                              children: List.generate(
                                                                  playerStatsModel
                                                                          ?.data
                                                                          ?.userTeamNames
                                                                          ?.length ??
                                                                      0,
                                                                  (index) {
                                                                return Container(
                                                                  margin:
                                                                      const EdgeInsets
                                                                          .only(
                                                                          right:
                                                                              5),
                                                                  padding:
                                                                      const EdgeInsets
                                                                          .fromLTRB(
                                                                          8,
                                                                          4,
                                                                          8,
                                                                          4),
                                                                  decoration: BoxDecoration(
                                                                      color:
                                                                          fieldBoxBg,
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              4)),
                                                                  child: Text(
                                                                      playerStatsModel?.data?.userTeamNames?[
                                                                              index] ??
                                                                          '',
                                                                      style: TextThemeFile
                                                                          .activeText14Poppins(
                                                                              context)),
                                                                );
                                                              }),
                                                            ),
                                                          )
                                                        : Text(
                                                            LocalizationService()
                                                                .getString(
                                                                    'youHaveNotAdded',
                                                                    StringConstant
                                                                        .youHaveNotAdded),
                                                            style: TextThemeFile
                                                                .activeText12NormalPoppins(
                                                                    context),
                                                          ),
                                              ),
                                              if (playerStatsModel
                                                      ?.data
                                                      ?.player
                                                      ?.lastMatches
                                                      ?.isNotEmpty ??
                                                  false) ...[
                                                Container(
                                                  alignment:
                                                      Alignment.centerLeft,
                                                  margin: const EdgeInsets.only(
                                                      top: 20, bottom: 8),
                                                  padding:
                                                      const EdgeInsets.only(
                                                          left: 16, right: 16),
                                                  child: Text(
                                                    LocalizationService().getString(
                                                        'matchWiseFantasyStats',
                                                        StringConstant
                                                            .matchWiseFantasyStats),
                                                    style: TextThemeFile
                                                        .black16SemiBoldPoppins(
                                                            context),
                                                  ),
                                                ),
                                                Container(
                                                  margin:
                                                      const EdgeInsets.fromLTRB(
                                                          16, 0, 16, 0),
                                                  child: ListView.builder(
                                                      physics:
                                                          const NeverScrollableScrollPhysics(),
                                                      shrinkWrap: true,
                                                      itemCount:
                                                          playerStatsModel
                                                                  ?.data
                                                                  ?.player
                                                                  ?.lastMatches
                                                                  ?.length ??
                                                              0,
                                                      itemBuilder:
                                                          (context, index) {
                                                        return CustomPlayerMatchStatsCard(
                                                          lastMatches:
                                                              playerStatsModel
                                                                          ?.data
                                                                          ?.player
                                                                          ?.lastMatches?[
                                                                      index] ??
                                                                  LastMatches(),
                                                          playerTeamId:
                                                              playerStatsModel
                                                                      ?.data
                                                                      ?.player
                                                                      ?.teamId ??
                                                                  '',
                                                        );
                                                      }),
                                                )
                                              ]
                                            ],
                                          )
                                        : Container(
                                            margin: const EdgeInsets.fromLTRB(
                                                16, 20, 16, 0),
                                            child: Column(
                                              children: [
                                                Container(
                                                  padding:
                                                      const EdgeInsets.fromLTRB(
                                                          14, 11, 14, 11),
                                                  decoration:
                                                      const BoxDecoration(
                                                          border: Border(
                                                            top: BorderSide(
                                                                color:
                                                                    playerDivider,
                                                                width: 1),
                                                            bottom: BorderSide(
                                                                color:
                                                                    playerDivider,
                                                                width: 1),
                                                            left: BorderSide(
                                                                color:
                                                                    playerDivider,
                                                                width: 1),
                                                            right: BorderSide(
                                                                color:
                                                                    playerDivider,
                                                                width: 1),
                                                          ),
                                                          borderRadius:
                                                              BorderRadius.only(
                                                                  topRight: Radius
                                                                      .circular(
                                                                          10),
                                                                  topLeft: Radius
                                                                      .circular(
                                                                          10))),
                                                  child: Row(
                                                    children: [
                                                      Expanded(
                                                          child: Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'event',
                                                                StringConstant
                                                                    .event),
                                                        style: TextThemeFile
                                                            .lightActiveText05semiBold12Poppins(
                                                                context),
                                                      )),
                                                      Expanded(
                                                          child: Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'pts',
                                                                StringConstant
                                                                    .points),
                                                        textAlign:
                                                            TextAlign.center,
                                                        style: TextThemeFile
                                                            .lightActiveText05semiBold12Poppins(
                                                                context),
                                                      )),
                                                      Expanded(
                                                          child: Text(
                                                        LocalizationService()
                                                            .getString(
                                                                'actual',
                                                                StringConstant
                                                                    .actual),
                                                        textAlign:
                                                            TextAlign.right,
                                                        style: TextThemeFile
                                                            .lightActiveText05semiBold12Poppins(
                                                                context),
                                                      ))
                                                    ],
                                                  ),
                                                ),
                                                if (sportId == 0) ...[
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'announcedSub',
                                                              StringConstant
                                                                  .announcedSub),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.announced
                                                              .toString() ??
                                                          '0',
                                                      actual: LocalizationService()
                                                          .getString(
                                                              'announced',
                                                              StringConstant
                                                                  .announced)),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'runs',
                                                                  StringConstant
                                                                      .runs),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.runs
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.runs
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: "4's",
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.fours
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.fours
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: "6's",
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.sixes
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.sixes
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: 'S/R',
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.strikeRate
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.strikeRate
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'ballFaced',
                                                              StringConstant
                                                                  .ballFaced),
                                                      points: 'NA',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.ballsFaced
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: '25/50/75/100',
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.thirtyFiftyHundred
                                                              .toString() ??
                                                          '0',
                                                      actual:(playerStatsModel?.data?.actualData?.thirtyFiftyHundred ?? 0) > 0?
                                                      "${playerStatsModel?.data
                                                          ?.actualData?.thirtyFiftyHundred.toString()}+" : '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'duck',
                                                                  StringConstant
                                                                      .duck),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.ducks
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.ducks
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'overBowled',
                                                              StringConstant
                                                                  .overBowled),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.overs
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.overs
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                          'dotBalls',
                                                          StringConstant
                                                              .dotBalls),
                                                      points: playerStatsModel
                                                          ?.data
                                                          ?.pointsData
                                                          ?.dotBalls
                                                          .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                          ?.data
                                                          ?.actualData
                                                          ?.dotBalls
                                                          .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'wicket',
                                                                  StringConstant
                                                                      .wicket),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.wickets
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.wickets
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'lbwBowled',
                                                              StringConstant
                                                                  .lbwBowled),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.lbwBonus
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.lbwBonus
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'wicketBonus',
                                                              StringConstant
                                                                  .wicketBonus),
                                                      points: playerStatsModel
                                                          ?.data
                                                          ?.pointsData
                                                          ?.multipleWicketBonus
                                                          .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                          ?.data
                                                          ?.actualData
                                                          ?.multipleWicketBonus
                                                          .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'maidenOver',
                                                              StringConstant
                                                                  .maidenOver),
                                                      points: playerStatsModel?.data
                                                              ?.pointsData?.maidens.toString() ?? '0',
                                                      actual: playerStatsModel?.data
                                                              ?.actualData?.maidens.toString() ??
                                                          '0'),
                                                   CustomPointsTile(
                                                      title: 'E/R',
                                                      points: playerStatsModel?.data?.pointsData?.economy.toString() ??"0",
                                                      actual: playerStatsModel?.data?.actualData?.economy.toString() ??'0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'catchText',
                                                              StringConstant
                                                                  .catchText),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.catchh
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.catchh
                                                              .toString() ??
                                                          '0'),
                                                  // CustomPointsTile(
                                                  //     title: LocalizationService()
                                                  //         .getString(
                                                  //             'runOutCatcher',
                                                  //             StringConstant
                                                  //                 .runOutCatcher),
                                                  //     points: playerStatsModel
                                                  //         ?.data
                                                  //         ?.pointsData
                                                  //         ?.runOutCatcher
                                                  //         .toString() ??
                                                  //         '0',
                                                  //     actual: playerStatsModel
                                                  //         ?.data
                                                  //         ?.actualData
                                                  //         ?.runOutCatcher
                                                  //         .toString() ??
                                                  //         '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'runOut',
                                                              StringConstant
                                                                  .runOut),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.runOut
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.runOut
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                          'runOutStumping',
                                                          StringConstant
                                                              .runOutStumping),
                                                      points: playerStatsModel
                                                          ?.data
                                                          ?.pointsData
                                                          ?.stumping
                                                          .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                          ?.data
                                                          ?.actualData
                                                          ?.stumping
                                                          .toString() ??
                                                          '0'),
                                                  // CustomPointsTile(
                                                  //     title:
                                                  //         LocalizationService()
                                                  //             .getString(
                                                  //                 'thrower',
                                                  //                 StringConstant
                                                  //                     .thrower),
                                                  //     points: playerStatsModel
                                                  //             ?.data
                                                  //             ?.pointsData
                                                  //             ?.runOutThrower
                                                  //             .toString() ??
                                                  //         '0',
                                                  //     actual: playerStatsModel
                                                  //             ?.data
                                                  //             ?.actualData
                                                  //             ?.runOutThrower
                                                  //             .toString() ??
                                                  //         '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'total',
                                                                  StringConstant
                                                                      .total),
                                                      titleStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      pointsStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      actualStyle:
                                                          TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.totalPoints
                                                              .toString() ??
                                                          '0',
                                                      actual: ''),
                                                ] else if (sportId == 1) ...[
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'goal',
                                                                  StringConstant
                                                                      .goal),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.goalscored
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.goalscored
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'assists',
                                                                  StringConstant
                                                                      .assists),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.assist
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.assist
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'shortsTarget',
                                                              StringConstant
                                                                  .shortsTarget),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.shotsontarget
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.shotsontarget
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'chancesCreated',
                                                              StringConstant
                                                                  .chancesCreated),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.chancecreated
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.chancecreated
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'passesCompleted',
                                                              StringConstant
                                                                  .passesCompleted),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.passes
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.passes
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'tackleWon',
                                                              StringConstant
                                                                  .tackleWon),
                                                      points: '0',
                                                      actual: '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'interceptionWon',
                                                              StringConstant
                                                                  .interceptionWon),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.interceptionwon
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.interceptionwon
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'penaltiesMissed',
                                                              StringConstant
                                                                  .penaltiesMissed),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.penaltymissed
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.penaltymissed
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'cleanSheet',
                                                              StringConstant
                                                                  .cleanSheet),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.cleansheet
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.cleansheet
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'yellowCard',
                                                              StringConstant
                                                                  .yellowCard),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.yellowcard
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.yellowcard
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'redCard',
                                                                  StringConstant
                                                                      .redCard),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.redcard
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.redcard
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'ownGoals',
                                                                  StringConstant
                                                                      .ownGoals),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.owngoal
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.owngoal
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'total',
                                                                  StringConstant
                                                                      .total),
                                                      titleStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      pointsStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      actualStyle:
                                                          TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.totalPoints
                                                              .toString() ??
                                                          '0',
                                                      actual: ''),
                                                ] else if (sportId == 2) ...[
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'pts',
                                                                  StringConstant
                                                                      .points),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.point
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.point
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'rebounds',
                                                                  StringConstant
                                                                      .rebounds),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.rebounds
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.rebounds
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'assists',
                                                                  StringConstant
                                                                      .assists),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.assists
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.assists
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'fieldGoals',
                                                              StringConstant
                                                                  .fieldGoals),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.fieldGoals
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.fieldGoals
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'threePointsGoals',
                                                              StringConstant
                                                                  .threePointsGoals),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.threepointGoals
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.threepointGoals
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'freeThrowGoals',
                                                              StringConstant
                                                                  .freeThrowGoals),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.freethrowsGoals
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.freethrowsGoals
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'total',
                                                                  StringConstant
                                                                      .total),
                                                      titleStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      pointsStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      actualStyle:
                                                          TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.totalPoints
                                                              .toString() ??
                                                          '0',
                                                      actual: ''),
                                                ] else if (sportId == 3) ...[
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'single',
                                                                  StringConstant
                                                                      .single),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.single
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.single
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'double',
                                                                  StringConstant
                                                                      .double),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.double
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.double
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'tripal',
                                                                  StringConstant
                                                                      .tripal),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.triple
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.triple
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'homeRun',
                                                                  StringConstant
                                                                      .homeRun),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingHomeRuns
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingHomeRuns
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'runsBatted',
                                                              StringConstant
                                                                  .runsBatted),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingRbi
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingRbi
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'baseOnBallHitter',
                                                              StringConstant
                                                                  .baseOnBallHitter),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingBaseOnBalls
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingBaseOnBalls
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'stolenBase',
                                                              StringConstant
                                                                  .stolenBase),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingStolenBases
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingStolenBases
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'inningPitched',
                                                              StringConstant
                                                                  .inningPitched),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingHitByPitch
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingHitByPitch
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'strikeOut',
                                                              StringConstant
                                                                  .strikeOut),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.battingStrikeOuts
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.battingStrikeOuts
                                                              .toString() ??
                                                          '0'),
                                                  /*CustomPointsTile(
                                        title: 'Earned Run',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.redcard
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.redcard
                                            .toString() ??
                                            '0'),
                                    CustomPointsTile(
                                        title: 'Hit Allowed',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.owngoal
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.owngoal
                                            .toString() ??
                                            '0'),
                                    CustomPointsTile(
                                        title: 'Base On Balls Pitcher',
                                        points: playerStatsModel
                                            ?.data?.pointsData?.owngoal
                                            .toString() ??
                                            '0',
                                        actual: playerStatsModel
                                            ?.data?.actualData?.owngoal
                                            .toString() ??
                                            '0'),*/
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'total',
                                                                  StringConstant
                                                                      .total),
                                                      titleStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      pointsStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      actualStyle:
                                                          TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.totalPoints
                                                              .toString() ??
                                                          '0',
                                                      actual: ''),
                                                ] else if (sportId == 4) ...[
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'starting7',
                                                              StringConstant
                                                                  .starting7),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.starting7
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.starting7
                                                              .toString() ??
                                                          '0'),
                                                  /* CustomPointsTile(
                                                            title: 'Substitute',
                                                            points:  '0',
                                                            actual: '0'),*/
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'raidTouch',
                                                              StringConstant
                                                                  .raidTouch),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.successfullRaidTouch
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.successfullRaidTouch
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'raidBonus',
                                                              StringConstant
                                                                  .raidBonus),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.raidBonus
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.raidBonus
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'successTackle',
                                                              StringConstant
                                                                  .successTackle),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.successfullTackle
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.successfullTackle
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'superTackle',
                                                              StringConstant
                                                                  .superTackle),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.superTackle
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.superTackle
                                                              .toString() ??
                                                          '0'),
                                                  /* CustomPointsTile(
                                                            title: 'Pushing All Out',
                                                            points:  '0',
                                                            actual:'0'),
                                                        CustomPointsTile(
                                                            title: 'Getting All Out',
                                                            points: '0',
                                                            actual: '0'),*/
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'unSuccessRaid',
                                                              StringConstant
                                                                  .unSuccessRaid),
                                                      points: ((playerStatsModel
                                                                      ?.data
                                                                      ?.pointsData
                                                                      ?.unsuccessfulRaid
                                                                      .toString() ??
                                                                  '0') !=
                                                              '0')
                                                          ? "-${playerStatsModel?.data?.pointsData?.unsuccessfulRaid.toString() ?? '0'}"
                                                          : '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.unsuccessfulRaid
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'greenCard',
                                                              StringConstant
                                                                  .greenCard),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.greenCard
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.greenCard
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'yellowCard',
                                                              StringConstant
                                                                  .yellowCard),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.yellowCard
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.yellowCard
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'redCard',
                                                                  StringConstant
                                                                      .redCard),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.redCard
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.redCard
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'superRaid',
                                                              StringConstant
                                                                  .superRaid),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.pointsData
                                                              ?.superRaid
                                                              .toString() ??
                                                          '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.superRaid
                                                              .toString() ??
                                                          '0'),
                                                  CustomPointsTile(
                                                      title: LocalizationService()
                                                          .getString(
                                                              'unSuccessTackle',
                                                              StringConstant
                                                                  .unSuccessTackle),
                                                      points: ((playerStatsModel
                                                                      ?.data
                                                                      ?.pointsData
                                                                      ?.unsuccessfullTackle
                                                                      .toString() ??
                                                                  '0') !=
                                                              '0')
                                                          ? "-${playerStatsModel?.data?.pointsData?.unsuccessfullTackle.toString() ?? '0'}"
                                                          : '0',
                                                      actual: playerStatsModel
                                                              ?.data
                                                              ?.actualData
                                                              ?.unsuccessfullTackle
                                                              .toString() ??
                                                          '0'),
                                                  /*CustomPointsTile(
                                                            title: 'Super 10',
                                                            points:   '0',
                                                            actual: '0'),
                                                        CustomPointsTile(
                                                            title: 'Hive Five',
                                                            points:  '0',
                                                            actual: '0'),*/
                                                  CustomPointsTile(
                                                      title:
                                                          LocalizationService()
                                                              .getString(
                                                                  'total',
                                                                  StringConstant
                                                                      .total),
                                                      titleStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      pointsStyle: TextThemeFile
                                                          .black12Medium(
                                                              context),
                                                      actualStyle:
                                                          TextThemeFile
                                                              .black12Medium(
                                                                  context),
                                                      points: playerStatsModel
                                                              ?.data
                                                              ?.totalPoints
                                                              .toString() ??
                                                          '0',
                                                      actual: ''),
                                                ]
                                              ],
                                            ),
                                          ),
                                  ))
                      ],
                    );
            },
          ),
        ),
      ),
    );
  }
}
