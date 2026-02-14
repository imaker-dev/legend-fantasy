import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/Utils/localization_language.dart';

class ChallengeRequestBottomSheet extends StatelessWidget {
  final String profileImage;
  final String userName;
  final String skillScore;
  final VoidCallback sendTap;
  final VoidCallback cancelTap;

  const ChallengeRequestBottomSheet(
      {super.key,
      required this.profileImage,
      required this.userName,
      required this.skillScore,
      required this.sendTap,
      required this.cancelTap});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: const BoxDecoration(color: Colors.white),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  cancelTap();
                },
                child: Container(
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.clear,
                      size: 28,
                      color: blackBg,
                    )),
              ),
              Expanded(
                  child: Align(
                      alignment: Alignment.center,
                      child: Text( LocalizationService().getString('sendChatRequest',StringConstant.sendChatRequest),
                        textAlign: TextAlign.center,
                        style: TextThemeFile.black16BoldPoppins(context),
                      ))),
              InkWell(
                onTap: () {
                  // pop(context);
                },
                child: Container(
                    alignment: Alignment.center,
                    child: const Icon(
                      Icons.clear,
                      size: 28,
                      color: transparent,
                    )),
              ),
            ],
          ),
          Container(
            margin: const EdgeInsets.only(top: 25),
            height: 60,
            width: 60,
            decoration: const BoxDecoration(shape: BoxShape.circle),
            child: ClipOval(
              child: CachedNetworkImage(
                imageUrl: profileImage,
                fit: BoxFit.cover,
                errorWidget: (context, url, error) =>
                    Image.network(ImagePathConstant.networkImage2),
              ),
            ),
          ),
          sb(10),
          Text(
            userName,
            style: TextThemeFile.blackBg14SemiBoldPoppins(context),
          ),
          sb(5),
          Text(
            '${LocalizationService().getString('skillScore',StringConstant.skillScore)}: $skillScore',
            style: TextThemeFile.black10SemiBoldPoppins(context),
          ),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Expanded(
                  child: Container(
                padding: const EdgeInsets.fromLTRB(8, 5, 8, 5),
                decoration: BoxDecoration(
                    color: blue.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(8)),
                child: Text(LocalizationService().getString('requestsAcceptMsg',StringConstant.requestsAcceptMsg),
                  style: TextThemeFile.black10PoppinsRegular(context),
                ),
              )),
              sbw(10),
              InkWell(
                onTap: () {
                  sendTap();
                },
                child: Container(
                  padding: const EdgeInsets.all(5),
                  decoration: const BoxDecoration(
                      color: blackBg, shape: BoxShape.circle),
                  child: Image.asset(
                    color: white,
                    ImagePathConstant.send,
                  ),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
