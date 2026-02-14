import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/main.dart';

class CustomSelectCaptainCard extends StatelessWidget {
  final String playerId;
  final String imageUrl;
  final String playerName;
  final String points;
  final String selectCaptainPr;
  final String selectVicePr;
  final bool captainBtnEnable;
  final bool viceCaptainBtnEnable;
  final String teamName;
  final String role;
  final Function(String captainId) cBtnClick;
  final Function(String vcCaptainId) vcBtnClick;
  final String selectedCaptainId;
  final String selectedViceCaptainId;
  final bool isGuruCaptain;
  final bool isGuruViceCaptain;
  final String matchId;
  final VoidCallback infoTap;


  const CustomSelectCaptainCard(
      {super.key,
      required this.playerId,
      required this.imageUrl,
      required this.playerName,
      required this.points,
      required this.selectCaptainPr,
      required this.selectVicePr,
      required this.captainBtnEnable,
      required this.viceCaptainBtnEnable,
      required this.teamName,
      required this.cBtnClick,
      required this.vcBtnClick,
      required this.selectedCaptainId,
      required this.selectedViceCaptainId,
        required this.role,
        required this.matchId,
        required this.infoTap,
        required this.isGuruCaptain,
        required this.isGuruViceCaptain,
         });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin:const EdgeInsets.only(top: 8),
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 0),
      child: Row(
        children: [
          Padding(
            padding: const EdgeInsets.only(right: 8.0),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                  InkWell(
                  onTap: infoTap,
                    child:const Icon(
                      Icons.info_outline, color: black, size: 20,
                     )),
                Stack(
                  children: [
                    Container(height: 50, width: 50,
                        margin:const EdgeInsets.only(bottom: 15),
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border:
                          Border.all(color: activeText.withOpacity(0.4), width: 1.5),),
                      child: ClipOval(
                        child:  CachedNetworkImage(
                            imageUrl: imageUrl == ''
                                ? ImagePathConstant.networkImage2
                                : imageUrl,fit: BoxFit.cover,
                            placeholder: (context,url) => Image.network(ImagePathConstant.networkImage2),
                            errorWidget: (context, url, error) => Image.network(ImagePathConstant.networkImage2)),
                      ),
                    ),
                    Positioned(
                      top: 44, left: 0, right: 0,
                        child: Container(
                      alignment: Alignment.center,
                      padding:const EdgeInsets.fromLTRB(4, 2, 4, 2),
                      decoration: BoxDecoration(
                        color: mainColor,
                        borderRadius: BorderRadius.circular(3)
                      ),
                      child: FittedBox(
                        child: RichText(text: TextSpan(
                          children: [
                            TextSpan(
                              text: teamName.toUpperCase(),style: TextThemeFile.white10Medium(context),),
                            TextSpan(
                              text: '- ${role.toUpperCase()}',style: TextThemeFile.white10Medium(context)
                            )
                          ],
                        )),
                      ),
                    ))
                  ],
                )
              ],
            ),
          ),
          Expanded(
              flex: 2,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(playerName,
                    style: TextThemeFile.black14SemiBoldPoppinsFixed(context),
                  ),
                  sb(4),
                  Text('$points ${StringConstant.pts}',
                    style: TextThemeFile.activeText12Poppins(context),
                  )
                ],
              )),
          Expanded(flex: 1,
              child: Column(
                children: [
                  Stack(
                    children: [
                      InkWell(
                        overlayColor: WidgetStateColor.transparent,
                        onTap: () {
                          if (selectedViceCaptainId == playerId) {
                            cBtnClick(playerId);
                            vcBtnClick('');
                          } else {
                            cBtnClick(playerId);
                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              color: selectedCaptainId == playerId ? blackBg : white,
                              borderRadius: BorderRadius.circular(90),
                              border: Border.all(color: myMatchCardBg)),
                          child: Text(
                            selectedCaptainId == playerId
                                ? StringConstant.double2x
                                :(initialTab==2) ? StringConstant.pp : StringConstant.c,
                            style: TextStyle(
                                color:
                                    selectedCaptainId == playerId ? white : blackBg,
                                fontWeight: FontWeight.w500,
                                fontFamily: StringConstant.poppins),
                          ),
                        ),
                      ),
                      if(isGuruCaptain)Positioned(right: 0,
                          child: Container(
                            height: 10,width: 10,decoration: const BoxDecoration(color: blue,shape: BoxShape.circle),))
                    ],
                  ),
                  sb(4),
                  Text(selectCaptainPr + StringConstant.percentage,
                    style: TextThemeFile.activeText12Poppins(context),
                  )
                ],
              )),
          Expanded(
              flex: 1,
              child: Column(
                children: [
                  Stack(
                    children: [
                      InkWell(
                        overlayColor: WidgetStateColor.transparent,
                        onTap: () {
                          if (selectedCaptainId == playerId) {
                            vcBtnClick(playerId);
                            cBtnClick('');
                          } else {
                            vcBtnClick(playerId);
                          }
                        },
                        child: Container(
                          alignment: Alignment.center,
                          height: 36,
                          width: 36,
                          decoration: BoxDecoration(
                              color: selectedViceCaptainId == playerId
                                  ? blackBg : white,
                              borderRadius: BorderRadius.circular(90),
                              border: Border.all(color: myMatchCardBg)),
                          child: Text(
                            selectedViceCaptainId == playerId
                                ? StringConstant.thirdHalf
                                : (initialTab==2) ? StringConstant.sp : StringConstant.vc,
                            style: TextStyle(
                                color: selectedViceCaptainId == playerId
                                    ? white
                                    : blackBg,
                                fontWeight: FontWeight.w500,
                                fontFamily: StringConstant.poppins),
                          ),
                        ),
                      ),
                      if(isGuruViceCaptain)Positioned(right: 0,
                          child: Container(
                            height: 10,width: 10,decoration: const BoxDecoration(color: blue,shape: BoxShape.circle),))
                    ],
                  ),
                  sb(4),
                  Text(
                    selectVicePr + StringConstant.percentage,
                    style: TextThemeFile.activeText12Poppins(context),
                  )
                ],
              ))
        ],
      ),
    );
  }
}
