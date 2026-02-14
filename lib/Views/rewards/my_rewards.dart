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
class MyRewards extends StatelessWidget {
  MyRewards({super.key});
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
            context.read<RewardCubit>().myRewards();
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
                    : rewardShopModel?.myRewardData?.active?.isEmpty ??
                            true &&
                                rewardShopModel
                                        ?.myRewardData?.inactive?.length ==
                                    0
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
                              sb(75)
                            ],
                          )
                        : SingleChildScrollView(
                            child: Padding(
                              padding:
                                  const EdgeInsets.fromLTRB(12, 12, 12, 75),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  //below code can be used in future
                                  // CustomListTile(
                                  //   radius: BorderRadius.circular(8),
                                  //   leadingIconPath: ImagePathConstant.discCode,
                                  //   title: StringConstant.discCoupon,
                                  //   trailingIconPath: ImagePathConstant.rightArrow,
                                  // ),
                                  // sb(10),
                                  rewardShopModel
                                              ?.myRewardData?.active?.isEmpty ??
                                          true
                                      ? Container()
                                      : Text(
                                          LocalizationService().getString(
                                              'activeReward',
                                              StringConstant.activeReward),
                                          style: TextThemeFile.black16SemiBold(
                                              context)),
                                  sb(10),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: rewardShopModel
                                            ?.myRewardData?.active?.length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      final rewardData =
                                          rewardShopModel?.myRewardData?.active;
                                      return Card(
                                        shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8.0))),
                                        color: white,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sb(5),
                                            CustomListTile(
                                              leadingIconPath:
                                                  ImagePathConstant.tour,
                                              title: rewardData?[index]
                                                      .categoryName ??
                                                  "",
                                              subTitle: rewardData?[index]
                                                      .categoryDescription ??
                                                  "",
                                              widget: Container(
                                                height: 25,
                                                width: 25,
                                                color: myMatchCardBg,
                                                child: Center(
                                                    child: Text(
                                                  rewardData?[index]
                                                          .data
                                                          ?.length
                                                          .toString() ??
                                                      "0",
                                                  style: TextThemeFile
                                                      .activeText12Poppins(
                                                          context),
                                                  textAlign: TextAlign.center,
                                                )),
                                              ),
                                            ),
                                            sb(5),
                                            SizedBox(
                                              height: 170,
                                              child: ListView.builder(
                                                  itemCount: rewardData?[index]
                                                          .data
                                                          ?.length ??
                                                      0,
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  shrinkWrap: true,
                                                  itemBuilder:
                                                      (context, indexList) {
                                                    return GestureDetector(
                                                      onTap: () {
                                                        callNextScreen(
                                                            context,
                                                            AppRoute
                                                                .offDiscountDetailsPage,
                                                            argument: {
                                                              'offerDetails':
                                                                  rewardData?[index]
                                                                          .data?[
                                                                      indexList],
                                                              'screenType': 2
                                                            });
                                                      },
                                                      child: Container(
                                                        margin: const EdgeInsets
                                                            .only(
                                                            top: 5,
                                                            bottom: 5,
                                                            right: 5,
                                                            left: 10),
                                                        width: 150,
                                                        padding:
                                                            const EdgeInsets
                                                                .all(8.0),
                                                        decoration:
                                                            BoxDecoration(
                                                          borderRadius:
                                                              BorderRadius
                                                                  .circular(8),
                                                          gradient:
                                                              const LinearGradient(
                                                            begin: Alignment
                                                                .topLeft,
                                                            end: Alignment
                                                                .bottomRight,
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
                                                              imageUrl: rewardData?[
                                                                          index]
                                                                      .data?[
                                                                          indexList]
                                                                      .productImage
                                                                      .toString() ??
                                                                  ImagePathConstant
                                                                      .teamDummyImage,
                                                              fit: BoxFit.cover,
                                                              errorWidget:
                                                                  (context, url,
                                                                          err) =>
                                                                      Container(),
                                                            ),
                                                            // Image.network(rewardData?[index].data?[indexList].productImage.toString() ??"",height: 70,width: 70,),
                                                            sb(5),
                                                            Column(
                                                              crossAxisAlignment:
                                                                  CrossAxisAlignment
                                                                      .start,
                                                              mainAxisAlignment:
                                                                  MainAxisAlignment
                                                                      .end,
                                                              children: [
                                                                Text(
                                                                  rewardData?[index]
                                                                          .data?[
                                                                              indexList]
                                                                          .productName
                                                                          .toString() ??
                                                                      "",
                                                                  style: TextThemeFile
                                                                      .white11Medium(
                                                                          context),
                                                                  textAlign:
                                                                      TextAlign
                                                                          .start,
                                                                  overflow:
                                                                      TextOverflow
                                                                          .ellipsis,
                                                                  softWrap:
                                                                      true,
                                                                  maxLines: 2,
                                                                ),
                                                                sb(5),
                                                                Align(
                                                                  alignment:
                                                                      AlignmentDirectional
                                                                          .centerStart,
                                                                  child:
                                                                      Container(
                                                                    width: 90,
                                                                    decoration:
                                                                        BoxDecoration(
                                                                      color: white
                                                                          .withOpacity(
                                                                              .1),
                                                                      borderRadius:
                                                                          BorderRadius.circular(
                                                                              50),
                                                                    ),
                                                                    child: Row(
                                                                      children: [
                                                                        SvgPicture
                                                                            .asset(
                                                                          ImagePathConstant
                                                                              .goldStar,
                                                                          height:
                                                                              deviceHeight(context) * .03,
                                                                          width:
                                                                              deviceWidth(context) * .03,
                                                                        ),
                                                                        sbw(5),
                                                                        Text(
                                                                          rewardData?[index].data?[indexList].productlegendCoins.toString() ??
                                                                              "",
                                                                          style:
                                                                              TextThemeFile.white11Medium(context),
                                                                          textAlign:
                                                                              TextAlign.center,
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
                                  ),
                                  sb(10),
                                  //inactive reward list that data having expired date
                                  rewardShopModel?.myRewardData?.inactive
                                              ?.isEmpty ??
                                          true
                                      ? Container()
                                      : Text(
                                          LocalizationService().getString(
                                              'inactiveReward',
                                              StringConstant.inactiveReward),
                                          style: TextThemeFile.black16SemiBold(
                                              context)),
                                  sb(5),
                                  ListView.builder(
                                    shrinkWrap: true,
                                    physics:
                                        const NeverScrollableScrollPhysics(),
                                    itemCount: rewardShopModel
                                            ?.myRewardData?.inactive?.length ??
                                        0,
                                    itemBuilder: (context, index) {
                                      final rewardData = rewardShopModel
                                          ?.myRewardData?.inactive;
                                      return Card(
                                        shape: const RoundedRectangleBorder(
                                            borderRadius: BorderRadius.all(
                                                Radius.circular(8.0))),
                                        color: white,
                                        child: Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            sb(5),
                                            CustomListTile(
                                              leadingIconPath:
                                                  ImagePathConstant.tour,
                                              title: rewardData?[index]
                                                      .categoryName ??
                                                  "",
                                              subTitle: rewardData?[index]
                                                      .categoryDescription ??
                                                  "",
                                              widget: Container(
                                                height: 25,
                                                width: 25,
                                                color: myMatchCardBg,
                                                child: Center(
                                                    child: Text(
                                                  rewardData?[index]
                                                          .data
                                                          ?.length
                                                          .toString() ??
                                                      "0",
                                                  style: TextThemeFile
                                                      .activeText12Poppins(
                                                          context),
                                                  textAlign: TextAlign.center,
                                                )),
                                              ),
                                            ),
                                            sb(5),
                                            SizedBox(
                                              height: 170,
                                              child: ListView.builder(
                                                  itemCount: rewardData?[index]
                                                          .data
                                                          ?.length ??
                                                      0,
                                                  scrollDirection:
                                                      Axis.horizontal,
                                                  shrinkWrap: true,
                                                  itemBuilder:
                                                      (context, indexList) {
                                                    return rewardData?[index]
                                                                .data?[
                                                                    indexList]
                                                                .productImage ==
                                                            null
                                                        ? Container()
                                                        : Container(
                                                            margin:
                                                                const EdgeInsets
                                                                    .only(
                                                                    top: 5,
                                                                    bottom: 5,
                                                                    right: 5,
                                                                    left: 10),
                                                            width: 150,
                                                            padding:
                                                                const EdgeInsets
                                                                    .all(8.0),
                                                            decoration:
                                                                BoxDecoration(
                                                              borderRadius:
                                                                  BorderRadius
                                                                      .circular(
                                                                          8),
                                                              gradient:
                                                                  const LinearGradient(
                                                                begin: Alignment
                                                                    .topLeft,
                                                                end: Alignment
                                                                    .bottomRight,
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
                                                                  imageUrl: rewardData?[
                                                                              index]
                                                                          .data?[
                                                                              indexList]
                                                                          .productImage
                                                                          .toString() ??
                                                                      ImagePathConstant
                                                                          .teamDummyImage,
                                                                  fit: BoxFit
                                                                      .cover,
                                                                  errorWidget: (context,
                                                                          url,
                                                                          err) =>
                                                                      Container(),
                                                                ),
                                                                sb(5),
                                                                Column(
                                                                  crossAxisAlignment:
                                                                      CrossAxisAlignment
                                                                          .start,
                                                                  mainAxisAlignment:
                                                                      MainAxisAlignment
                                                                          .end,
                                                                  children: [
                                                                    Text(
                                                                      rewardData?[index]
                                                                              .data?[indexList]
                                                                              .productName
                                                                              .toString() ??
                                                                          "",
                                                                      style: TextThemeFile
                                                                          .white11Medium(
                                                                              context),
                                                                      textAlign:
                                                                          TextAlign
                                                                              .start,
                                                                      overflow:
                                                                          TextOverflow
                                                                              .ellipsis,
                                                                      softWrap:
                                                                          true,
                                                                      maxLines:
                                                                          2,
                                                                    ),
                                                                    sb(5),
                                                                    Align(
                                                                      alignment:
                                                                          AlignmentDirectional
                                                                              .centerStart,
                                                                      child:
                                                                          Container(
                                                                        width:
                                                                            90,
                                                                        decoration:
                                                                            BoxDecoration(
                                                                          color:
                                                                              white.withOpacity(.1),
                                                                          borderRadius:
                                                                              BorderRadius.circular(50),
                                                                        ),
                                                                        child:
                                                                            Row(
                                                                          children: [
                                                                            SvgPicture.asset(
                                                                              ImagePathConstant.goldStar,
                                                                              height: deviceHeight(context) * .03,
                                                                              width: deviceWidth(context) * .03,
                                                                            ),
                                                                            sbw(5),
                                                                            Text(
                                                                              rewardData?[index].data?[indexList].productlegendCoins.toString() ?? "",
                                                                              style: TextThemeFile.white11Medium(context),
                                                                              textAlign: TextAlign.center,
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
                                                          );
                                                  }),
                                            ),
                                            sb(8),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                  //below code can be used in future

                                  // sb(10),
                                  // Text(
                                  //   "7 Days Streak",
                                  //   style: TextThemeFile.black16SemiBold(context),
                                  // ),
                                  // sb(10),
                                  // SingleChildScrollView(
                                  //   physics: const ScrollPhysics(),
                                  //   scrollDirection: Axis.horizontal,
                                  //   child: Row(
                                  //     children: [
                                  //       dayStreaks("Day 1", () {
                                  //         setState(() {onTapClaim1 = true;});
                                  //       },onTapClaim1 == true ? black : activeText),
                                  //       dayStreaks("Day 2",  () {
                                  //         setState(() {onTapClaim2 = true;});
                                  //       },onTapClaim2 == true ? black : activeText),
                                  //       dayStreaks("Day 3",  () {
                                  //         setState(() {onTapClaim3 = true;});
                                  //       },onTapClaim3 == true ? black : activeText),
                                  //       dayStreaks("Day 4",  () {
                                  //         setState(() {onTapClaim4 = true;});
                                  //       },onTapClaim4 == true ? black : activeText),
                                  //       dayStreaks("Day 5",  () {
                                  //         setState(() {onTapClaim5 = true;});
                                  //       },onTapClaim5 == true ? black : activeText),
                                  //       dayStreaks("Day 6",  () {
                                  //         setState(() {onTapClaim6 = true;});
                                  //       },onTapClaim6 == true ? black : activeText),
                                  //       dayStreaks("Day 7",  () {
                                  //         setState(() {onTapClaim7 = true;});
                                  //       },onTapClaim7 == true ? black : activeText),
                                  //
                                  //     ],
                                  //   ),
                                  // )
                                  // SizedBox(
                                  //   //height: deviceHeight(context)*.15,
                                  //   child: ListView.builder(
                                  //     itemCount: listsData.length,
                                  //     shrinkWrap: true,
                                  //     scrollDirection: Axis.horizontal,
                                  //     itemBuilder: (context, index) {
                                  //       return Container(
                                  //         margin:const EdgeInsets.only(right: 8.0),
                                  //         padding: const EdgeInsets.all(12.0),
                                  //       //  height: 105,
                                  //         width: deviceWidth(context) * .23,
                                  //         decoration: BoxDecoration(
                                  //           color: white,
                                  //           borderRadius: BorderRadius.circular(8),
                                  //         ),
                                  //         child: Column(
                                  //           crossAxisAlignment: CrossAxisAlignment.center,
                                  //           children: [
                                  //             Text(
                                  //               listsData[index],
                                  //               style: TextThemeFile.black10BoldPoppins(context),
                                  //             ),
                                  //             sb(5),
                                  //             Row(
                                  //               mainAxisAlignment: MainAxisAlignment.center,
                                  //               children: [
                                  //                 SvgPicture.asset(
                                  //                   ImagePathConstant.goldStar,
                                  //                   height: 17,
                                  //                   width: 17,
                                  //                 ),
                                  //                 sbw(5),
                                  //                 Text(
                                  //                   "245",
                                  //                   style:
                                  //                       TextThemeFile.activeText15Poppins(context),
                                  //                 ),
                                  //               ],
                                  //             ),
                                  //             sb(8),
                                  //             CustomButton(
                                  //               title: "CLAIM",
                                  //               onPress: () {
                                  //                 setState(() {
                                  //                   onTapClaim = true;
                                  //                 });
                                  //               },
                                  //               padding: EdgeInsets.all(4),
                                  //               margin: EdgeInsets.zero,
                                  //               bgColor: onTapClaim == true ? black : activeText,
                                  //               // height: 26,
                                  //               // width: 64,
                                  //               borderRadius: 68,
                                  //                textStyle: TextThemeFile.white12BoldPoppins(context),
                                  //             )
                                  //           ],
                                  //         ),
                                  //       );
                                  //     },
                                  //   ),
                                  //  )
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
