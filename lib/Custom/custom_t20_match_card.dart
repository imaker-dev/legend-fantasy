import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/height_box.dart';

class CustomT20MatchCard extends StatelessWidget {
  final String team1CaptainImageUrl;
  final String team2CaptainImageUrl;
  final String team1ImageUrl;
  final String team2ImageUrl;
  final String team1Name;
  final String team2Name;
  final String megaPrice;
  final String matchTime;
  final String startDate;
  final int? lengthOfList;
  final VoidCallback onTap;

  const CustomT20MatchCard(
      {super.key,
      required this.team1CaptainImageUrl,
      required this.team2CaptainImageUrl,
      required this.team1ImageUrl,
      required this.team2ImageUrl,
      required this.team1Name,
      required this.team2Name,
      required this.megaPrice,
      required this.matchTime,
      required this.startDate,
       this.lengthOfList,
      required this.onTap,
      });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: (){
        onTap();
      },
      overlayColor: WidgetStateColor.transparent,
      child: Container(
        margin: const EdgeInsets.only(right: 16),
        width:lengthOfList==1?deviceWidth(context)*.92: deviceWidth(context) * 0.65,
        decoration: const BoxDecoration(
            image: DecorationImage(
                image: AssetImage(ImagePathConstant.bgImage),
                 fit: BoxFit.fill)
        ),
        child: Column(
          children: [
              Container(
                padding:const EdgeInsets.fromLTRB(16,8,16,0),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                  Container( height: 40,
                      width: 40,
                      decoration: BoxDecoration(shape: BoxShape.circle,border: Border.all(color: arrowBackground,width: 1)),
                      child: ClipOval(
                        child: CachedNetworkImage(
                            imageUrl: team1ImageUrl == ''
                                ? ImagePathConstant.teamDummyImage
                                : team1ImageUrl,
                            fit: BoxFit.fill,
                            height: 40,width: 40,
                            errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)),
                      )
                  ),
                  Expanded(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        sbw(8),
                        Expanded(child: Text(team1Name,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,textAlign: TextAlign.left, style: TextThemeFile.white14SemiBoldPoppins(context),)),
                        sbw(3),
                        Image.asset(ImagePathConstant.versusImage,),
                        sbw(3),
                        Expanded(child: Text(team2Name,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,textAlign: TextAlign.right, style: TextThemeFile.white14SemiBoldPoppins(context),)),
                        sbw(8),
                      ],
                    ),
                  ),
                  Container( height: 40, width: 40,
                      decoration: BoxDecoration(shape: BoxShape.circle,border: Border.all(color: arrowBackground,width: 1)),
                      child: ClipOval(
                        child: CachedNetworkImage(
                            imageUrl: team2ImageUrl == ''
                                ? ImagePathConstant.teamDummyImage
                                : team2ImageUrl,
                            fit: BoxFit.fill,
                            height: 40,width: 40,
                            errorWidget: (context, url, error) => Image.network(ImagePathConstant.teamDummyImage)),
                      )
                  ),
                ],),
              ),
            Container(
              alignment: Alignment.center,
              padding: const EdgeInsets.only(bottom: 6,top: 6),
              width: lengthOfList==1?deviceWidth(context)*.92:deviceWidth(context) * 0.66,
              decoration: const BoxDecoration(
                borderRadius: BorderRadius.only(bottomRight: Radius.circular(8),bottomLeft: Radius.circular(8)),
                border: Border(bottom: BorderSide(color: white),),
                image: DecorationImage(
                    image: AssetImage(ImagePathConstant.t20BgImage),
                    fit: BoxFit.fill),
              ),
              child: Column(
                children: [
                  CustomTimer(startDate: startDate, textStyle: TextThemeFile.textRed14Bold(context)),
                  Text(
                    matchTime,
                    style: TextThemeFile.matchTimeMediumPoppins(context),
                  ),
                  Container(height: 2,
                    margin: const EdgeInsets.only(top: 6),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.topLeft,
                          colors: [white, myMatchCardBottomBg4],
                          stops: [0.5, 1]),
                    ),
                  ),
                  Container(
                      padding: const EdgeInsets.fromLTRB(16, 4, 0, 4),
                      alignment: Alignment.centerLeft,
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                            begin: Alignment.centerRight,
                            end: Alignment.topLeft,
                            colors: [
                              white,
                              myMatchCardBottomBg3
                            ],
                            stops: [0.5, 1]),
                      ),
                      child: RichText(
                          text: TextSpan(children: [
                        TextSpan(
                            text: 'MEGA',
                            style: TextThemeFile.red12SemiBoldPoppins(context)),
                        TextSpan(
                            text: ' ',
                            style: TextThemeFile.red12SemiBoldPoppins(context)),
                        TextSpan(
                            text: StringConstant.rupeesTitle,
                            style: TextThemeFile.red12SemiBold(context)),
                        TextSpan(
                            text: megaPrice,
                            style: TextThemeFile.red12SemiBoldKunnari(context)),
                      ]))),
                  Container(
                    height: 2,
                    margin: const EdgeInsets.only(bottom: 4),
                    decoration: const BoxDecoration(
                      gradient: LinearGradient(
                          begin: Alignment.centerRight,
                          end: Alignment.topLeft,
                          colors: [white, myMatchCardBottomBg4],
                          stops: [0.5, 1]),
                    ),
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
    //will use in future
    // return InkWell(
    //   onTap: onTap,
    //   overlayColor: WidgetStateProperty.all(transparent),
    //   child: Container(
    //     margin: const EdgeInsets.fromLTRB(10, 0, 16, 13),
    //     width: MediaQuery.of(context).size.width * 0.75,
    //     //height: getHeight(150, context),
    //     height: 180,
    //     decoration: BoxDecoration(
    //         border: Border.all(color: white, width: 2.5),
    //         borderRadius: BorderRadius.circular(12),
    //         boxShadow:   <BoxShadow>[
    //           BoxShadow(color: blackBg.withOpacity(0.1), blurRadius: 10, offset: Offset(0, 4)),
    //         ],
    //         image: const DecorationImage(
    //             image: AssetImage(ImagePathConstant.bgImage),
    //             fit: BoxFit.fill)),
    //     child: Stack(
    //       children: [
    //         Container(
    //           margin: const EdgeInsets.fromLTRB(5, 3, 5, 0),
    //           child: Row(
    //             mainAxisAlignment: MainAxisAlignment.spaceBetween,
    //             children: [
    //               /*Container(
    //                 width: getWidth(deviceWidth(context) * 0.18, context),
    //                 alignment: Alignment.centerLeft,
    //                 height: 92,
    //                 decoration: const BoxDecoration(
    //                     image: DecorationImage(
    //                         image: AssetImage(ImagePathConstant.pantImage),
    //                         fit: BoxFit.contain)),
    //               ),*/
    //               Expanded(
    //                   child: Row(
    //                 mainAxisAlignment: MainAxisAlignment.center,
    //                 children: [
    //                   Container(
    //                       margin: const EdgeInsets.fromLTRB(10, 0, 0, 0),
    //                       child: Text(
    //                         team1Name,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
    //                         style: TextThemeFile.white16BoldPoppins(context),
    //                       )),
    //                   Image.asset(
    //                     ImagePathConstant.versusImage,
    //                   ),
    //                   Container(
    //                       margin: const EdgeInsets.fromLTRB(0, 0, 8, 0),
    //                       child: Text(
    //                         team2Name,maxLines: 1,softWrap: true,overflow: TextOverflow.ellipsis,
    //                         style: TextThemeFile.white16BoldPoppins(context),
    //                       )),
    //                 ],
    //               )),
    //               /*Container(
    //                 width: getWidth(deviceWidth(context) * 0.18, context),
    //                 alignment: Alignment.centerRight,
    //                 height: 92,
    //                 decoration: const BoxDecoration(
    //                     image: DecorationImage(
    //                         image: AssetImage(ImagePathConstant.pantImage),
    //                         fit: BoxFit.contain)),
    //               ),*/
    //             ],
    //           ),
    //         ),
    //         Positioned(
    //             bottom: 0,
    //             top: 75,
    //             child: Container(
    //               width: MediaQuery.of(context).size.width * 0.75,
    //               decoration: const BoxDecoration(
    //                   border:
    //                       Border(bottom: BorderSide(color: white, width: 2)),
    //                   borderRadius: BorderRadius.only(
    //                       bottomLeft: Radius.circular(9),
    //                       bottomRight: Radius.circular(8)),
    //                   image: DecorationImage(
    //                       image: AssetImage(ImagePathConstant.t20BgImage),
    //                       fit: BoxFit.fill)),
    //               child: Column(
    //                 children: [
    //                   Container(
    //                     alignment: Alignment.topCenter,
    //                     child: Row(
    //                       mainAxisAlignment: MainAxisAlignment.center,
    //                       children: [
    //                         Container(
    //                             margin: const EdgeInsets.fromLTRB(14, 0, 0, 0),
    //                             alignment: Alignment.center,
    //                             decoration: const BoxDecoration(
    //                                 boxShadow: [
    //                               BoxShadow(
    //                                   color: white,
    //                                   spreadRadius: 3,
    //                                   blurRadius: 30,
    //                                   offset: Offset(0, 3))
    //                             ],
    //                             ),
    //                             // height: getHeight(60, context),
    //                             // width: getWidth(deviceWidth(context) * 0.18, context),
    //                             child: Image.network(
    //                               ImagePathConstant.teamDummyImage,fit: BoxFit.contain,)),
    //                         Expanded(
    //                           child: Center(
    //                             child: Column(
    //                               children: [
    //                                 Text(
    //                                   matchStartingDueTime,
    //                                   style: TextThemeFile.red16Medium(context),
    //                                 ),
    //                                 Text(
    //                                   matchTime,
    //                                   style:TextThemeFile.black12Poppins(context),
    //                                 )
    //                               ],
    //                             ),
    //                           ),
    //                         ),
    //                         Container(
    //                             decoration: const BoxDecoration(boxShadow: [
    //                               BoxShadow(
    //                                   color: white,
    //                                   spreadRadius: 3,
    //                                   blurRadius: 30,
    //                                   offset: Offset(0, 3))
    //                             ]),
    //                             margin: const EdgeInsets.fromLTRB(0, 0, 14, 0),
    //                             // height: getHeight(60, context),
    //                             alignment: Alignment.center,
    //                             // width: getWidth(deviceWidth(context) * 0.18, context),
    //                             child: Image.network(
    //                                 ImagePathConstant.teamDummyImage,fit: BoxFit.contain,)),
    //                       ],
    //                     ),
    //                   ),
    //                   Container(
    //                     height: 2,
    //                     margin: const EdgeInsets.only(top: 2),
    //                     decoration: const BoxDecoration(
    //                       gradient: LinearGradient(
    //                           begin: Alignment.centerRight,
    //                           end: Alignment.topLeft,
    //                           colors: [
    //                             myMatchCardBottomBg1,
    //                             myMatchCardBottomBg4
    //                           ],
    //                           stops: [
    //                             0.7,
    //                             1
    //                           ]),
    //                     ),
    //                   ),
    //                   Container(
    //                     //margin: const EdgeInsets.only(top: 2),
    //                     padding: const EdgeInsets.fromLTRB(16, 4, 0, 4),
    //                     alignment: Alignment.centerLeft,
    //                     decoration: const BoxDecoration(
    //                       gradient: LinearGradient(
    //                           begin: Alignment.centerRight,
    //                           end: Alignment.topLeft,
    //                           colors: [
    //                             myMatchCardBottomBg1,
    //                             myMatchCardBottomBg3
    //                           ],
    //                           stops: [
    //                             0.7,
    //                             1
    //                           ]),
    //                     ),
    //                     child: RichText(text: TextSpan(
    //                       children: [
    //                         TextSpan(
    //                           text: 'MEGA',
    //                           style: TextThemeFile.red12SemiBoldPoppins(context)
    //                         ),TextSpan(
    //                           text: ' ',
    //                           style: TextThemeFile.red12SemiBoldPoppins(context)
    //                         ),
    //                         TextSpan(
    //                           text: StringConstant.rupeesTitle,
    //                           style: TextThemeFile.red12SemiBold(context)
    //                         ),
    //                         TextSpan(
    //                           text: megaPrice,
    //                           style: TextThemeFile.red12SemiBoldKunnari(context)
    //                         ),
    //                       ]
    //                     ))
    //
    //                   ),
    //                   Container(
    //                     height: 2,
    //                     margin: const EdgeInsets.only(bottom: 4),
    //                     decoration: const BoxDecoration(
    //                       gradient: LinearGradient(
    //                           begin: Alignment.centerRight,
    //                           end: Alignment.topLeft,
    //                           colors: [
    //                             myMatchCardBottomBg1,
    //                             myMatchCardBottomBg4
    //                           ],
    //                           stops: [
    //                             0.7,
    //                             1
    //                           ]),
    //                     ),
    //                   ),
    //                 ],
    //               ),
    //             ))
    //       ],
    //     ),
    //   ),
    // );
  }
}
//will use in future
// class CustomT20MatchCard extends StatelessWidget {
//   final String team1CaptainImageUrl;
//   final String team2CaptainImageUrl;
//   final String team1ImageUrl;
//   final String team2ImageUrl;
//   final String team1Name;
//   final String team2Name;
//   final String megaPrice;
//   final String matchTime;
//   final String matchStartingDueTime;
//   final VoidCallback onTap;
//
//   const CustomT20MatchCard({
//     super.key,
//     required this.team1CaptainImageUrl,
//     required this.team2CaptainImageUrl,
//     required this.team1ImageUrl,
//     required this.team2ImageUrl,
//     required this.team1Name,
//     required this.team2Name,
//     required this.megaPrice,
//     required this.matchTime,
//     required this.matchStartingDueTime,
//     required this.onTap,
//   });
//
//   @override
//   Widget build(BuildContext context) {
//     return InkWell(
//       onTap: onTap,
//       overlayColor: WidgetStateProperty.all(transparent),
//       child: Container(
//         margin: EdgeInsets.fromLTRB(
//           ResponsiveUtil.widthPercentage(context, 2.5),
//           0,
//           ResponsiveUtil.widthPercentage(context, 4),
//           ResponsiveUtil.heightPercentage(context, 1.6),
//         ),
//         width: ResponsiveUtil.widthPercentage(context, 72),
//         height: ResponsiveUtil.heightPercentage(context, 25),
//         decoration: BoxDecoration(
//           border: Border.all(color: white, width: 2.5),
//           borderRadius: BorderRadius.circular(12),
//           boxShadow: const <BoxShadow>[
//             BoxShadow(color: black38, blurRadius: 8, offset: Offset(0, 4)),
//           ],
//           image: const DecorationImage(
//             image: AssetImage(ImagePathConstant.bgImage),
//             fit: BoxFit.fill,
//           ),
//         ),
//         child: Stack(
//           children: [
//             Container(
//               margin: EdgeInsets.fromLTRB(
//                 ResponsiveUtil.widthPercentage(context, 1.25),
//                 10,
//                 ResponsiveUtil.widthPercentage(context, 1.25),
//                 0,
//               ),
//               child: Row(
//                 mainAxisAlignment: MainAxisAlignment.spaceBetween,
//                 children: [
//                   Container(
//                     height: ResponsiveUtil.heightPercentage(context, 9),
//                     width: ResponsiveUtil.widthPercentage(context, 16),
//                     alignment: Alignment.centerLeft,
//                     child: Image.asset(ImagePathConstant.klRahulImage),
//                   ),
//                   Expanded(
//                     child: Row(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         Container(
//                           margin: EdgeInsets.fromLTRB(
//                             ResponsiveUtil.widthPercentage(context, 2.5),
//                             0,
//                             0,
//                             0,
//                           ),
//                           child: Text(
//                             team1Name,
//                             style: TextStyle(
//                               color: white,
//                               fontSize: ResponsiveUtil.textSize(context, 16),
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                         Image.asset(ImagePathConstant.versusImage),
//                         Container(
//                           margin: EdgeInsets.fromLTRB(
//                             0,
//                             0,
//                             ResponsiveUtil.widthPercentage(context, 2),
//                             0,
//                           ),
//                           child: Text(
//                             team2Name,
//                             style: TextStyle(
//                               color: Colors.white,
//                               fontSize: ResponsiveUtil.textSize(context, 16),
//                               fontWeight: FontWeight.w700,
//                             ),
//                           ),
//                         ),
//                       ],
//                     ),
//                   ),
//                   Container(
//                     height: ResponsiveUtil.heightPercentage(context, 9),
//                     width: ResponsiveUtil.widthPercentage(context, 16),
//                     alignment: Alignment.centerRight,
//                     child: Image.asset(ImagePathConstant.klRahulImage),
//                   ),
//                 ],
//               ),
//             ),
//             Positioned(
//               bottom: 0,
//               top: ResponsiveUtil.heightPercentage(context, 10),
//               child: Container(
//                 width: ResponsiveUtil.widthPercentage(context, 72),
//                 decoration: const BoxDecoration(
//                   border: Border(bottom: BorderSide(color: white, width: 2)),
//                   borderRadius: BorderRadius.only(
//                     bottomLeft: Radius.circular(9),
//                     bottomRight: Radius.circular(8),
//                   ),
//                   image: DecorationImage(
//                     image: AssetImage(ImagePathConstant.t20BgImage),
//                     fit: BoxFit.fill,
//                   ),
//                 ),
//                 child: Column(
//                   children: [
//                     Container(
//                       alignment: Alignment.topCenter,
//                       child: Row(
//                         children: [
//                           Container(
//                             margin: EdgeInsets.fromLTRB(
//                               ResponsiveUtil.widthPercentage(context, 3.5),
//                               0,
//                               0,
//                               0,
//                             ),
//                             decoration: const BoxDecoration(boxShadow: [
//                               BoxShadow(
//                                 color: white,
//                                 spreadRadius: 5,
//                                 blurRadius: 30,
//                                 offset: Offset(0, 3),
//                               )
//                             ]),
//                             height: ResponsiveUtil.heightPercentage(context, 6.5),
//                             child: Image.network(ImagePathConstant.networkImage2),
//                           ),
//                           Expanded(
//                             child: Center(
//                               child: Column(
//                                 children: [
//                                   Text(
//                                     matchStartingDueTime,
//                                     style: TextStyle(
//                                       fontSize: ResponsiveUtil.textSize(context, 16),
//                                       fontWeight: FontWeight.w600,
//                                       color: splashBgColor,
//                                     ),
//                                   ),
//                                   Text(
//                                     matchTime,
//                                     style: TextStyle(fontSize: ResponsiveUtil.textSize(context, 12),),
//                                   ),
//                                 ],
//                               ),
//                             ),
//                           ),
//                           Container(
//                             decoration: const BoxDecoration(boxShadow: [
//                               BoxShadow(
//                                 color: white,
//                                 spreadRadius: 5,
//                                 blurRadius: 30,
//                                 offset: Offset(0, 3),
//                               )
//                             ]),
//                             margin: EdgeInsets.fromLTRB(
//                               0,
//                               0,
//                               ResponsiveUtil.widthPercentage(context, 3.5),
//                               0,
//                             ),
//                             height: ResponsiveUtil.heightPercentage(context, 6.5),
//                             child: Image.network(ImagePathConstant.networkImage2),
//                           ),
//                         ],
//                       ),
//                     ),
//                     Container(
//                       height: ResponsiveUtil.heightPercentage(context, 0.2),
//                       margin: EdgeInsets.only(top: ResponsiveUtil.heightPercentage(context, 0.2)),
//                       decoration: const BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.centerRight,
//                           end: Alignment.topLeft,
//                           colors: [
//                             myMatchCardBottomBg1,
//                             myMatchCardBottomBg4
//                           ],
//                           stops: [
//                             0.7,
//                             1,
//                           ],
//                         ),
//                       ),
//                     ),
//                     Container(
//                       padding: EdgeInsets.fromLTRB(
//                         ResponsiveUtil.widthPercentage(context, 4),
//                         ResponsiveUtil.heightPercentage(context, 0.5),
//                         0,
//                         ResponsiveUtil.heightPercentage(context, 0.5),
//                       ),
//                       alignment: Alignment.centerLeft,
//                       decoration: const BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.centerRight,
//                           end: Alignment.topLeft,
//                           colors: [
//                             myMatchCardBottomBg1,
//                             myMatchCardBottomBg3
//                           ],
//                           stops: [
//                             0.7,
//                             1,
//                           ],
//                         ),
//                       ),
//                       child: Text(
//                         'MEGA $megaPrice',
//                         style: TextStyle(
//                           color:splashBgColor,
//                           fontSize: ResponsiveUtil.textSize(context, 14),
//                         ),
//                       ),
//                     ),
//                     Container(
//                       height: ResponsiveUtil.heightPercentage(context, 0.2),
//                       margin: EdgeInsets.only(bottom: ResponsiveUtil.heightPercentage(context, 0.2)),
//                       decoration: const BoxDecoration(
//                         gradient: LinearGradient(
//                           begin: Alignment.centerRight,
//                           end: Alignment.topLeft,
//                           colors: [
//                             myMatchCardBottomBg1,
//                             myMatchCardBottomBg4
//                           ],
//                           stops: [
//                             0.7,
//                             1,
//                           ],
//                         ),
//                       ),
//                     ),
//                   ],
//                 ),
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
// }
