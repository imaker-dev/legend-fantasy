import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_button.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:pin_code_fields/pin_code_fields.dart';

class LinkWalletOtp extends StatefulWidget {
  const LinkWalletOtp({super.key});

  @override
  State<LinkWalletOtp> createState() => _LinkWalletOtpState();
}

class _LinkWalletOtpState extends State<LinkWalletOtp> {
  final cont = TextEditingController();
  String currentText = "";
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar:PreferredSize(
        preferredSize:const Size.fromHeight(55),
        child: GradientAppBar(
          title: StringConstant.linkWallet,
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
             Center(
              child: Text(
                StringConstant.otpVerifyTitle,
                style:
                TextThemeFile.blackBold24(context),
              ),
            ),
            Container(
              margin: const EdgeInsets.fromLTRB(10, 8, 0, 32),
              child:  Text(
                StringConstant.otpVerifyWallet,
                textAlign: TextAlign.center,
                style: TextThemeFile.activeText12Poppins(context)
              ),
            ),
            PinCodeTextField(
              keyboardType: TextInputType.number,
              length: 4,
              obscureText: false,
              pinTheme: PinTheme(
                inactiveColor: textFieldBorderColor,
                inactiveFillColor:myMatchCardBg ,
                selectedFillColor: white,
                selectedColor: splashBgColor,
                shape: PinCodeFieldShape.box,
                borderRadius: BorderRadius.circular(8),
                fieldHeight: 60,
                fieldWidth: deviceWidth(context)*.18,
                activeFillColor:white,
              ),
              enableActiveFill: true,
              controller: cont,
              onCompleted: (v) {},
              onChanged: (value) {},
            appContext: context,
            ),
            sb(10),
            RichText(
                text:  TextSpan(children: [
                  TextSpan(
                    text: "Didn’t received code? ",
                    style: TextThemeFile.black14RegularPoppins(context),
                  ),
                  TextSpan(
                    text: 'Resend',
                    style:  TextThemeFile.textRed14Bold(context),
                  ),
            
                ])),
            const Spacer(),
            CustomButton(
                title: "PROCEED",

                onPress: () {
                //  callNextScreen(context, const LinkWalletOtp());
                },
                padding: const EdgeInsets.all(0.0),
                margin: const EdgeInsets.all(0),
                bgColor: black,
                height: deviceHeight(context) * .06,
                width: deviceWidth(context),
                borderRadius: 68,
                textStyle: TextThemeFile.white12BoldPoppins(context),),
            
          ],
        ),
      ),

    );
  }
}
