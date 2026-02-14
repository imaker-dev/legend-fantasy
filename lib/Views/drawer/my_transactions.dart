import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/app_route.dart';
import 'package:fantasy_app/Utils/localization_language.dart';
import 'package:fantasy_app/Views/Profile/aadhar_verify_sucess.dart';
import 'package:fantasy_app/Views/drawer/transaction_contests.dart';
import 'package:fantasy_app/Views/drawer/transaction_deposits.dart';
import 'package:fantasy_app/Views/drawer/transaction_withdrawals.dart';
import 'package:fantasy_app/main.dart';

class MyTransactions extends StatelessWidget {
  const MyTransactions({super.key});


  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        backgroundColor: bodyBg,
        appBar: PreferredSize(
          preferredSize: const Size.fromHeight(55),
          child: GradientAppBar(
            title: LocalizationService().getString('myTransaction',StringConstant.myTransaction).toUpperCase(),
            actions: [
              GestureDetector(
                  onTap: () {
                    callNextScreen(context, AppRoute.statementDetailsPage);
                  },
                  child: SvgPicture.asset(
                    ImagePathConstant.download,
                    colorFilter: const ColorFilter.mode(white, BlendMode.srcIn)
                  )),
              sbw(15),
              if(webViewData['myTransactionhelp'] != '')GestureDetector(
                onTap: () {
                  callNextScreen(context, AppRoute.webView,argument: {'screenName':'14'});
                },
                child: SvgPicture.asset(
                  ImagePathConstant.question,
                  colorFilter: const ColorFilter.mode(white, BlendMode.srcIn)
                ),
              ),
              sbw(15),
            ],
          ),
        ),
        body:  Column(
          children: [
            Container(
              color: white,
              height: getHeight(50, context),
              child: TabBar(
                dividerColor: white,
                indicatorColor: dashboardGradient1,
                labelColor: mainColor,
                unselectedLabelColor: activeText,
                labelStyle: TextThemeFile.tabBarStyle(context),
                tabs: [
                  Tab(text:LocalizationService().getString('contests',StringConstant.contests)),
                  Tab(text:LocalizationService().getString('withdrawals',StringConstant.withdrawals)),
                  Tab(text:LocalizationService().getString('deposits',StringConstant.deposits)),
                ],
              ),
            ),
             const Expanded(
              child: TabBarView(
                children: [
                  TransactionContests(),
                  TransactionWithdrawals(),
                  TransactionDeposits()
                ],
              ),
            ),
            if(betaVersion != '')...[
              Container(
                color: lightRed.withOpacity(.6),
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(16.0),
                child: Text("*Note: $betaVersion",style: TextThemeFile.red13MediumPoppins(context),),
              ),
            ],
            if(betaTransaction != '')...[
              Container(
                width: deviceWidth(context),
                color: lightRed.withOpacity(.6),
                margin: const EdgeInsets.only(top: 20),
                padding: const EdgeInsets.all(16.0),
                child: Center(child: Text("*Note: $betaTransaction",style: TextThemeFile.red13MediumPoppins(context),)),
              ),
            ],
            //  Container(color: bodyBg,
            //   padding: const EdgeInsets.all(20.0),
            //   child: Text(StringConstant.note, style: TextThemeFile.activeText12Poppins(context),textAlign: TextAlign.center,),
            // )
          ],
        ),
      ),
    );
  }
}
