import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/custom_dashed_border.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Database/app_preference.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class CustomJoinContestBottomSheet extends StatefulWidget {
  final int amount;
  final dynamic discount;
  final dynamic payableAmount;
  final VoidCallback joinTap;
  final VoidCallback? cancelTap;
  const CustomJoinContestBottomSheet({super.key, required this.amount, required this.joinTap, this.cancelTap, this.discount, this.payableAmount});

  @override
  State<CustomJoinContestBottomSheet> createState() => _CustomJoinContestBottomSheetState();
}

class _CustomJoinContestBottomSheetState extends State<CustomJoinContestBottomSheet> {
  bool isJoinTap=false;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: deviceWidth(context),
      decoration: const BoxDecoration(color: white),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 10, 12, 4),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(LocalizationService().getString('confirmation',StringConstant.confirmation),
                      style: TextThemeFile.black12SemiBoldPoppins(context),
                      textAlign: TextAlign.start,
                    ),
                    Text(LocalizationService().getString('amountWinning',StringConstant.amountWinning),
                      style: TextThemeFile.activeText10Poppins(context),
                      textAlign: TextAlign.start,
                    ),
                  ],
                ),
                InkWell(
                  onTap:widget.cancelTap??() {
                    pop(context);
                  },
                  child: Container(
                      alignment: Alignment.center,
                      height: 35, width: 35,
                      decoration: BoxDecoration(
                          color: fieldBoxBg,
                          borderRadius: BorderRadius.circular(30)),
                      child: const Icon(
                        Icons.clear,
                        color: blackBg,
                      )),
                )
              ],
            ),
          ),
          sb(5),
          divider(),
          Container(
              margin: const EdgeInsets.fromLTRB(16, 20, 16, 0),
              child: Row(
                children: [
                  Expanded(
                      child: Text(LocalizationService().getString('entry',StringConstant.entry).toUpperCase(),
                          style: TextThemeFile.black12Poppins(context))),
                  Text('${StringConstant.rupeesTitle.trim()}${widget.amount}',
                      style: TextThemeFile.black12(context))
                ],
              )),
          Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                children: [
                  Expanded(
                      child: Text(LocalizationService().getString('usableDiscount',StringConstant.usableDiscount).toUpperCase(),
                        style: TextThemeFile.black12Poppins(context),
                      )),
                  Text('-${StringConstant.rupeesTitle.trim()}${widget.discount.toString()}',
                      style: TextThemeFile.black12(context))
                ],
              )),
          Container(
            margin: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: CustomPaint(
              size: const Size.fromHeight(5),
              painter: CustomDashedBorder(
                  dashWidth: 5, dashSpace: 2, strokeWidth: 1,
                  color: arrowBackground),
            ),
          ),
          Container(
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
              child: Row(
                children: [
                  Expanded(
                      child: Text( LocalizationService().getString('toPay',StringConstant.toPay).toUpperCase(),
                        style: TextThemeFile.black12Bold(context),
                      )),
                  Text('${StringConstant.rupeesTitle} ${widget.payableAmount.toString()}',
                     style: TextThemeFile.black12Bold(context))
                ],
              )),
          CustomButton(
            title: '',
            titleWidget:isJoinTap
                ? const SizedBox(
                height:20,width: 20,child: CircularProgressIndicator(color: white,strokeWidth: 2,)):
            Text(  LocalizationService().getString('joinContest',StringConstant.joinContest).toUpperCase(),
              style: TextThemeFile.white14Poppins(context),),
            onPress: () async{
              String? balance=await AppPreference.getString(StringConstant.balance);
              if(double.parse(balance??'0') >= double.parse(widget.payableAmount.toString())){
                if(!isJoinTap){
                  widget.joinTap();
                }
                setState(() {
                  isJoinTap=true;
                });
              }else{
                widget.joinTap();
              }
            },
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
            margin: const EdgeInsets.fromLTRB(20, 16, 20, 24),
            bgColor: green,
            height: 45,
            borderRadius: 20,
            textStyle: TextThemeFile.white14Poppins(context),
          ),
        ],
      ),
    );
  }
}
