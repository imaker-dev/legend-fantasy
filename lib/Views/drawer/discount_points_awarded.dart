import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/transaction_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

import '../../Constant/image_path_constant.dart';

class DiscountPointsAwarded extends StatelessWidget {
  final TransactionData transactionData;
  const DiscountPointsAwarded({super.key, required this.transactionData});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: white,
      appBar: PreferredSize(preferredSize:const Size.fromHeight(55),
          child: GradientAppBar(title:LocalizationService().getString('discountPointsAwarded',StringConstant.discountPointsAwarded).toUpperCase(),statusBarColor: black,)),
      body: Column(
        children: [
          Expanded(child: SingleChildScrollView(
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.fromLTRB(16, 8, 16, 10),
                  decoration:  BoxDecoration(
                      color:  skillScoreMainGradient3.withOpacity(0.05) ,
                      border: Border(bottom: BorderSide(color: arrowBackground))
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
                                      style:   TextThemeFile.green32Bold(context)   ),
                                  TextSpan(
                                      text:transactionData.discountCredit.toString(),
                                      style:
                                        TextThemeFile.green32BoldKunnari(context)
                                  )
                                ])),
                             Text(
                              'Successful - ${formatToIST(transactionData.createdAt.toString())}',
                              style: TextThemeFile.black14RegularPoppins(context),
                            )
                          ],
                        ),
                      ),
                      Container(
                        height: 40, width: 40,
                        padding: const EdgeInsets.only(left: 10, right: 10),
                        decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: skillScoreMainGradient3.withOpacity(0.1)),
                        child: Image.asset(
                          ImagePathConstant.fillDiscountBonusSvg,
                          height: 24, width: 24,
                          color: skillScoreMainGradient3,
                        ),
                      )
                    ],
                  ),
                ),
                sb(20),
                Container(
                  margin: const EdgeInsets.only(top: 15,left: 16,right: 16),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Expanded(child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(LocalizationService().getString('transactionId',StringConstant.transactionId),style: TextThemeFile.activeText14MediumPoppins(context),),
                          Text(transactionData.paymentId??'',style: TextThemeFile.black12NormalPoppins(context),)
                        ],
                      )),
                      InkWell(
                        onTap: () {
                          Clipboard.setData(ClipboardData(text: transactionData.paymentId??''));
                          showTopSnackBar(context, 'The TransactionId has been copied Successfully', sucessToast);
                        },
                        overlayColor: WidgetStateColor.transparent,
                        child: Container(
                          padding:const EdgeInsets.fromLTRB(14, 5, 14, 5),
                          decoration: BoxDecoration(
                              border: Border.all(color: black,width: 1),borderRadius: BorderRadius.circular(68)
                          ),
                          child: Row(
                            children: [
                              SvgPicture.asset(ImagePathConstant.copySvg,height: 15,width: 15,),sbw(5),
                              Text(LocalizationService().getString('copy',StringConstant.copy),style: TextThemeFile.black10SemiBoldPoppins(context),)
                            ],
                          ),
                        ),
                      )
                    ],
                  ),
                ),
                sb(15),
                Container(padding: const EdgeInsets.fromLTRB(16,12,16,12),
                margin: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: white,borderRadius: BorderRadius.circular(8),border: Border.all(color: arrowBackground,width: 1)
                ),
                  child: Row(
                    children: [
                      Expanded(child: Text(LocalizationService().getString('viewDepositDetails',StringConstant.viewDepositDetails),style: TextThemeFile.black13Poppins(context),)),
                      const Icon(Icons.arrow_forward_ios,color: black,size: 20,)
                    ],
                  ),
                )
              ],
            ),
          ))
        ],
      ),
    );
  }
}
