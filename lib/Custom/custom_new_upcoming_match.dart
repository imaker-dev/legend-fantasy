import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fantasy_app/Constant/color.dart';
import 'package:fantasy_app/Constant/image_path_constant.dart';
import 'package:fantasy_app/Constant/string_constant.dart';
import 'package:fantasy_app/Constant/text_theme_file.dart';
import 'package:fantasy_app/Custom/custom_timer.dart';
import 'package:fantasy_app/Custom/height_box.dart';
import 'package:fantasy_app/main.dart';

class CustomNewUpcomingMatch extends StatelessWidget {
  final String seriesName;
  final String team1Name;
  final String team2Name;
  final String team1Image;
  final String team2Image;
  final String megaPrice;
  final VoidCallback onTap;
  final bool isLineUpExist;
  final String? startDate;
  final Color team1Color;
  final Color team2Color;
  final String matchTime;
  final void Function()? onTapNotification;
  final String notificationIcon;

    const CustomNewUpcomingMatch(
      {super.key,
      required this.seriesName,
      required this.team1Name,
      required this.team2Name,
      required this.team1Image,
      required this.team2Image,
      required this.megaPrice,
      required this.matchTime,
      required this.onTap,
      required this.isLineUpExist,
      this.startDate,
        this.onTapNotification,
      required this.team1Color,
      required this.team2Color, required this.notificationIcon});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      overlayColor: WidgetStateColor.transparent,
      child: Container(
        margin: const EdgeInsets.only(left: 0,right: 0,bottom: 16),
        decoration: BoxDecoration(color: white ,
            borderRadius: BorderRadius.circular(8),
            border: Border.all(color: arrowBackground,width: 1)
        ),
        child: Column(
          children: [
            Stack(
              children: [
                Row(
                 crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Column(
                           mainAxisAlignment: MainAxisAlignment.start,
                           crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              padding: const EdgeInsets.only(left: 10,right:10,top: 3,bottom: 3),
                              decoration:   BoxDecoration(
                                  borderRadius: const BorderRadius.only(bottomRight: Radius.circular(8),topLeft: Radius.circular(8)),
                                  gradient: LinearGradient(
                                    colors: [const Color(0xffFFC9C9).withOpacity(0), const Color(0xffFDF4FF)],
                                    stops: const [0, 1],
                                    begin: const Alignment(1.6, 0.7),
                                    end: const Alignment(-1.2, -0.6),
                                  )
                              ),
                              child: Text(seriesName,
                                maxLines: 1, softWrap: true,
                                overflow: TextOverflow.ellipsis,
                                style: TextThemeFile.black10PoppinsMedium(context)),
                            ),
                            Container(width:61,
                              margin: const EdgeInsets.only(top: 10,left: 10,bottom: 21),
                              alignment: Alignment.center, height: 71,
                              child: Opacity(opacity: 0.15,
                                  child: CachedNetworkImage(imageUrl: team1Image,errorWidget: (context,url,error) => Image.network(ImagePathConstant.teamDummyImage),)),
                            ),
                          ],
                        ),
                    ),
                    Container(
                      margin:   EdgeInsets.only(top: isLineUpExist?10:35,bottom: isLineUpExist?15:25),
                        alignment: Alignment.bottomCenter,
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          children: [
                            CustomTimer(startDate: startDate ?? '0',
                                textStyle: const TextStyle(color: mainColor2,fontSize: 12,fontWeight: FontWeight.w600,fontFamily: StringConstant.poppins)),
                            Text(matchTime,style: const TextStyle(color: textColor,fontSize: 10,fontWeight: FontWeight.w400,fontFamily: StringConstant.poppins),),
                            if(isLineUpExist)Container(
                              margin: const EdgeInsets.only(top: 10),
                              padding: const EdgeInsets.only(left: 7,right: 7,top: 3,bottom: 3),
                              decoration: BoxDecoration(
                                  color:skillScoreMainGradient3.withOpacity(0.08),
                                  borderRadius: BorderRadius.circular(3)
                              ),
                              child: Row(
                                children: [
                                  SvgPicture.asset(ImagePathConstant.lineUp,
                                    colorFilter: const ColorFilter.mode(skillScoreMainGradient3, BlendMode.srcIn), height: 10,width: 10,),
                                  sbw(6.5),
                                  const Text('Lineups out',style: TextStyle(color: skillScoreMainGradient3,fontSize: 9,fontWeight: FontWeight.w500,fontFamily: StringConstant.poppins))
                                ],
                              ),
                            )
                          ],
                        ),
                      ),
                    Expanded(
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.end,
                            children: [
                              Container(
                                padding: const EdgeInsets.only(left: 10,right:10,top: 3,bottom: 3),
                                decoration:   BoxDecoration(
                                    borderRadius: const BorderRadius.only(bottomLeft: Radius.circular(8),topRight: Radius.circular(8)),
                                    gradient: LinearGradient(
                                      colors: [const Color(0xffFFC9C9).withOpacity(0), const Color(0xffFFFFFF)],
                                      stops: const [0,1],
                                      begin: const Alignment(1.6, 0.7),
                                      end: const Alignment(-1.2, -0.6),
                                    )
                                ),
                                child: Row(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  children: [
                                    RichText(text: TextSpan(
                                      children: [
                                        const TextSpan(
                                          text: 'Mega ',
                                          style:TextStyle(color: black,fontFamily: StringConstant.poppins,fontWeight: FontWeight.w500,fontSize: 10),
                                        ),
                                        TextSpan(
                                          text: StringConstant.rupeesTitle.trim(),
                                          style:const TextStyle(color: black, fontWeight: FontWeight.w500,fontSize: 10),
                                        ),
                                        TextSpan(
                                          text: megaPrice,
                                          style:const TextStyle(color: black,fontFamily: StringConstant.poppins, fontWeight: FontWeight.w500,fontSize: 10),
                                        ),
                                      ]
                                    )),
                                     if( initialTab!=2 && aadharVerifyStatus)...[
                                       sbw(7),
                                       InkWell(onTap: onTapNotification??(){},
                                           child: SvgPicture.asset(notificationIcon,height: 15,width: 15, colorFilter: const ColorFilter.mode(black, BlendMode.srcIn),))
                                     ]
                                  ],
                                ),
                              ),
                            ],
                          ),
                          Container(width:62,
                            margin: const EdgeInsets.only(top: 10,right: 10,bottom: 21),
                            alignment: Alignment.center,
                            height: 71, child: Opacity(opacity: 0.15,
                                child: CachedNetworkImage(imageUrl: team2Image,
                                  errorWidget: (context,url,error)=> Image.network(ImagePathConstant.teamDummyImage,),)),
                          )
                        ],
                      ),
                    )
                  ],
                ),
                Positioned(
                  bottom: 0, left: 0,right: 0,
                  child: Stack(
                    children: [
                      Container(
                        margin: const EdgeInsets.only(left: 10,right: 10),
                        decoration: const BoxDecoration(),
                        child: Stack(
                          children: [
                            Positioned(bottom:0,
                              child: TrapezoidContainer(
                                width: deviceWidth(context)*0.87, height: 41,
                                color: upcomingMatchVsContainerBg,
                              ),
                            ),
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              crossAxisAlignment: CrossAxisAlignment.end,
                              children: [
                                Column(
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.only(top: 40),
                                          child: Stack(
                                            children: [
                                              SvgPicture.asset(ImagePathConstant.upcomingTeamBg),
                                              Container(
                                                width: 61,
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.fromLTRB(4, 10, 4, 2),
                                                child:  Text(team1Name,
                                                  maxLines: 1,
                                                  softWrap: true,
                                                  textAlign: TextAlign.center,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(color: white,fontFamily: StringConstant.poppins,fontWeight: FontWeight.w600,fontSize: 12,),),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Positioned(
                                          child: Container(
                                            margin:const EdgeInsets.only(left: 7),
                                            padding:const EdgeInsets.all(4),
                                            decoration: const BoxDecoration(
                                              color: transparent,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Container(
                                              padding:const EdgeInsets.all(3),
                                              height: 40,width: 40,
                                              decoration: BoxDecoration(
                                                  color: white, shape: BoxShape.circle,
                                                  border: Border.all(color: team1Color,width: 0.8)
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(15),
                                                child: CachedNetworkImage(
                                                  imageUrl: team1Image,errorWidget: (context,url,error) => Image.network(ImagePathConstant.teamDummyImage),
                                                ),
                                              ),
                                            ),
                                          ),)
                                      ],
                                    )
                                  ],
                                ),
                                Column(
                                  mainAxisAlignment: MainAxisAlignment.end,
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Align(
                                      alignment: Alignment.bottomCenter,
                                      child: Stack(
                                        alignment: Alignment.bottomCenter,
                                        children: [
                                          Column(
                                            mainAxisAlignment: MainAxisAlignment.center,
                                            crossAxisAlignment: CrossAxisAlignment.center,
                                            children: [
                                              Stack(
                                                alignment: Alignment.center,
                                                children: [
                                                  Container(
                                                    padding: const EdgeInsets.only(top: 0,bottom: 5),
                                                    child: Row(
                                                      children: [
                                                        Stack(
                                                          alignment: Alignment.centerRight,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Container(height:3,width: 3,decoration:BoxDecoration(color: team1Color,shape:BoxShape.circle)),
                                                                Container(width: deviceWidth(context)*0.15,height: 0.5,color: team1Color,),
                                                              ],
                                                            ),
                                                          ],
                                                        ),
                                                        Stack(
                                                          alignment: Alignment.centerRight,
                                                          children: [
                                                            Row(
                                                              children: [
                                                                Container(width: deviceWidth(context)*0.15,height: 0.5,color: team2Color,),
                                                                Container(height:3,width: 3,decoration:BoxDecoration(color: team2Color,shape:BoxShape.circle)),
                                                              ],
                                                            ),
                                                          ],
                                                        )
                                                      ],
                                                    ),
                                                  ),
                                                  Container(padding: const EdgeInsets.only(top: 0,bottom: 5),
                                                      child: SvgPicture.asset(ImagePathConstant.upcomingVs)),
                                                ],
                                              ),
                                            ],
                                          ),
                                          Positioned(
                                            bottom:0,
                                            child: ClipPath(
                                              clipper: TopHalfCircleClipper(),
                                              child: Container(
                                                width: 20, // Width as per your image
                                                height: 8, // Height to match a top half circle
                                                color: upcomingMatchHalfCircleColor, // Color of the half-circle
                                              ),
                                            ),)
                                        ],
                                      ),
                                    )
                                  ],
                                ),
                                Column(
                                  children: [
                                    Stack(
                                      children: [
                                        Container(
                                          margin: const EdgeInsets.only(top: 40),
                                          child: Stack(
                                            children: [
                                              SvgPicture.asset(ImagePathConstant.upcomingTeamBg),
                                              Container(
                                                width: 61,
                                                alignment: Alignment.center,
                                                padding: const EdgeInsets.fromLTRB(4, 10, 4, 2),
                                                child: Text(team2Name,
                                                  maxLines: 1,
                                                  softWrap: true,
                                                  textAlign: TextAlign.center,
                                                  overflow: TextOverflow.ellipsis,
                                                  style: const TextStyle(color: white,fontFamily: StringConstant.poppins,fontWeight: FontWeight.w600,fontSize: 12,),),
                                              ),
                                            ],
                                          ),
                                        ),
                                        Positioned(right:0,
                                          child: Container(
                                            margin:const EdgeInsets.only(right: 7),
                                            padding:const EdgeInsets.all(4),
                                            decoration: const BoxDecoration(
                                              color: transparent,
                                              shape: BoxShape.circle,
                                            ),
                                            child: Container(
                                              padding:const EdgeInsets.all(3),
                                              height: 40,width: 40,
                                              decoration: BoxDecoration(
                                                  color: white, shape: BoxShape.circle,
                                                  border: Border.all(color: team2Color,width: 0.8)
                                              ),
                                              child: ClipRRect(
                                                borderRadius: BorderRadius.circular(15),
                                                child: CachedNetworkImage(
                                                  imageUrl: team2Image,
                                                  errorWidget: (contest,url,error) => Image.network(ImagePathConstant.teamDummyImage),
                                                ),
                                              ),
                                            ),
                                          ),)
                                      ],
                                    )
                                  ],
                                )
                              ],
                            ),
                          ],
                        ),)
                    ],
                  ),
                )
              ],
            ),
          ],
        ),
      ),
    );
  }

  Color hexToColor(String hexString) {
    final buffer = StringBuffer();
    if (hexString.length == 6 || hexString.length == 7) buffer.write('ff');
    buffer.write(hexString.replaceFirst('#', ''));
    return Color(int.parse(buffer.toString(), radix: 16));
  }
}

class TopHalfCircleClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    // Create a top half-circle path
    path.moveTo(0, size.height); // Start at the bottom left
    path.quadraticBezierTo(size.width / 2, 0, size.width, size.height); // Curved path to form the top half
    path.lineTo(0, size.height); // Closing the path
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}

class TrapezoidContainer extends StatelessWidget {
  final double width;
  final double height;
  final Color color;

  const TrapezoidContainer({
    super.key,
    required this.width,
    required this.height,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: TrapezoidClipper(),
      child: Container(
        width: width, height: height, color: color,
      ),
    );
  }
}

class TrapezoidClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    Path path = Path();
    // Start from the top left corner (slightly inward)
    path.moveTo(size.width * 0.1, 0);
    // Line to the top right corner (slightly inward)
    path.lineTo(size.width * 0.9, 0);
    // Line to the bottom right corner
    path.lineTo(size.width, size.height);
    // Line to the bottom left corner
    path.lineTo(0, size.height);
    // Close the path
    path.close();
    return path;
  }
  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) {
    return false;
  }
}
