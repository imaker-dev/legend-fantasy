import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_payment_offer_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class PaymentOffer extends StatelessWidget {
   const PaymentOffer({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
          preferredSize:  const Size.fromHeight(55),
          child: GradientAppBar(title: LocalizationService().getString('offers',StringConstant.offers).toUpperCase())),
      body: Container(
        padding: const EdgeInsets.only(top: 16, bottom: 10),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.only(left: 16, right: 16, bottom: 10),
              child: Row(
                children: [
                  Text(LocalizationService().getString('offerDetails',StringConstant.offerDetails),
                    style: TextThemeFile.blackBg14SemiBoldPoppins(context),
                  ),
                  Text(
                    '(7)', style: TextThemeFile.activeText14MediumPoppins(context),
                  )
                ],
              ),
            ),
            Expanded(
                child: SingleChildScrollView(
              child: ListView.builder(
                  itemCount: 3,
                  physics: const NeverScrollableScrollPhysics(),
                  shrinkWrap: true,
                  itemBuilder: (context, index) {
                    return const CustomPaymentOfferDetailsCard();
                  }),
            ))
          ],
        ),
      ),
    );
  }
}
