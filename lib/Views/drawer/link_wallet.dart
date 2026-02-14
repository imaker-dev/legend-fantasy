import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';

class LinkWallet extends StatelessWidget {
  final String image;
  final String title;
  const LinkWallet(this.image, this.title, {super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(
          title: StringConstant.linkWallet,
        ),
      ),
      body: SizedBox(
        width: deviceWidth(context),
        child: Card(
          margin: const EdgeInsets.all(20),
          color: white,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 10),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Image.asset(
                  image,
                  height: deviceHeight(context) * .06,
                  width: deviceWidth(context) * .07,
                  fit: BoxFit.fill,
                ),
                sb(10),
                Text(" Link $title wallet with",
                    style: TextThemeFile.black12Bold(context)),
                sb(5),
                Text("2344564354",
                    style: TextThemeFile.blackExtraBold18(context)),
                sb(30),
                Text(
                  "If you don’t have an account with this number we will create one for you.",
                  style: TextThemeFile.black12Bold(context),
                  textAlign: TextAlign.center,
                ),
                sb(30),
                CustomButton(
                  title: "PROCEED",
                  onPress: () {
                    callNextScreen(context, AppRoute.linkWalletOtpPage);
                  },
                  padding: const EdgeInsets.all(0.0),
                  margin: const EdgeInsets.all(0),
                  bgColor: black,
                  height: MediaQuery.of(context).size.height * .06,
                  width: deviceWidth(context),
                  borderRadius: 68,
                  textStyle: TextThemeFile.white12BoldPoppins(context),
                ),
                sb(15),
                CustomButton(
                  title: "CANCEL",
                  onPress: () {
                    pop(context);
                  },
                  padding: const EdgeInsets.all(0.0),
                  margin: const EdgeInsets.all(0),
                  bgColor: white,
                  height: MediaQuery.of(context).size.height * .06,
                  width: deviceWidth(context),
                  borderRadius: 68,
                  borderColor: black,
                  borderWith: 1.5,
                  textStyle: TextThemeFile.black12BoldPoppins(context),
                ),
                sb(15),
                Text(
                  "* This mobile number is linked with Legend11 account and can’t be changed",
                  style: TextThemeFile.activeText10Poppins(context),
                  textAlign: TextAlign.center,
                )
              ],
            ),
          ),
        ),
      ),
    );
  }
}
