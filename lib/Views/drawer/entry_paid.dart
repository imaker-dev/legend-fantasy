import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_dashed_border.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_transaction_model.dart';

class EntryPaid extends StatelessWidget {
  final String screenType;
  final DataTransactionDeposit data;
   const EntryPaid({super.key, required this.screenType,required this.data});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: inviteBackground,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(
          title: screenType == '1'
              ? LocalizationService().getString('entryPaid', StringConstant.entryPaid).toUpperCase()
              : screenType == '2'
              ? LocalizationService()
                  .getString('winnings', StringConstant.winnings).toUpperCase()
                  .toUpperCase()
              : screenType == '3'
              ? LocalizationService()
              .getString('refund', StringConstant.refund).toUpperCase():'',
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
              decoration: BoxDecoration(
                color: screenType == '1'
                    ? myMatchCardBg
                    : screenType == '2'
                        ? entryPaidDarkGreen.withOpacity(0.1)
                        : myMatchCardBg,
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        RichText(
                            text: TextSpan(children: [
                          TextSpan(
                              text: StringConstant.rupeesTitle.trim(),
                              style: TextThemeFile.darkGreen32Bold(context)),
                          TextSpan(
                              text:data.winningAmount.abs()==0?data.contestDetails?.entryFee:data.winningAmount.abs().toString(),
                              style: TextThemeFile.darkGreen32BoldKunnari(context))
                        ])),
                        Text(
                          screenType == '3'?'${StringConstant.refunded} - ${formatToIST(data.createdAt.toString())}':'${StringConstant.successful} - ${formatToIST(data.createdAt.toString())}',
                          style: TextThemeFile.black14RegularPoppins(context),
                        )
                      ],
                    ),
                  ),
                  screenType == '1'
                      ? Container(
                          height: 40, width: 40,
                          padding: const EdgeInsets.only(left: 10, right: 10),
                          decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: splashBgColor.withOpacity(0.1)),
                          child: SvgPicture.asset(
                            ImagePathConstant.contestEntry,
                          ),
                        )
                      : screenType == '2'
                          ? Image.asset(
                              ImagePathConstant.colorfulMedalImage,height: 48,width: 48,
                            ) : Container()
                ],
              ),
            ),
            sb(10),
            if (screenType == '1') ...[
              Padding(
                  padding: const EdgeInsets.only(left: 16, right: 16, bottom: 10),
                  child: Text( LocalizationService().getString('paidFrom', StringConstant.paidFrom),
                    style: TextThemeFile.black14MediumPoppins(context),
                  )),
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                padding: const EdgeInsets.only(top: 4, bottom: 4),
                decoration: BoxDecoration(
                    color: white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: myMatchCardBg, width: 1)),
                child: Column(
                  children: [
                    Container(margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ImagePathConstant.download2,
                            height: 24, width: 24,
                          ),
                          sbw(5),
                          Expanded(
                            child: Row(
                              children: [
                                Text( LocalizationService().getString('amountUnUtilised', StringConstant.amountUnUtilised),
                                  style: TextThemeFile.black13MediumPoppins(context),
                                ),
                                sbw(7),
                                const Icon(
                                  Icons.info_outline, size: 15,
                                )
                              ],
                            ),
                          ),
                          Text(
                            '${StringConstant.rupeesTitle.trim()}${double.parse(data.contestDetails?.entryFee??'0')-double.parse(data.bonusUsed.toString())}',
                            style: TextThemeFile.black13MediumPoppins(context),
                          )
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Row(
                        children: [
                          const Icon(
                            Icons.emoji_events_outlined,
                            size: 24, color: black,
                          ),
                          sbw(5),
                          Expanded(
                            child: Text(LocalizationService().getString('winnings', StringConstant.winnings),
                              style: TextThemeFile.black13MediumPoppins(context),
                            ),
                          ),
                          Text('${StringConstant.rupeesTitle.trim()}0',
                            style: TextThemeFile.black13MediumPoppins(context),
                          )
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ImagePathConstant.discountBonusSvg,
                            height: 24, width: 24,
                          ),
                          sbw(5),
                          Expanded(
                            child: Text(LocalizationService().getString('discountBonus', StringConstant.discountBonus),
                              style: TextThemeFile.black13MediumPoppins(context),
                            ),
                          ),
                          Text(StringConstant.rupeesTitle.trim()+data.bonusUsed.toString(),
                            style: TextThemeFile.black13MediumPoppins(context),
                          )
                        ],
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.only(top: 15),
                      child: CustomPaint(
                        size: const Size.fromHeight(5),
                        painter: CustomDashedBorder(
                            dashWidth: 8, dashSpace: 2,
                            strokeWidth: 0.5, color: black),
                      ),
                    ),
                    Container(
                      margin: const EdgeInsets.fromLTRB(10, 10, 10, 10),
                      child: Row(
                        children: [
                          SvgPicture.asset(
                            ImagePathConstant.ticketSvg,
                            height: 24, width: 24,
                          ),
                          sbw(5),
                          Expanded(
                            child: Text( LocalizationService().getString('totalEntry', StringConstant.totalEntry),
                              style: TextThemeFile.black13SemiBoldPoppins(context),
                            ),
                          ),
                          Text(
                            '${StringConstant.rupeesTitle.trim()}${data.contestDetails?.entryFee}',
                            style: TextThemeFile.black13SemiBoldPoppins(context),
                          )
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                padding: const EdgeInsets.fromLTRB(12, 16, 12, 16),
                decoration: BoxDecoration(color: white,
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: myMatchCardBg, width: 1)),
                child: Row(
                  children: [
                    Image.asset(
                      ImagePathConstant.fillDiscountBonusSvg,
                      height: 24, width: 24,
                    ),
                    sbw(10),
                    Expanded(
                        child: Text(LocalizationService().getString('offerApplied', StringConstant.offerApplied),
                      style: TextThemeFile.black14MediumPoppins(context),
                    )),
                    const Icon(
                      Icons.arrow_forward_ios_outlined,
                      color: black, size: 20,
                    )
                  ],
                ),
              ),
            ],
            Padding(
                padding: const EdgeInsets.only(left: 16, right: 16, bottom: 10),
                child: Text(LocalizationService().getString('contestDetails', StringConstant.contestDetails),
                  style: TextThemeFile.black14MediumPoppins(context),
                )),
            Container(
                margin: const EdgeInsets.fromLTRB(16, 0, 16, 20),
                decoration: BoxDecoration(color: white,
                    borderRadius: BorderRadius.circular(9),
                    border: Border.all(color: entryPaidDivider.withOpacity(0.2), width: 1)),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.only(left: 16, right: 16, top: 3, bottom: 3),
                      decoration: BoxDecoration(
                          border: Border(bottom: BorderSide(
                                  color: entryPaidDivider.withOpacity(0.2),
                                  width: 1))),
                      child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Flexible(
                            child: Text(
                              data.contestDetails?.seriesName.toString() ??"",
                              style: TextThemeFile.activeText12MediumPoppins(context),
                            ),
                          ),
                          Text(
                            data.contestDetails?.sportId=='2'?StringConstant.footBallTitle:  data.contestDetails?.sportId=='3'?
                            StringConstant.basketBallTitle :  data.contestDetails?.sportId=='4'?
                            StringConstant.baseBallTitle :StringConstant.cricketTitle,
                            style: TextThemeFile.activeText10NormalPoppins(context),
                          )
                        ],
                      ),
                    ),
                    Container(
                      margin:const EdgeInsets.only(top: 13, left: 17, right: 17, bottom: 11),
                      child: Row(
                        children: [
                          CachedNetworkImage(
                              imageUrl: data.matchDetails?.team1?.image?? ImagePathConstant.teamDummyImage,
                              height: 27, width: 24,
                              placeholder: (context, url) =>
                                  Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(
                                  ImagePathConstant.teamDummyImage)),
                          sbw(6),
                          Text(
                            data.matchDetails?.team1?.teamSName ??"",
                            style: TextThemeFile.black14SemiBoldPoppins(context),
                          ),
                          const Expanded(child: SizedBox()),
                          Text(
                            data.matchDetails?.team2?.teamSName ??"",
                            style: TextThemeFile.black14SemiBoldPoppins(context),
                          ),
                          sbw(6),
                          CachedNetworkImage(
                              imageUrl:data.matchDetails?.team2?.image?? ImagePathConstant.teamDummyImage,
                              height: 27, width: 24,
                              placeholder: (context, url) =>
                                  Image.network(ImagePathConstant.teamDummyImage),
                              errorWidget: (context, url, error) => Image.network(
                                  ImagePathConstant.teamDummyImage)),
                        ],
                      ),
                    ),
                    Container(
                      width: deviceWidth(context),
                      padding: const EdgeInsets.fromLTRB(16, 6, 16, 7),
                      decoration:const  BoxDecoration(color: myMatchCardBg,
                          borderRadius: BorderRadius.only(
                              bottomLeft: Radius.circular(8),
                              bottomRight: Radius.circular(8)),
                      ),
                      child: Column(crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text("Rs.${data.contestDetails?.totalWinnigAmount}",
                            style: TextThemeFile.black10MediumPoppins(context),
                          ),
                          sb(10),
                          Row(
                            children: [
                              Expanded(
                                  child: Text(LocalizationService().getString('pricePoolSmall', StringConstant.pricePoolSmall),
                                style: TextThemeFile.activeText12NormalPoppins(context),
                              )),
                              Expanded(
                                  child: Align(alignment: Alignment.center,
                                      child: Text(LocalizationService().getString('spots', StringConstant.spots),
                                        style: TextThemeFile.activeText12NormalPoppins(context),
                                      ))),
                              Expanded(
                                  child: Align(alignment: Alignment.centerRight,
                                      child: Text(LocalizationService().getString('entry', StringConstant.entry),
                                        style: TextThemeFile.activeText12NormalPoppins(context),
                                      ))),
                            ],
                          ),
                          Row(
                            children: [
                              Expanded(
                                  child: Text('₹${data.contestDetails?.totalWinnigAmount}',
                                style: TextThemeFile.black12SemiBold(context),
                              )),
                              Expanded(
                                  child: Align(alignment: Alignment.center,
                                      child: Text(
                                        data.contestDetails?.maxParticipants.toString() ??"",
                                        style: TextThemeFile.black12SemiBold(context),
                                      ))),
                              Expanded(
                                  child: Align(alignment: Alignment.centerRight,
                                      child: Text(
                                        '₹${data.contestDetails?.entryFee}',
                                        style: TextThemeFile.black12SemiBold(context),
                                      ))),
                            ],
                          )
                        ],
                      ),
                    )
                  ],
                )),
          ],
        ),
      ),
    );
  }
}