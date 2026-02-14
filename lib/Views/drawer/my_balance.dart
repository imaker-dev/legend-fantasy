import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_list_tile.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/verify_detail_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/bloc_files/verify_details/verify_details_cubit.dart';
import 'package:fantasy_app/main.dart';

class MyBalance extends StatefulWidget {
  const MyBalance({super.key});

  @override
  State<MyBalance> createState() => _MyBalanceState();
}

class _MyBalanceState extends State<MyBalance> {
  String? balance;
  VerifyDetailModel? verifyDetailModel;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => VerifyDetailsCubit(),
      child: BlocListener<VerifyDetailsCubit, VerifyDetailsState>(
        listener: (context, state) {
          if (state is VerifySucessState) {
            //data get from api success
            verifyDetailModel = state.verifyDetailModel;
            AppPreference.setString(StringConstant.balance,
                verifyDetailModel?.data?.first.balance.toString());
          }
        },
        child: BlocBuilder<VerifyDetailsCubit, VerifyDetailsState>(
          builder: (context, state) {
            if (state is VerifyDetailsInitial) {
              DeveloperModeChecker.checkAndShowDialog(context);
              DeveloperModeChecker.closeDialog(context);
              //api calling to get verify status
              context.read<VerifyDetailsCubit>().getVerifyStatus();
            }
            return Scaffold(
                backgroundColor: bodyBg,
                appBar: PreferredSize(
                  preferredSize: const Size.fromHeight(55),
                  child: GradientAppBar(
                    title: LocalizationService().getString(
                        'myBalance', StringConstant.myBalance.toUpperCase()),
                  ),
                ),
                body: (state is VerifyLoadingState ||
                        state is VerifyDetailsInitial)
                    ? Center(
                        child: showProgressBar(),
                      )
                    : SingleChildScrollView(
                        child: Column(
                          children: [
                            Container(
                              width: deviceWidth(context),
                              decoration: BoxDecoration(
                                  color: white,
                                  borderRadius: BorderRadius.circular(10)),
                              margin: const EdgeInsets.all(16),
                              child: Column(
                                children: [
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 24, right: 16, left: 16),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocalizationService().getString(
                                                  'totalBalanceTitle',
                                                  StringConstant
                                                      .totalBalanceTitle),
                                              style: TextThemeFile
                                                  .activeText11Poppins(context),
                                            ),
                                            Text(
                                              '${StringConstant.rupeesTitle.trim()}${formatToIndianCurrency(verifyDetailModel?.data?.first.balance ?? "0")}',
                                              style: TextThemeFile.black24(
                                                  context),
                                            ),
                                          ],
                                        ),
                                        CustomButton(
                                          title: LocalizationService()
                                              .getString('addCashTitle',
                                                  StringConstant.addCashTitle),
                                          onPress: () async {
                                            //redirection and on back update the verify status from api
                                            callNextScreenThen(context,
                                                AppRoute.addCashViewPage,
                                                (then) {
                                              context
                                                  .read<VerifyDetailsCubit>()
                                                  .getVerifyStatus();
                                            });
                                          },
                                          padding: const EdgeInsets.only(
                                              top: 8,
                                              right: 16,
                                              left: 16,
                                              bottom: 8),
                                          margin: const EdgeInsets.all(5),
                                          bgColor: green,
                                          height: getHeight(45, context),
                                          width: deviceWidth(context) * 0.3,
                                          borderRadius: 25,
                                          textStyle:
                                              TextThemeFile.white12w600Poppins(
                                                  context),
                                        )
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                      top: 24,
                                      right: 16,
                                      left: 16,
                                    ),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocalizationService().getString(
                                                  'winningBalanceTitle',
                                                  StringConstant
                                                      .winningBalanceTitle),
                                              style: TextThemeFile
                                                  .activeText11Poppins(context),
                                            ),
                                            Text(
                                              '${StringConstant.rupeesTitle.trim()}${formatToIndianCurrency(verifyDetailModel?.data?.first.eligibleWithdraw ?? "0")}',
                                              style: TextThemeFile.black24(
                                                  context),
                                            ),
                                          ],
                                        ),
                                        if ((verifyDetailModel?.data?.first
                                                    .mobileNumberVerify ??
                                                false) &&
                                            (verifyDetailModel
                                                    ?.data?.first.emailVerify ??
                                                false) &&
                                            (verifyDetailModel
                                                    ?.data?.first.panStatus ==
                                                'Verified') &&
                                            (verifyDetailModel?.data?.first
                                                    .bankAccountStatus ==
                                                'Verified')) ...[
                                          if (verifyDetailModel
                                                  ?.data?.first.walletActive ??
                                              true)
                                            CustomButton(
                                              title: LocalizationService()
                                                  .getString(
                                                      'withdraw',
                                                      StringConstant.withdraw
                                                          .toUpperCase()),
                                              onPress: () async {
                                                // print("verifyDetailModel?.data?.first ${verifyDetailModel?.data?.first.minimumWidrawAmount}");
                                                if (double.parse(
                                                        verifyDetailModel
                                                                ?.data
                                                                ?.first
                                                                .eligibleWithdraw
                                                                .toString() ??
                                                            "0") >=
                                                    100) {
                                                  callNextScreenThen(context,
                                                      AppRoute.withDrawAmount,
                                                      (then) {
                                                    context
                                                        .read<
                                                            VerifyDetailsCubit>()
                                                        .getVerifyStatus();
                                                  }, argument: {
                                                    'verifyDetailData':
                                                        verifyDetailModel
                                                            ?.data?.first
                                                  });
                                                }
                                              },
                                              padding: const EdgeInsets.only(
                                                  top: 8,
                                                  right: 16,
                                                  left: 16,
                                                  bottom: 8),
                                              margin: const EdgeInsets.only(
                                                  right: 5),
                                              bgColor: transparent,
                                              borderRadius: 25,
                                              textStyle: TextThemeFile
                                                  .activeText12BoldPoppins(
                                                      context),
                                              borderColor: activeText,
                                              borderWith: 1.5,
                                            )
                                        ] else ...[
                                          CustomButton(
                                            title: LocalizationService()
                                                .getString(
                                                    'verifyToWithdraw',
                                                    StringConstant
                                                        .verifyToWithdraw),
                                            onPress: () {
                                              //redirection and on back update the verify status from api
                                              callNextScreenThen(context,
                                                  AppRoute.myBalanceSecondPage,
                                                  (then) {
                                                context
                                                    .read<VerifyDetailsCubit>()
                                                    .getVerifyStatus();
                                              }, argument: {
                                                'isAllVerify': false
                                              });
                                            },
                                            padding: const EdgeInsets.only(
                                                top: 10,
                                                right: 16,
                                                left: 16,
                                                bottom: 10),
                                            margin: const EdgeInsets.all(5),
                                            bgColor: transparent,
                                            borderRadius: 25,
                                            textStyle: TextThemeFile
                                                .activeText12BoldPoppins(
                                                    context),
                                            borderColor: activeText,
                                            borderWith: 1.5,
                                          )
                                        ]
                                      ],
                                    ),
                                  ),
                                  Container(
                                    margin: const EdgeInsets.only(
                                        top: 24,
                                        right: 16,
                                        left: 16,
                                        bottom: 20),
                                    child: Row(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        Column(
                                          crossAxisAlignment:
                                              CrossAxisAlignment.start,
                                          children: [
                                            Text(
                                              LocalizationService().getString(
                                                  'discountBonusTitle',
                                                  StringConstant
                                                      .discountBonusTitle),
                                              style: TextThemeFile
                                                  .activeText11Poppins(context),
                                            ),
                                            Text(
                                              '${StringConstant.rupeesTitle.trim()}${formatToIndianCurrency(verifyDetailModel?.data?.first.bonus.toString() ?? "0")}',
                                              style: TextThemeFile.black24(
                                                  context),
                                            ),
                                          ],
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),
                            ),
                            Padding(
                              padding: const EdgeInsets.all(14.0),
                              child: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      callNextScreen(
                                          context, AppRoute.myTransactionsPage);
                                    },
                                    child: CustomListTile(
                                      height: deviceHeight(context) * 0.07,
                                      radius: BorderRadius.circular(12),
                                      title: LocalizationService().getString(
                                          'myTransaction',
                                          StringConstant.myTransaction),
                                      trailingIconPath:
                                          ImagePathConstant.rightArrow,
                                    ),
                                  ),
                                  // sb(10),
                                  // GestureDetector(
                                  //   onTap: () {
                                  //     callNextScreen(context, AppRoute.managePaymentsPage);
                                  //   },
                                  //   child: CustomListTile(
                                  //     height: deviceHeight(context) * 0.07,
                                  //     radius: BorderRadius.circular(12),
                                  //     title:LocalizationService().getString('managePayments',StringConstant.managePayments),
                                  //     subTitle: LocalizationService().getString('addRemove',StringConstant.addRemove),
                                  //     trailingIconPath: ImagePathConstant.rightArrow,
                                  //   ),
                                  // ),
                                  sb(10),
                                  if ((verifyDetailModel?.data?.first
                                              .mobileNumberVerify ??
                                          false) &&
                                      (verifyDetailModel
                                              ?.data?.first.emailVerify ??
                                          false) &&
                                      (verifyDetailModel
                                              ?.data?.first.panStatus ==
                                          'Verified') &&
                                      (verifyDetailModel
                                              ?.data?.first.bankAccountStatus ==
                                          'Verified')) ...[
                                    GestureDetector(
                                      onTap: () {
                                        callNextScreen(context,
                                            AppRoute.myBalanceSecondPage,
                                            argument: {"isAllVerify": true});
                                      },
                                      child: CustomListTile(
                                        height: deviceHeight(context) * 0.07,
                                        radius: BorderRadius.circular(12),
                                        title: LocalizationService().getString(
                                            'myKycDetails',
                                            StringConstant.myKycDetails),
                                        subTitle: LocalizationService()
                                            .getString(
                                                'myKycDetailsView',
                                                StringConstant
                                                    .myKycDetailsView),
                                        trailingIconPath:
                                            ImagePathConstant.rightArrow,
                                      ),
                                    ),
                                    sb(10),
                                  ],
                                  GestureDetector(
                                    onTap: () {
                                      callNextScreen(
                                          context, AppRoute.inviteFriendsPage);
                                    },
                                    child: CustomListTile(
                                      height: deviceHeight(context) * 0.09,
                                      radius: BorderRadius.circular(12),
                                      title: LocalizationService().getString(
                                          'inviteCollect',
                                          StringConstant.inviteCollect),
                                      subTitle: LocalizationService().getString(
                                          'inviteFriends',
                                          StringConstant.inviteFriends),
                                      trailingIconPath:
                                          ImagePathConstant.rightArrow,
                                    ),
                                  ),
                                  if (betaVersion != '') ...[
                                    Container(
                                      color: lightRed.withOpacity(.6),
                                      margin: const EdgeInsets.only(top: 20),
                                      padding: const EdgeInsets.all(16.0),
                                      child: Text(
                                        "*Note: $betaVersion",
                                        style: TextThemeFile.red13MediumPoppins(
                                            context),
                                      ),
                                    ),
                                  ],
                                ],
                              ),
                            ),
                          ],
                        ),
                      ));
          },
        ),
      ),
    );
  }
}
