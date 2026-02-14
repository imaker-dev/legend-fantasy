import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomWinningRankCard extends StatelessWidget {
  final String rankNo;
  final String winningAmount;
  final Color bgColor;

  const CustomWinningRankCard(
      {super.key,
      required this.winningAmount,
      required this.bgColor,
      required this.rankNo});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Column(
        children: [
          divider(),
          Container(
            padding:const EdgeInsets.fromLTRB(16, 8, 16, 8),
            decoration: BoxDecoration(
              color: bgColor,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(rankNo,style:const TextStyle(color: blackBg,fontWeight: FontWeight.w500),),
                RichText(text: TextSpan(
                  children: [
                    TextSpan(
                      text: StringConstant.rupeesTitle,
                      style: TextStyle(color: blackBg,fontWeight: FontWeight.w500,fontSize: ResponsiveUtil.textSize(context, 14))
                    ),
                    TextSpan(
                      text: winningAmount,
                      style: TextStyle(color: blackBg,fontWeight: FontWeight.w600,fontSize: ResponsiveUtil.textSize(context, 14),fontFamily: StringConstant.kunnari)
                    ),
                  ]
                )),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
