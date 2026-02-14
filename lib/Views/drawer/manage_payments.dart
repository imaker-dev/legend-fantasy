import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';

class ManagePayments extends StatefulWidget {
  const ManagePayments({super.key});

  @override
  State<ManagePayments> createState() => _ManagePaymentsState();
}

class _ManagePaymentsState extends State<ManagePayments> {
  final List<Map<String, dynamic>> walletList = [
    {
      'image': ImagePathConstant.phonePay,
      'title': StringConstant.phonePay,
      'trailing': "Link Account"
    },
    {
      'image': ImagePathConstant.gPay,
      'title': StringConstant.googlePay,
      'trailing': "Link Account"
    },
    {
      'image': ImagePathConstant.amazonPayment,
      'title': StringConstant.amazonPay,
      'trailing': "0.00"
    },
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(
          title: StringConstant.managePayments,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(15.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Text(StringConstant.debitCards,
                style: TextThemeFile.black14MediumPoppins(context)),
            sb(10),
            ListTile(
              minTileHeight: 60,
              tileColor: white,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(8),
              ),
              title:   Text(
                StringConstant.addCard,
                style: TextThemeFile.activeText9Poppins(context),
              ),
              subtitle: Row(
                children: [
                  SvgPicture.asset(ImagePathConstant.googlePay),
                  SvgPicture.asset(ImagePathConstant.applePay),
                  SvgPicture.asset(ImagePathConstant.amazonPay),
                  SvgPicture.asset(ImagePathConstant.masterPay),
                  SvgPicture.asset(ImagePathConstant.paypal),
                  SvgPicture.asset(ImagePathConstant.metaPay),
                ],
              ),
            ),
            sb(10),
             Text(StringConstant.wallet, style: TextStyle(fontSize: ResponsiveUtil.textSize(context, 14))),
            sb(10),
            ListView.builder(
              itemCount: walletList.length,
              shrinkWrap: true,
              itemBuilder: (context, index) {
                final item = walletList[index];
                return Column(
                  children: [
                    ListTile(
                      minVerticalPadding: 10,
                      tileColor: Colors.white,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      leading: Image.asset(item['image']),
                      trailing: item['trailing'] == "Link Account"
                          ? GestureDetector(
                              onTap: () {
                                callNextScreen(context, AppRoute.linkWalletPage,argument: {'image':item['image']!,'title':item['title']! });
                                // callNextScreen(context, LinkWallet( item['image']!, item['title']!,));
                              },
                              child: Text(
                                item['trailing'],
                                style:   TextStyle(
                                  color: blueTextColor,
                                  fontSize: ResponsiveUtil.textSize(context, 14),
                                ),
                              ),
                            )
                          : Text(
                              item['trailing'],
                              style:   TextStyle(
                                color: black,
                                fontSize: ResponsiveUtil.textSize(context, 14),
                              ),
                            ),
                      title: Text(
                        item['title'],
                        style:   TextStyle(
                          color: Colors.black,
                          fontSize: ResponsiveUtil.textSize(context, 14),
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    sb(10),
                  ],
                );
              },
            ),
            sb(10),
          ],
        ),
      ),
    );
  }
}
