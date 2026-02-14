import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Custom/custom_no_connection.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/reward_shop_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/reward_repo.dart';
import 'package:fantasy_app/bloc_files/reward/reward_cubit.dart';

//ignore: must_be_immutable
class RewardShop extends StatelessWidget {
  RewardShop({super.key});

  final RewardRepo rewardRepo = RewardRepo();
  RewardShopModel? rewardShopModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => RewardCubit(rewardRepo),
      child: BlocListener<RewardCubit, RewardState>(
        listener: (context, state) {
          if (state is RewardApiCallingState) {
            //api calling when screen opens
            context.read<RewardCubit>().allReward();
          }
          if (state is RewardSuccess) {
            //initialize the model and get data from api in success state
            rewardShopModel = state.rewardData;
          }
          if (state is RewardErrorState) {
            //throws error message
            showTopSnackBar(context, state.error, errorToast);
          }
        },
        child: BlocBuilder<RewardCubit, RewardState>(
          builder: (context, state) {
            if (state is RewardInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //first time initial state api to get RewardApiCallingState
              context.read<RewardCubit>().api();
            }
            return (state is NoInternetConnection)
                ? CustomNoConnection(
                    onTap: () {
                      context.read<RewardCubit>().api();
                    },
                  )
                : (state is RewardLoadingState)
                    ? showProgressBar()
                    : rewardShopModel?.data?.length == 0
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Align(
                                alignment: Alignment.bottomCenter,
                                child: SvgPicture.asset(
                                  ImagePathConstant.noWinnerFound,
                                  fit: BoxFit.contain,
                                ),
                              ),
                              sb(35),
                              Text(
                                LocalizationService().getString(
                                    'noRewards', StringConstant.noRewards),
                                style: TextThemeFile.black16SemiBold(context),
                                textAlign: TextAlign.center,
                              ),
                              sb(75),
                            ],
                          )
                        : ListView.builder(
                            padding: const EdgeInsets.fromLTRB(12, 12, 12, 75),
                            itemCount: rewardShopModel?.data?.length ?? 0,
                            itemBuilder: (context, index) {
                              return Card(
                                shape: const RoundedRectangleBorder(
                                    borderRadius:
                                        BorderRadius.all(Radius.circular(8.0))),
                                color: white,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    sb(5),
                                    CustomListTile(
                                      leadingIconPath: ImagePathConstant.tour,
                                      title: rewardShopModel
                                              ?.data?[index].categoryName ??
                                          "",
                                      subTitle: rewardShopModel?.data?[index]
                                              .categoryDescription ??
                                          "",
                                      widget: Container(
                                        height: 25,
                                        width: 25,
                                        color: myMatchCardBg,
                                        child: Center(
                                            child: Text(
                                          rewardShopModel
                                                  ?.data?[index].data?.length
                                                  .toString() ??
                                              "0",
                                          style:
                                              TextThemeFile.activeText12Poppins(
                                                  context),
                                          textAlign: TextAlign.center,
                                        )),
                                      ),
                                    ),
                                    sb(5),
                                    SizedBox(
                                      height: 170,
                                      child: ListView.builder(
                                          itemCount: rewardShopModel
                                                  ?.data?[index].data?.length ??
                                              0,
                                          scrollDirection: Axis.horizontal,
                                          shrinkWrap: true,
                                          itemBuilder: (context, indexList) {
                                            return GestureDetector(
                                              onTap: () {
                                                callNextScreen(
                                                    context,
                                                    AppRoute
                                                        .offDiscountDetailsPage,
                                                    argument: {
                                                      'offerDetails':
                                                          rewardShopModel
                                                              ?.data?[index]
                                                              .data?[indexList],
                                                      'screenType': 1
                                                    });
                                              },
                                              child: Container(
                                                margin: const EdgeInsets.only(
                                                    top: 5,
                                                    bottom: 5,
                                                    right: 5,
                                                    left: 10),
                                                width: 150,
                                                padding:
                                                    const EdgeInsets.all(8.0),
                                                decoration: BoxDecoration(
                                                  borderRadius:
                                                      BorderRadius.circular(8),
                                                  gradient:
                                                      const LinearGradient(
                                                    begin: Alignment.topLeft,
                                                    end: Alignment.bottomRight,
                                                    colors: [
                                                      rewardGradient1,
                                                      rewardGradient2
                                                    ],
                                                  ),
                                                ),
                                                child: Column(
                                                  mainAxisAlignment:
                                                      MainAxisAlignment
                                                          .spaceBetween,
                                                  children: [
                                                    CachedNetworkImage(
                                                      height: 70,
                                                      width: 70,
                                                      imageUrl: rewardShopModel
                                                              ?.data?[index]
                                                              .data?[indexList]
                                                              .productImage
                                                              .toString() ??
                                                          ImagePathConstant
                                                              .teamDummyImage,
                                                      fit: BoxFit.cover,
                                                      errorWidget:
                                                          (context, url, err) =>
                                                              Container(),
                                                    ),
                                                    sb(5),
                                                    Column(
                                                      crossAxisAlignment:
                                                          CrossAxisAlignment
                                                              .start,
                                                      mainAxisAlignment:
                                                          MainAxisAlignment.end,
                                                      children: [
                                                        Text(
                                                          rewardShopModel
                                                                  ?.data?[index]
                                                                  .data?[
                                                                      indexList]
                                                                  .productName
                                                                  .toString() ??
                                                              "",
                                                          style: TextThemeFile
                                                              .white11Medium(
                                                                  context),
                                                          textAlign:
                                                              TextAlign.start,
                                                          overflow: TextOverflow
                                                              .ellipsis,
                                                          softWrap: true,
                                                          maxLines: 2,
                                                        ),
                                                        sb(5),
                                                        Align(
                                                          alignment:
                                                              AlignmentDirectional
                                                                  .centerStart,
                                                          child: Container(
                                                            width: 90,
                                                            decoration:
                                                                BoxDecoration(
                                                              color: white
                                                                  .withOpacity(
                                                                      .1),
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          50),
                                                            ),
                                                            child: Row(
                                                              children: [
                                                                SvgPicture
                                                                    .asset(
                                                                  ImagePathConstant
                                                                      .goldStar,
                                                                  height: deviceHeight(
                                                                          context) *
                                                                      .03,
                                                                  width: deviceWidth(
                                                                          context) *
                                                                      .03,
                                                                ),
                                                                sbw(5),
                                                                Text(
                                                                  rewardShopModel
                                                                          ?.data?[
                                                                              index]
                                                                          .data?[
                                                                              indexList]
                                                                          .productlegendCoins
                                                                          .toString() ??
                                                                      "",
                                                                  style: TextThemeFile
                                                                      .white11Medium(
                                                                          context),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .center,
                                                                ),
                                                                sbw(8),
                                                              ],
                                                            ),
                                                          ),
                                                        )
                                                      ],
                                                    )
                                                  ],
                                                ),
                                              ),
                                            );
                                          }),
                                    ),
                                    sb(8),
                                  ],
                                ),
                              );
                            },
                          );
          },
        ),
      ),
    );
  }
}
