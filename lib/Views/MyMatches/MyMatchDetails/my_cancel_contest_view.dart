import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_cancel_card.dart';
import 'package:fantasy_app/Custom/gradient_app_bar.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Model/contest_model.dart';
import 'package:fantasy_app/Model/subscribe_contest_model.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class MyCancelContestView extends StatelessWidget {
  final MySubscribeContestModel mySubscribeContestModel;
  final int count;

  const MyCancelContestView(
      {super.key, required this.mySubscribeContestModel, required this.count});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: bodyBg,
      appBar: PreferredSize(
        preferredSize: const Size.fromHeight(55),
        child: GradientAppBar(title:LocalizationService().getString('cancelledContest',StringConstant.cancelledContest)),
      ),
      body: Column(
        children: [
          Container(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
            margin: const EdgeInsets.only(bottom: 16),
            decoration: BoxDecoration(
                color: white,
                border: Border(
                    bottom: BorderSide(color: arrowBackground, width: 1))),
            child: Row(
              children: [
                SvgPicture.asset(
                  ImagePathConstant.paymentRequestDeclined,
                  colorFilter: const ColorFilter.mode(activeText, BlendMode.srcIn),
                  height: 30,width: 30,
                ),
                sbw(10),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        '$count ${LocalizationService().getString('contestCancelled',StringConstant.contestCancelled)}',
                        style: TextThemeFile.black14SemiBold(context),
                      ),
                      sb(3),
                      Text(
                        LocalizationService().getString('refundProcessed',StringConstant.refundProcessed),
                        style: TextThemeFile.activeText14MediumPoppins(context),
                      )
                    ],
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: ListView.builder(
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  itemCount: mySubscribeContestModel.data?.length ?? 0,
                  itemBuilder: (context, index) {
                    return (mySubscribeContestModel
                                .data?[index].contest?.status !="Cancelled")
                        ? Container()
                        : CustomCancelCard(
                            contestData:
                                mySubscribeContestModel.data?[index].contest ??
                                    ContestData(perUserTeams: 0));
                  }),
            ),
          ),
        ],
      ),
    );
  }
}
