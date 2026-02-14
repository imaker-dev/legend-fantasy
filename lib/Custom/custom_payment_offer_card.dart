import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:mobkit_dashed_border/mobkit_dashed_border.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';

import '../Constant/image_path_constant.dart';

class CustomPaymentOfferCard extends StatelessWidget {
  final String paymentTitle;
  final String paymentDescription;
  final String paymentUrl;
  final VoidCallback onTap;

  const CustomPaymentOfferCard(
      {super.key,
      required this.paymentTitle,
      required this.paymentDescription,
      required this.paymentUrl,
      required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      overlayColor: WidgetStateColor.transparent,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(16),
        margin: const EdgeInsets.only(left: 16),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(10), color: white),
        child: Row(
          children: [
            Container(
              width: getWidth(deviceWidth(context) * 0.12, context),
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                  color: myMatchCardBg, borderRadius: BorderRadius.circular(5)),
              child: Center(
                child: Image.asset(
                  paymentUrl,
                  fit: BoxFit.contain,
                ),
              ),
            ),
            Container(
              margin: const EdgeInsets.only(left: 8),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    paymentTitle,
                    style: TextThemeFile.black16SemiBoldPoppins(context),
                  ),
                  Text(
                    paymentDescription,
                    style: TextThemeFile.activeText12(context),
                  )
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}

class CustomPaymentOfferDetailsCard extends StatefulWidget {
  const CustomPaymentOfferDetailsCard({super.key});

  @override
  State<CustomPaymentOfferDetailsCard> createState() =>
      _CustomPaymentOfferDetailsCardState();
}

class _CustomPaymentOfferDetailsCardState
    extends State<CustomPaymentOfferDetailsCard> {
  bool isExpand = false;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: white,
          border: Border(top: BorderSide(color: arrowBackground, width: 1))),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 35, width: 35,
            decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: arrowBackground, width: 0.5)),
            child: ClipOval(
                child: CachedNetworkImage(
              imageUrl: ImagePathConstant.teamDummyImage,
              errorWidget: (context, url, error) =>
                  Image.network(ImagePathConstant.networkImage2),
            )),
          ),
          sbw(10),
          Expanded(
              child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 35,
                decoration: BoxDecoration(
                    border: DashedBorder(
                        dashLength: 2,
                        bottom: BorderSide(color: arrowBackground, width: 1))),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'Amazon Pay UPI',
                      style: TextThemeFile.black12SemiBoldPoppins(context),
                    ),
                    Text(
                      'Up to ${StringConstant.rupeesTitle.trim()}25 Cashback',
                      style: TextThemeFile.black12Poppins(context),
                    )
                  ],
                ),
              ),
              sb(16),
              Text(
                'Get up to 25 cashback on a minimum deposit of ₹50 or more via Amazon Pay UPI. Offer valid once per user until 31st October, 2024. No code required.',
                style: TextThemeFile.activeText12BoldPoppins(context),
              ),
              AnimatedSize(
                curve: Curves.fastOutSlowIn,
                duration: const Duration(milliseconds: 800),
                reverseDuration: const Duration(milliseconds: 10),
                child: isExpand
                    ? Container(
                        margin: const EdgeInsets.only(top: 16),
                        padding: const EdgeInsets.only(top: 12),
                        decoration: BoxDecoration(
                            border: Border(
                                top: BorderSide(
                                    color: arrowBackground, width: 1))),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '1.',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                ),
                                Expanded(
                                    child: Text(
                                  ' Offer applicable only on MobiKwik UPI transactions',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                )),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '2.',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                ),
                                Expanded(
                                    child: Text(
                                  'Offer valid 3 times per user on transactions above ₹100',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                )),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '3.',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                ),
                                Expanded(
                                  child: Text(
                                    ' Minimum cashback of 25 applicable',
                                    style: TextThemeFile.activeText10Poppins(
                                        context),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '4.',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                ),
                                Expanded(
                                  child: Text(
                                    ' Cashback will be credited in MobiKwik wallet within 48 hours of successful transaction',
                                    style: TextThemeFile.activeText10Poppins(
                                        context),
                                  ),
                                ),
                              ],
                            ),
                            Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '5.',
                                  style: TextThemeFile.activeText10Poppins(
                                      context),
                                ),
                                Expanded(
                                  child: Text(
                                    ' Additional T&Cs applicable as per Mobikwik',
                                    style: TextThemeFile.activeText10Poppins(
                                        context),
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      )
                    : const SizedBox.shrink(),
              ),
              sb(16),
              InkWell(
                  onTap: () {
                    isExpand = !isExpand;
                    setState(() {});
                  },
                  overlayColor: WidgetStateColor.transparent,
                  child: Text(
                    isExpand ? 'Hide T&C' : 'View More',
                    style: TextThemeFile.black12SemiBoldPoppins(context),
                  )),
              sb(16),
            ],
          ))
        ],
      ),
    );
  }
}
