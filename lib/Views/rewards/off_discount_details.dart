import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:intl/intl.dart';
import 'package:lottie/lottie.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Model/reward_shop_model.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/all_repo/reward_repo.dart';
import 'package:fantasy_app/bloc_files/reward/reward_cubit.dart';
import 'package:fantasy_app/main.dart';
//ignore: must_be_immutable
class OffDiscountDetails extends StatefulWidget {
  CategoryData? offerDetails ;
  dynamic screenType ;
  OffDiscountDetails({super.key,this.offerDetails,this.screenType});

  @override
  State<OffDiscountDetails> createState() => _OffDiscountDetailsState();
}

class _OffDiscountDetailsState extends State<OffDiscountDetails> {
  final RewardRepo rewardRepo= RewardRepo();

  RewardShopModel? rewardShopModel;

  String? formattedDate;

  @override
  void initState() {
    DeveloperModeChecker.checkAndShowDialog(context);
    DeveloperModeChecker.closeDialog(context);// TODO: implement initState
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    //for insufficient condition
    final bool hasSufficientBalance = (int.parse(totalLegendCoins.toString())) > (widget.offerDetails?.productlegendCoins ?? 0);
    return BlocProvider(
  create: (context) => RewardCubit(rewardRepo),
  child: BlocListener<RewardCubit, RewardState>(
  listener: (context, state) {
    if(state is RewardSuccess){
      //initialize the model and get data from api in success state
      rewardShopModel= state.rewardData;
      AppPreference.setString(
          StringConstant.totalLegendCoins, rewardShopModel?.rewardData?.legendCoins.toString() );
      //open the reward popup with details after success
      showModalBottomSheet(isDismissible: false,
        context: context,
        backgroundColor: white,
        shape: const RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
        ),
        isScrollControlled: true,
        builder: (context) => claimedBottomSheet(context,widget.offerDetails?.productName, widget.offerDetails?.productShortDescription,),
      );
    }
    if(state is RewardErrorState){
      //throws error message
      showTopSnackBar(context, state.error, errorToast);
    }
  },
  child: BlocBuilder<RewardCubit, RewardState>(
  builder: (context, state) {
    if(state is RewardInitial)  {
      DateTime dateTime = DateTime.parse(widget.offerDetails?.expiryDate ??"");
      // Format the DateTime object to the desired format
       formattedDate = DateFormat('dd MMM, yyyy').format(dateTime);
    }
    return PopScope(
      canPop: false,
      onPopInvoked: (bool didPop) async {
        callNextScreenWithEnd(context, AppRoute.dashBoardViewPage,
            argument: {'index': 2});
      },
      child: Scaffold(backgroundColor: white,
        body: (state is RewardLoadingState)?showProgressBar():Stack(
          children: [
        Column(crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.max,
                children: [
                  Container(
                    height: deviceHeight(context) * .45,
                    width: deviceWidth(context),
                    padding: const EdgeInsets.all(8.0),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft, end: Alignment.bottomRight,
                        colors: [dashboardGradient1, dashboardGradient2],
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.only(top: 40.0, left: 10),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          GestureDetector(
                            onTap: () {
                              pop(navigatorKey.currentContext??context);
                            },
                            child: CircleAvatar(
                              radius: 20,
                              backgroundColor: white.withOpacity(.25),
                              child: SvgPicture.asset(
                                ImagePathConstant.backArrow,colorFilter: const ColorFilter.mode(white, BlendMode.srcIn),
                              ),
                            ),
                          ),
                          sb(10),
                          Center(
                            child: CachedNetworkImage(
                              height: deviceHeight(context) * .3,
                              width: deviceWidth(context)*.8,
                              imageUrl:   widget.offerDetails?.productImage  ??
                                  ImagePathConstant.teamDummyImage, fit: BoxFit.cover,
                              errorWidget: (context, url, err) =>
                                  Container(),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(widget.offerDetails?.productName ?? "",
                              style: TextThemeFile.black16SemiBold(context)),
                          //from reward shop screen
                          if (widget.screenType == 1)
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                sb(8),
                                Row(
                                  children: [
                                    SvgPicture.asset(
                                      ImagePathConstant.goldStar, height: 17, width: 17,
                                    ),
                                    sbw(5),
                                    Text(widget.offerDetails?.productlegendCoins.toString() ?? "",
                                        style: TextThemeFile.black18Bold(context)),
                                  ],
                                ),
                                sb(8),
                                Text(widget.offerDetails?.productDescription ?? "",
                                    style: TextThemeFile.activeText10Poppins(context)),
                                sb(15),
                                customCard(context,
                                  widget.offerDetails?.productCategory ??"",
                                    LocalizationService().getString('maxRedemptions', StringConstant.maxRedemptions) ,widget.offerDetails?.maxRedemptionsPerUser==null?"-": widget.offerDetails?.maxRedemptionsPerUser.toString() ?? "-",
                                    LocalizationService().getString('contestLimit', StringConstant.contestLimit) ,widget.offerDetails?.contestJoinLimit==null?"-":  widget.offerDetails?.contestJoinLimit.toString() ?? "-",
                                    title4: LocalizationService().getString('redeemed', StringConstant.redeemed) ,value4:widget.offerDetails?.claimCount==null?"-":  widget.offerDetails?.claimCount.toString() ?? "-",
                                    LocalizationService().getString('validUntil', StringConstant.validUntil), formattedDate ?? "-",
                                    value5:widget.offerDetails?.maxParticipants.toString() ??""
                                ),
                                sb(15),
                                Text(LocalizationService().getString('howRedeem', StringConstant.howRedeem),
                                  style: TextThemeFile.black16SemiBold(context),
                                ),
                                Text("1. ${LocalizationService().getString('redeemDetails1', StringConstant.redeemDetails1)}",
                                  style: TextThemeFile.activeText10Poppins(context),
                                ),
                                Text("2. ${LocalizationService().getString('redeemDetails2', StringConstant.redeemDetails2)}",
                                  style: TextThemeFile.activeText10Poppins(context),
                                ),
                                Text("3. ${LocalizationService().getString('redeemDetails3', StringConstant.redeemDetails3)}",
                                  style: TextThemeFile.activeText10Poppins(context),
                                ),
                                sb(15),
                                Container(
                                  decoration: BoxDecoration(
                                    color: fieldBoxBg,
                                    border: Border.all(color: arrowBackground, width: 2),
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                  padding: const EdgeInsets.all(8.0),
                                  child: InkWell(
                                    onTap: () {
                                      callNextScreen(context, AppRoute.webView,
                                          argument: {'screenName': '21'});
                                    },
                                    child: Row(
                                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                      children: [
                                        Text(
                                            LocalizationService().getString('term', StringConstant.term),
                                            style: TextThemeFile.black16SemiBold(context)),
                                        const Spacer(),
                                        SvgPicture.asset(
                                          ImagePathConstant.rightArrow, height: 20, width: 20,
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                                sb(100)
                              ],
                            )
                          //from my reward shop
                          else
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                widget.offerDetails?.maxDicountAmount==null?Container(): Padding(
                                  padding: const EdgeInsets.only(top: 15.0),
                                  child: Text("₹${widget.offerDetails?.maxDicountAmount} left",style: TextThemeFile.red16SemiBold(context)),
                                ),
                                sb(15),
                                customCard(context,
                                  widget.offerDetails?.productCategory ??"",
                                  LocalizationService().getString('totalAmount', StringConstant.totalAmount), widget.offerDetails?.maxDicountAmount==null?"-":"₹${widget.offerDetails?.maxDicountAmount}",
                                  LocalizationService().getString('maxLimitPerMatch', StringConstant.maxLimitPerMatch) ,widget.offerDetails?.maxDicountAmount==null?"-": "₹${widget.offerDetails?.maxDicountAmount}",
                                  LocalizationService().getString('validUntil', StringConstant.validUntil) , formattedDate ?? "-",
                                ),
                                sb(15),
                                Text(LocalizationService().getString('rewardOffer', StringConstant.rewardOffer),
                                  style: TextThemeFile.black16SemiBold(context),
                                ),
                                sb(10),
                                RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: LocalizationService().getString('typesOffer', StringConstant.typesOffer),
                                          style: TextThemeFile.activeText10Poppins(context)),
                                      TextSpan(
                                          text:LocalizationService().getString('legend11', StringConstant.legend11),
                                          style: TextThemeFile.black13SemiBoldPoppins(context))
                                    ])),
                                sb(15),
                                RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: LocalizationService().getString('discBonus', StringConstant.discBonus),
                                          style: TextThemeFile.activeText14SemiBold(context)),
                                      TextSpan(
                                          text:LocalizationService().getString('discBonusDetail', StringConstant.discBonusDetail),
                                          style: TextThemeFile.activeText10Poppins(context))
                                    ])),
                                RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: LocalizationService().getString('freeEntry', StringConstant.freeEntry),
                                          style: TextThemeFile.activeText14SemiBold(context)),
                                      TextSpan(
                                          text:LocalizationService().getString('freeEntryDetail', StringConstant.freeEntryDetail),
                                          style: TextThemeFile.activeText10Poppins(context))
                                    ])),
                                RichText(
                                    text: TextSpan(children: [
                                      TextSpan(
                                          text: LocalizationService().getString('discEntry', StringConstant.discEntry),
                                          style: TextThemeFile.activeText14SemiBold(context)),
                                      TextSpan(
                                          text:LocalizationService().getString('discEntryDetail', StringConstant.discEntryDetail),
                                          style: TextThemeFile.activeText10Poppins(context))
                                    ])),
                                sb(15),
                                Text(LocalizationService().getString('offersCanUse', StringConstant.offersCanUse),
                                  style: TextThemeFile.blackBg14SemiBoldPoppins(context),
                                ),
                                sb(10),
                                Text(LocalizationService().getString('discountCoupons', StringConstant.discountCoupons),
                                  style: TextThemeFile.activeText10Poppins(context),
                                ),
                                Text(LocalizationService().getString('discountPasses', StringConstant.discountPasses),
                                  style: TextThemeFile.activeText10Poppins(context),
                                ),
                              ],
                            )
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            //from reward shop screen
            widget.screenType==1?   Align(
              alignment: Alignment.bottomCenter,
              child: SizedBox(height: 90,
                child: Card(margin: EdgeInsets.zero,
                    elevation: 20.2,    color: white,
                    shape: const RoundedRectangleBorder(
                      borderRadius: BorderRadius.zero,
                    ),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        if (!hasSufficientBalance) ...[
                          Padding(
                            padding: const EdgeInsets.symmetric(horizontal: 8.0),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Row(
                                  children: [
                                    Text(  LocalizationService().getString('insufficientBalance', StringConstant.insufficientBalance),
                                       style: TextThemeFile.black10PoppinsRegular(context),
                                    ),
                                    sbw(5),
                                    SvgPicture.asset(
                                      ImagePathConstant.goldStar,
                                      height: 16, width: 16,),
                                    sbw(3),
                                    Text(
                                      totalLegendCoins.toString(),
                                      style: TextThemeFile.black10BoldPoppins(context),
                                    ),
                                  ],
                                ),
                                GestureDetector(
                                  onTap: () {
                                    callNextScreen(context, AppRoute.earnMorePage);
                                  },
                                  child: Text(  LocalizationService().getString('earnRewardCoins', StringConstant.earnRewardCoins),
                                    style: TextThemeFile.underlineBlack10(context),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                        CustomButton(
                          title:"",
                          titleWidget:widget.offerDetails?.maxRedemptionsPerUser==widget.offerDetails?.claimCount?Text("Maximum Redemption by User", style: TextThemeFile.white12BoldPoppins(context)): Row(mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(hasSufficientBalance ? LocalizationService().getString('claimNow', StringConstant.claimNow):
                              LocalizationService().getString('getReward', StringConstant.getReward),
                                  style: TextThemeFile.white12BoldPoppins(context)),
                              sbw(8),
                              SvgPicture.asset(
                                ImagePathConstant.goldStar, height: 17, width: 17,),
                              //in future code will use
                              // sbw(5),
                              // Text(
                              //   "245",
                              //   style: TextThemeFile.lineThroughWhite12(context),
                              // ),
                              sbw(5),
                              Text(widget.offerDetails?.productlegendCoins.toString()  ?? "",
                                style: TextThemeFile.white12BoldPoppins(context),
                              ),
                            ],
                          ),
                          onPress:hasSufficientBalance ? () {
                            if(widget.offerDetails?.maxRedemptionsPerUser!=widget.offerDetails?.claimCount)  {
                              context.read<RewardCubit>().claimReward(widget.offerDetails?.sId, widget.offerDetails?.productlegendCoins);
                            }
                          }:null,
                          padding: const EdgeInsets.all(12.0), margin: const EdgeInsets.all(8),
                          bgColor:(!hasSufficientBalance || widget.offerDetails?.maxRedemptionsPerUser==widget.offerDetails?.claimCount)? black.withOpacity(.5):green,
                          borderRadius: 68,
                          textStyle: TextThemeFile.white12BoldPoppins(context),
                        ),
                        // sb(5),
                      ],
                    )),
              ),
            ) :Container()
          ],
        ),
      ),
    );
  },
),
),
);
  }

  //card showing details of reward claim , expiry
  Widget customCard(BuildContext context,String productCategory,String title1,
   String value1, String title2, String value2,
   String title3, String value3,{
        String? title4,
        String? value4,
        String? value5
      }){
    return Card(
      color: white, elevation: 3,
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
           Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(  productCategory=="Lucky Draw"?LocalizationService().getString('resulToAnnounced', StringConstant.resulToAnnounced):title1, style: TextThemeFile.activeText10Poppins(context)),
                Text(value1, style: TextThemeFile.black13Bold(context)),
              ],
            ),
            productCategory=="Lucky Draw"|| productCategory=="Tour Passes"?Container(): sb(5),
            productCategory=="Lucky Draw"|| productCategory=="Tour Passes"?Container(): Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title2, style: TextThemeFile.activeText10Poppins(context)),
                Text(value2, style: TextThemeFile.black13Bold(context)),
              ],
            ),
            if (title4 != null && value4 != null) ...[
              sb(5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(productCategory=="Lucky Draw"? LocalizationService().getString('maxParticipants', StringConstant.maxParticipants):title4, style: TextThemeFile.activeText10Poppins(context)),
                  Text(productCategory=="Lucky Draw"?value5.toString():value4 , style: TextThemeFile.black13Bold(context)),
                ],
              ),
            ],
         sb(5),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(title3, style: TextThemeFile.activeText10Poppins(context)),
                Text(value3, style: TextThemeFile.black13Bold(context)),
              ],
            ),
          ],
        ),
      ),
    );
  }

  //bottom sheet for claimed reward
  Widget claimedBottomSheet(BuildContext context,  String? title,
  String? subtitle){
    return  Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          sb(10),
          Lottie.asset('assets/reward.json',height: 120) ,
          sb(20),
          Text(title ??"",
            style: TextThemeFile.black18Bold(context),
            textAlign: TextAlign.center,
          ),
          sb(10),
          Text(subtitle ??"",
            style: TextThemeFile.activeText14Poppins(context),
            textAlign: TextAlign.center,
          ),
          sb(20),
          CustomButton(
            title:LocalizationService().getString('okGotIt', StringConstant.okGotIt),
            onPress: () {
              callNextScreenAndClearStack(context, AppRoute.dashBoardViewPage,
                  argument: {'index': 2});
            },
            padding: const EdgeInsets.all(16), margin: const EdgeInsets.all(8),
            bgColor:green, borderRadius: 10,
            textStyle: TextThemeFile.white12BoldPoppins(context),
          ),
          sb(20),
        ],
      ),
    );
  }
}
